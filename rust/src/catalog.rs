//! Catalogs the way WhatsApp Web reads and changes them now, after Baileys 7.3. The engine only
//! reads other businesses' catalogs with an application token that nobody hands out, and has no
//! way to change products.
use crate::api::business::{CollectionPage, Money, Product, ProductCollection, ProductEdit, ProductPage};
use crate::api::error::{Result, WaErrorKind, WaException};
use crate::outgoing;
use crate::{convert::plain, dispatch, engine::runtime};
use std::collections::HashMap;
use std::sync::Mutex;
use std::time::Duration;
use whatsapp_rust::features::{MexDoc, MexRequest};
use whatsapp_rust::prelude::*;
use whatsapp_rust::request::InfoQuery;
use whatsapp_rust::wacore::iq::business::{CatalogNonceRequestSpec, CatalogNonceStatus, parse_catalog_nonce_notification};
use whatsapp_rust::wacore::iq::mex_operations::{query_catalog, query_product_collections};
use whatsapp_rust::wacore::iq::spec::IqSpec;
use whatsapp_rust::wacore::net::HttpRequest;
use whatsapp_rust::wacore_binary::builder::NodeBuilder;
use whatsapp_rust::wacore_binary::{NodeContent, NodeRef};
use whatsapp_rust::serde_json::{self, Value, json};
use whatsapp_rust::NodeFilter;

fn failed(message: impl Into<String>) -> WaException {
    WaException { kind: WaErrorKind::Rejected, message: message.into(), code: None }
}

async fn query(client: &Client, name: &'static str, id: &'static str, variables: Value) -> Result<Value> {
    let answer = client.mex().execute(MexRequest::new_raw(MexDoc { name, id }, &["request"], variables)).await?;
    answer.data.ok_or_else(|| failed("the answer is empty"))
}

/// WhatsApp Web addresses shops by the private id, if it knows it.
async fn address(client: &Client, seller: &Jid) -> String {
    let known = dispatch::aliases(client, seller.clone()).await;
    plain(known.iter().find(|j| j.server.is_lid_family()).unwrap_or(seller))
}

pub async fn products(client: &Client, seller: &Jid, count: u32, after: Option<String>) -> Result<ProductPage> {
    let mut catalog = json!({ "jid": address(client, seller).await, "allow_shop_source": "ALLOWSHOPSOURCE_TRUE", "width": "100", "height": "100", "limit": count.to_string() });
    if let Some(cursor) = after {
        catalog["after"] = cursor.into();
    }
    let answer = query(client, query_catalog::NAME, query_catalog::DOC_ID, json!({ "request": { "product_catalog": catalog } })).await?;
    let catalog = &answer["xwa_product_catalog_get_product_catalog"]["product_catalog"];
    Ok(ProductPage { products: list(&catalog["products"], product), next: text(&catalog["paging"]["after"]) })
}

pub async fn collections(client: &Client, seller: &Jid, count: u32, after: Option<String>) -> Result<CollectionPage> {
    let count = count.to_string();
    let mut request = json!({ "biz_jid": address(client, seller).await, "collection_limit": count, "item_limit": count, "width": "100", "height": "100" });
    if let Some(cursor) = after {
        request["after"] = cursor.into();
    }
    let answer = query(client, query_product_collections::NAME, query_product_collections::DOC_ID, json!({ "request": { "collections": request } })).await?;
    let found = &answer["xwa_product_catalog_get_collections"];
    let collection = |c: &Value| Some(ProductCollection { id: text(&c["id"]), name: text(&c["name"]), products: list(&c["products"], product) });
    Ok(CollectionPage { collections: list(&found["collections"], collection), next: text(&found["paging"]["after"]) })
}

