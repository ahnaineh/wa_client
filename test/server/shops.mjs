// Business profiles, catalogs and orders on the test server.
const child = (node, tag) => (Array.isArray(node?.content) ? node.content.find(c => c.tag === tag) : undefined)
const now = () => Math.floor(Date.now() / 1000)
let nextProduct = 0
let nextNotice = 0

export class Shops {
	constructor(world) {
		this.world = world
		/** Which account an access token belongs to. */
		this.tokens = new Map()
	}

	/** The products someone else sees. */
	list(jid) {
		return (this.world.findAccount(jid).products ?? []).filter(p => !p.is_hidden)
	}

	page(products, { limit, after }) {
		const start = Number(after ?? 0)
		const end = start + Number(limit)
		return { product_catalog: { products: products.slice(start, end), paging: end < products.length ? { after: `${end}` } : {} } }
	}

	/** Reads that go over the connection. */
	query(id, { request }) {
		if (id === '26593811266898374') {
			const products = [{ id: 'p1', name: 'Mug', price: '9500', currency: 'EUR', quantity: '2', media: { images: [] } }]
			return { xwa_checkout_get_order_info: { order: { products, price_details: { currency: 'EUR', subtotal_amount: '19000', total_amount: '19000' }, creation_time_stamp: '1700000000' } } }
		}
		if (request?.product_catalog) return { xwa_product_catalog_get_product_catalog: this.page(this.list(request.product_catalog.jid), request.product_catalog) }
		if (request?.collections) return { xwa_product_catalog_get_collections: { collections: [{ id: 'c1', name: 'All', products: this.list(request.collections.biz_jid) }] } }
	}

	/** The two steps to an access token for the HTTP server below. */
	authorize({ account, id }, query) {
		if (!query) {
			account.nonce = `nonce${++nextNotice}`
			this.world.deliver(account, id, 'notification', { from: 's.whatsapp.net', type: 'business', id: `b${nextNotice}`, t: `${now()}` }, [{ tag: 'wa_ad_account_nonce', attrs: {}, content: Buffer.from(account.nonce) }])
			return [{ tag: 'result', attrs: { status: 'Success' } }]
		}
		if (Buffer.from(child(query, 'code').content).toString() !== account.nonce) return { error: { code: '432', text: 'incorrect nonce' } }
		const token = `token-${++nextNotice}`
		this.tokens.set(token, account)
		return [{ tag: 'access_token', attrs: {}, content: Buffer.from(token) }, { tag: 'business_person', attrs: { id: 'person' } }]
	}

	/** Changes, and what the owner sees. A token is good for three requests, so that clients have to renew it. */
	graph({ access_token: token, doc_id: id, variables: { input, request } }) {
		const account = this.tokens.get(token)
		if (!account || (account.uses = (account.uses ?? 0) + 1) > 3) {
			account && (account.uses = 0)
			this.tokens.delete(token)
			return { errors: [{ code: 190, message: 'Invalid access token' }] }
		}
		const products = (account.products ??= [])
		if (request?.product_catalog) return { data: { xwa_product_catalog_get_product_catalog: this.page(products, request.product_catalog) } }
		if (input.actor_id !== 'person') return { errors: [{ code: 1, message: 'no actor' }] }
		if (input.product_ids) {
			account.products = products.filter(p => !input.product_ids.includes(p.id))
			return { data: { xfb_whatsapp_catalog_delete_product: { deleted_count: products.length - account.products.length } } }
		}
		const { product_id, product_info: info } = input.product
		const { media, ...rest } = info
		const product = { ...rest, id: product_id ?? `p${++nextProduct}`, media: { images: media.image.map(({ url }) => ({ request_image_url: url, original_image_url: url })) } }
		const index = products.findIndex(p => p.id === product_id)
		index < 0 ? products.push(product) : (products[index] = product)
		return { data: { [id === '9889773371084956' ? 'xfb_whatsapp_catalog_edit_product' : 'xfb_whatsapp_catalog_add_product']: { product } } }
	}

	answer(me, iq, query) {
		if (iq.attrs.type === 'set') {
			const changed = query.content.map(c => c.tag)
			me.profile = [...(me.profile ?? []).filter(c => !changed.includes(c.tag)), ...query.content]
			return []
		}
		const { jid } = child(query, 'profile').attrs
		const { profile } = this.world.findAccount(jid)
		return [{ tag: 'business_profile', attrs: {}, content: profile ? [{ tag: 'profile', attrs: { jid }, content: profile }] : [] }]
	}
}
