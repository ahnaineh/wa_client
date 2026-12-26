use crate::api::error::WaException;
use crate::api::messages::MediaSource;
use crate::convert::*;
use crate::engine::Engine;
use crate::{catalog, dispatch};
use chrono::{DateTime, Utc};
use flutter_rust_bridge::frb;
use wacore::iq::business as iq;
use whatsapp_rust::features::{CatalogOptions, CollectionOptions, ProductAvailability};
use whatsapp_rust::wacore_binary::JidExt as _;
use whatsapp_rust::{features as f, wacore};

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct BusinessProfile {
    pub description: String,
    pub email: Option<String>,
    pub websites: Vec<String>,
    pub categories: Vec<String>,
    pub address: Option<String>,
    pub timezone: Option<String>,
    pub hours: Vec<OpeningHours>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum OpeningKind {
    Always,
    Between,
    ByAppointment,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct OpeningHours {
    /// Like `DateTime.weekday`: 1 is Monday and 7 is Sunday.
    pub weekday: u8,
    pub kind: OpeningKind,
    /// Minutes after midnight.
    pub opens: Option<u32>,
    pub closes: Option<u32>,
}

/// What to change in your business profile. Everything else stays.
#[frb]
#[derive(Debug, Clone)]
pub struct BusinessProfileChange {
    pub description: Option<String>,
    pub email: Option<String>,
    /// At most two.
    pub websites: Option<Vec<String>>,
    pub address: Option<String>,
    pub latitude: Option<f64>,
    pub longitude: Option<f64>,
    pub hours: Option<Vec<OpeningHours>>,
    /// Goes with `hours`, such as `Europe/Berlin`.
    pub timezone: Option<String>,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Money {
    pub amount: f64,
    pub currency: String,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Product {
    pub id: String,
    pub name: Option<String>,
    pub description: Option<String>,
    /// The seller's own number for it.
    pub retailer_id: Option<String>,
    pub url: Option<String>,
    pub price: Option<Money>,
    pub sale_price: Option<Money>,
    pub in_stock: Option<bool>,
    pub hidden: bool,
    pub image_urls: Vec<String>,
}

/// One page of products. Pass `next` to get more.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct ProductPage {
    pub products: Vec<Product>,
    pub next: Option<String>,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct ProductCollection {
    pub id: Option<String>,
    pub name: Option<String>,
    pub products: Vec<Product>,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct CollectionPage {
    pub collections: Vec<ProductCollection>,
    pub next: Option<String>,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct OrderItem {
    pub id: Option<String>,
    pub name: Option<String>,
    pub price: Option<Money>,
    pub quantity: u32,
    pub image_urls: Vec<String>,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Order {
    pub items: Vec<OrderItem>,
    pub subtotal: Option<Money>,
    pub total: Option<Money>,
    pub created: Option<DateTime<Utc>>,
}

/// A product to add to your catalog, or the new version of one.
#[frb]
#[derive(Debug, Clone)]
pub struct ProductEdit {
    pub name: String,
    pub description: Option<String>,
    pub price: Option<Money>,
    /// Pictures that WhatsApp already has, from [Product.imageUrls].
    #[frb(default = "const []")]
    pub image_urls: Vec<String>,
    /// More pictures. A product needs at least one.
    #[frb(default = "const []")]
    pub images: Vec<MediaSource>,
    pub url: Option<String>,
    /// Your own number for it.
    pub retailer_id: Option<String>,
    #[frb(default = false)]
    pub hidden: bool,
    /// Two letters, such as `IN`. Some countries demand it.
    pub origin_country: Option<String>,
}

/// Business accounts: profiles, catalogs, orders and quick replies.
#[frb(opaque)]
pub struct Business {
    pub(crate) engine: Engine,
}

impl Business {
    /// The profile of a business, or null for other accounts.
    pub async fn profile(&self, id: String) -> Result<Option<BusinessProfile>, WaException> {
        Ok(self.engine.get()?.get_business_profile(&jid(&id)?).await?.map(|p| BusinessProfile {
            description: p.description,
            email: p.email,
            websites: p.website,
            categories: p.categories.into_iter().map(|c| c.name).collect(),
            address: p.address,
            timezone: p.business_hours.timezone,
            hours: p.business_hours.business_config.unwrap_or_default().iter().filter_map(hours).collect(),
        }))
    }

    pub async fn update_profile(&self, change: BusinessProfileChange) -> Result<(), WaException> {
        let mut update = iq::BusinessProfileUpdate::default();
        update.description = change.description;
        update.email = change.email;
        update.websites = change.websites;
        update.address = change.address;
        update.latitude = change.latitude;
        update.longitude = change.longitude;
        if let Some(list) = change.hours {
            let mut hours = iq::BusinessHoursUpdate::default();
            hours.timezone = change.timezone;
            hours.config = list.iter().map(config).collect::<Result<_, _>>()?;
            update.business_hours = Some(hours);
        }
        Ok(self.engine.get()?.business().update_profile(&update).await?)
    }

    /// The products a business sells, `count` at a time.
    pub async fn catalog(&self, id: String, count: u32, after: Option<String>) -> Result<ProductPage, WaException> {
        let engine = self.engine.get()?;
        let seller = jid(&id)?;
        if !dispatch::own(&engine).iter().any(|own| own.is_same_user_as(&seller)) {
            return catalog::products(&engine, &seller, count, after).await;
        }
        let mut options = CatalogOptions::default().with_limit(count);
        if let Some(cursor) = after {
            options = options.with_after(cursor);
        }
        let page = engine.business().get_catalog(&seller, &options).await?;
        Ok(ProductPage { products: page.products.into_iter().map(product).collect(), next: page.after_cursor.filter(|c| !c.is_empty()) })
    }

    /// The products of a business, sorted into its collections.
    pub async fn collections(&self, id: String, count: u32, after: Option<String>) -> Result<CollectionPage, WaException> {
        let engine = self.engine.get()?;
        let seller = jid(&id)?;
        if !dispatch::own(&engine).iter().any(|own| own.is_same_user_as(&seller)) {
            return catalog::collections(&engine, &seller, count, after).await;
        }
        let mut options = CollectionOptions::default().with_collection_limit(count);
        if let Some(cursor) = after {
            options = options.with_after(cursor);
        }
        let page = engine.business().get_collections(&seller, &options).await?;
        let collections = page.collections.into_iter().map(|c| ProductCollection { id: c.id, name: c.name, products: c.products.into_iter().map(product).collect() });
        Ok(CollectionPage { collections: collections.collect(), next: page.after_cursor.filter(|c| !c.is_empty()) })
    }

    /// Adds a product to your own catalog.
    pub async fn add_product(&self, product: ProductEdit) -> Result<Product, WaException> {
        let engine = self.engine.get()?;
        catalog::save(&engine, None, product).await
    }

    /// Replaces a product. What `product` leaves out may be gone afterwards.
    pub async fn replace_product(&self, id: String, product: ProductEdit) -> Result<Product, WaException> {
        let engine = self.engine.get()?;
        catalog::save(&engine, Some(id), product).await
    }

    /// Returns how many were deleted.
    pub async fn delete_products(&self, ids: Vec<String>) -> Result<u32, WaException> {
        let engine = self.engine.get()?;
        catalog::delete(&engine, ids).await
    }

    /// The details of an order, from a message with [OrderContent].
    pub async fn order(&self, seller: String, order_id: String, token: String) -> Result<Order, WaException> {
        let order = self.engine.get()?.business().get_order(&jid(&seller)?, &order_id, &token).await?;
        let details = order.price_details;
        Ok(Order {
            items: order
                .products
                .into_iter()
                .map(|p| OrderItem { id: p.id, name: p.name, price: p.price.map(money), quantity: p.quantity.unwrap_or(1).max(0) as u32, image_urls: images(&p.images) })
                .collect(),
            subtotal: details.as_ref().and_then(|d| d.subtotal.clone()).map(money),
            total: details.and_then(|d| d.total).map(money),
            created: order.creation_timestamp.map(seconds),
        })
    }

    /// Saves a text to send with `/shortcut`. Changes the quick reply if the id exists.
    pub async fn set_quick_reply(&self, id: String, shortcut: String, text: String, keywords: Vec<String>) -> Result<(), WaException> {
        Ok(self.engine.get()?.quick_replies().set_quick_reply(&id, &shortcut, &text, keywords, 0).await?)
    }

    pub async fn delete_quick_reply(&self, id: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.quick_replies().delete_quick_reply(&id).await?)
    }
}

const DAYS: [iq::DayOfWeek; 7] = [
    iq::DayOfWeek::Monday,
    iq::DayOfWeek::Tuesday,
    iq::DayOfWeek::Wednesday,
    iq::DayOfWeek::Thursday,
    iq::DayOfWeek::Friday,
    iq::DayOfWeek::Saturday,
    iq::DayOfWeek::Sunday,
];

fn hours(value: &iq::BusinessHoursConfig) -> Option<OpeningHours> {
    Some(OpeningHours {
        weekday: DAYS.iter().position(|d| *d == value.day_of_week)? as u8 + 1,
        kind: match value.mode {
            iq::BusinessHourMode::Open24H => OpeningKind::Always,
            iq::BusinessHourMode::SpecificHours => OpeningKind::Between,
            iq::BusinessHourMode::AppointmentOnly => OpeningKind::ByAppointment,
            _ => return None,
        },
        opens: value.open_time,
        closes: value.close_time,
    })
}

fn config(value: &OpeningHours) -> Result<iq::BusinessHoursConfig, WaException> {
    let day = DAYS.get((value.weekday as usize).wrapping_sub(1)).ok_or_else(|| WaException::invalid("a weekday is 1 (Monday) to 7 (Sunday)"))?;
    let mode = match value.kind {
        OpeningKind::Always => iq::BusinessHourMode::Open24H,
        OpeningKind::Between => iq::BusinessHourMode::SpecificHours,
        OpeningKind::ByAppointment => iq::BusinessHourMode::AppointmentOnly,
    };
    let mut out = iq::BusinessHoursConfig::new(day.clone(), mode);
    out.open_time = value.opens;
    out.close_time = value.closes;
    Ok(out)
}

fn money(price: f::Price) -> Money {
    Money { amount: price.amount_1000 as f64 / 1000.0, currency: price.currency.unwrap_or_default() }
}

fn images(list: &[f::ProductImage]) -> Vec<String> {
    list.iter().filter_map(|i| i.original_image_url.clone().or_else(|| i.request_image_url.clone())).collect()
}

fn product(value: f::Product) -> Product {
    Product {
        id: value.id,
        name: value.name,
        description: value.description,
        retailer_id: value.retailer_id,
        url: value.url,
        price: value.price.map(money),
        sale_price: value.sale_price.map(|s| money(s.price)),
        in_stock: value.availability.map(|a| matches!(a, ProductAvailability::InStock)),
        hidden: value.is_hidden.unwrap_or_default(),
        image_urls: images(&value.images),
    }
}