/// Adds a product, or replaces the one with this id.
pub async fn save(client: &Client, id: Option<String>, edit: ProductEdit) -> Result<Product> {
    let mut images: Vec<_> = edit.image_urls.into_iter().map(|url| json!({ "url": url })).collect();
    for source in edit.images {
        let sent = outgoing::upload_open(client, outgoing::read(source).await?, "product/image", false).await?;
        images.push(json!({ "url": format!("https://mmg.whatsapp.net{}", sent.direct_path) }));
    }
    let mut info = json!({ "name": edit.name, "media": { "image": images }, "is_hidden": edit.hidden });
    for (key, value) in [("description", edit.description), ("url", edit.url), ("retailer_id", edit.retailer_id)] {
        if let Some(value) = value.filter(|v| !v.is_empty()) {
            info[key] = value.into();
        }
    }
    if let Some(price) = edit.price {
        info["price"] = ((price.amount * 1000.0).round() as i64).to_string().into();
        info["currency"] = price.currency.into();
    }
    match edit.origin_country {
        Some(country) => info["compliance_info"] = json!({ "country_code_origin": country }),
        None => info["compliance_category"] = "COUNTRY_ORIGIN_EXEMPT".into(),
    }
    let mut input = json!({ "biz_jid": own_address(client)?, "width": 100, "height": 100, "product_info": info });
    let (document, root) = if let Some(id) = id {
        input["product_id"] = id.into();
        ("9889773371084956", "xfb_whatsapp_catalog_edit_product")
    } else {
        ("24249359867999500", "xfb_whatsapp_catalog_add_product")
    };
    let answer = mutate(client, document, json!({ "product": input })).await?;
    product(&answer[root]["product"]).ok_or_else(|| failed("the answer has no product"))
}

/// Returns how many were deleted.
pub async fn delete(client: &Client, ids: Vec<String>) -> Result<u32> {
    let answer = mutate(client, "9376108569185474", json!({ "biz_jid": own_address(client)?, "product_ids": ids })).await?;
    let count = answer["xfb_whatsapp_catalog_delete_product"]["deleted_count"].as_u64();
    count.map(crate::convert::small).ok_or_else(|| failed("the answer has no count"))
}

fn own_address(client: &Client) -> Result<String> {
    dispatch::own(client).last().map(plain).ok_or_else(|| WaException::invalid("not logged in"))
}

/// Lets a business change its catalog on Facebook's servers.
#[derive(Clone)]
struct Pass {
    token: String,
    person: String,
}

/// By account, for as long as the program runs.
static PASSES: Mutex<Option<HashMap<String, Pass>>> = Mutex::new(None);

fn passes<T>(act: impl FnOnce(&mut HashMap<String, Pass>) -> T) -> T {
    act(PASSES.lock().unwrap_or_else(|e| e.into_inner()).get_or_insert_default())
}

struct PassExchange(String);

impl IqSpec for PassExchange {
    type Response = Option<Pass>;
    type Error = std::convert::Infallible;

    fn build_iq(&self) -> InfoQuery<'static> {
        let code = NodeBuilder::new("code").string_content(self.0.as_str()).build();
        let parameters = NodeBuilder::new("parameters").children([code]).build();
        InfoQuery::get("fb:thrift_iq", Jid::new("", Server::Pn), Some(NodeContent::Nodes(vec![parameters])))
    }

    fn additional_iq_attributes(&self) -> &'static [(&'static str, &'static str)] {
        &[("smax_id", "104")]
    }

    fn parse_response(&self, answer: &NodeRef<'_>) -> std::result::Result<Self::Response, Self::Error> {
        let read = || {
            let token = answer.get_optional_child("access_token")?.content_as_string()?.to_string();
            let person = answer.get_optional_child("business_person")?.attrs().optional_string("id")?.into_owned();
            Some(Pass { token, person })
        };
        Ok(read())
    }
}

async fn pass(client: &Client, account: &str) -> Result<Pass> {
    if let Some(pass) = passes(|all| all.get(account).cloned()) {
        return Ok(pass);
    }
    // The code comes as a notification, maybe before the answer.
    let filter = NodeFilter::tag("notification").attr("type", "business").attr("from", "s.whatsapp.net");
    let mut pushed = client.wait_for_node(filter.clone());
    match client.execute(CatalogNonceRequestSpec).await? {
        Some(CatalogNonceStatus::Success) => {}
        Some(CatalogNonceStatus::RecoveryRequired) => return Err(failed("confirm your business account in WhatsApp on your phone first")),
        None => return Err(failed("this account may not manage a catalog")),
    }
    let late = || WaException { kind: WaErrorKind::Timeout, message: "the code for the catalog did not arrive".into(), code: None };
    let code = async {
        loop {
            let notification = pushed.await.map_err(|_| late())?;
            if let Some(code) = parse_catalog_nonce_notification(notification.get()) {
                return Ok::<_, WaException>(code.to_string());
            }
            pushed = client.wait_for_node(filter.clone());
        }
    };
    let code = whatsapp_rust::wacore::runtime::timeout(&runtime(), Duration::from_secs(30), code).await.map_err(|_| late())??;
    let pass = client.execute(PassExchange(code)).await?.ok_or_else(|| failed("this account may not manage a catalog"))?;
    passes(|all| all.insert(account.into(), pass.clone()));
    Ok(pass)
}

async fn mutate(client: &Client, document: &str, mut input: Value) -> Result<Value> {
    let account = own_address(client)?;
    let mut retried = false;
    loop {
        let pass = pass(client, &account).await?;
        input["actor_id"] = pass.person.as_str().into();
        let body = json!({ "access_token": pass.token, "doc_id": document, "variables": { "input": input }, "locale": "en_US" });
        let request = HttpRequest::post("https://graph.facebook.com/graphql").with_header("Accept", "application/json").with_header("Content-Type", "application/json").with_body(body.to_string());
        let response = client.http_client().execute(request).await?;
        let mut answer: Value = serde_json::from_slice(&response.body).unwrap_or_default();
        let errors: Vec<_> = answer["errors"].as_array().into_iter().flatten().chain(answer.get("error")).cloned().collect();
        let expired = matches!(response.status_code, 401 | 403) || errors.iter().any(|e| matches!(e["code"].as_i64(), Some(190 | 400)));
        if expired {
            passes(|all| all.remove(&account));
            if !std::mem::replace(&mut retried, true) {
                continue;
            }
        }
        if response.status_code >= 300 || !errors.is_empty() || !answer["data"].is_object() {
            let message = errors.iter().find_map(|e| e["message"].as_str()).unwrap_or("the change was refused");
            return Err(WaException { code: Some(response.status_code).filter(|c| *c >= 300), ..failed(message) });
        }
        return Ok(answer["data"].take());
    }
}

fn text(value: &Value) -> Option<String> {
    value.as_str().filter(|t| !t.is_empty()).map(str::to_string)
}

fn list<T>(value: &Value, read: impl Fn(&Value) -> Option<T>) -> Vec<T> {
    value.as_array().into_iter().flatten().filter_map(read).collect()
}

fn product(value: &Value) -> Option<Product> {
    let money = |price: &Value| {
        let amount = price.as_f64().or_else(|| price.as_str()?.parse().ok())?;
        Some(Money { amount: amount / 1000.0, currency: text(&value["currency"]).unwrap_or_default() })
    };
    let hidden = &value["is_hidden"];
    Some(Product {
        id: text(&value["id"])?,
        name: text(&value["name"]),
        description: text(&value["description"]),
        retailer_id: text(&value["retailer_id"]),
        url: text(&value["url"]),
        price: money(&value["price"]),
        sale_price: money(&value["sale_price"]["price"]),
        in_stock: text(&value["product_availability"]).map(|a| a.to_lowercase().replace('_', " ") == "in stock"),
        hidden: hidden.as_bool().unwrap_or_else(|| matches!(hidden.as_str(), Some("true" | "ISHIDDEN_TRUE"))),
        image_urls: list(&value["media"]["images"], |i| text(&i["original_image_url"]).or_else(|| text(&i["request_image_url"]))),
    })
}
