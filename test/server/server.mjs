// A small WhatsApp for tests: the server, and each account's phone. Clients pair,
// log in, exchange end-to-end encrypted messages, groups, media and app state.
//
//   node server.mjs                 prints {"port", "rootKey", "relay"} once it listens
//   POST /scan {qr, phone?}         the phone scans a QR
//   POST /send {jid, node}          sends a stanza to a connected device
//   POST /drop {jid}                cuts a device's connection
//   GET  /call?id=                  what the relay of a call carried
//   POST /call/lose {id}            the relay drops one side of a call
//   GET  /stanzas?jid=              what a device sent, oldest first
//   GET  /phone?jid=                the messages an account's phone received
//   POST /phone/send {jid, to, message}   the phone writes a message
//   POST /history {jid, sync}       the phone sends a HistorySync
//   POST /setting {jid, collection, index, value, version?, remove?}   the phone changes a synced setting
//   GET  /engine/…                  the engine built for browsers
//   /media/…                        what clients upload
import { createReadStream } from 'node:fs'
import { createServer } from 'node:http'
import { createHash, randomBytes } from 'node:crypto'
import { createRequire } from 'node:module'
import { Curve, decodeBinaryNode, encodeBinaryNode, hmacSign, jidDecode, proto } from 'baileys'
import { Calls } from './calls.mjs'
import { Channels } from './channels.mjs'
import { Groups } from './groups.mjs'
import { makeIdentity, NoiseResponder } from './noise_responder.mjs'
import { Phone } from './phone.mjs'
import { fingerprint } from './relay.mjs'
import { Shops } from './shops.mjs'

const require = createRequire(import.meta.url)
const { WebSocketServer } = createRequire(require.resolve('baileys'))('ws')

const SERVER = 's.whatsapp.net'
const identity = makeIdentity()
/** phone -> {phone, lid, accountKey, devices: Map<id, device>} */
const accounts = new Map()
/** connections waiting for a scan, by their first ref */
const unpaired = new Map()
let nextPhone = 15550000001

const media = new Map([['sw.js', '{"client_revision":1026131876}']])

const child = (node, tag) => (Array.isArray(node?.content) ? node.content.find(c => c.tag === tag) : undefined)
const children = (node, tag) => (Array.isArray(node?.content) ? node.content.filter(c => c.tag === tag) : [])
const bytes = node => (node?.content ? Buffer.from(node.content) : undefined)
const uint = node => bytes(node).readUIntBE(0, bytes(node).length)
const now = () => Math.floor(Date.now() / 1000)

const findDevice = jid => {
	const { user, server, device = 0 } = jidDecode(jid)
	const account = [...accounts.values()].find(a => (server.endsWith('lid') ? a.lid : a.phone) === user)
	return account?.devices.get(device)
}

const findAccount = jid => {
	const { user, server } = jidDecode(jid)
	return [...accounts.values()].find(a => (server.endsWith('lid') ? a.lid : a.phone) === user)
}
const groups = new Groups({ findAccount, deliver })
const channels = new Channels({ deliver })
const calls = new Calls({ deliver, findAccount, address: (sender, server) => address(sender, server), now })
/** Product lists, by account. */
const shops = new Shops({ findAccount, deliver })
let stanzaId = 0

/** Sends to a companion device now, or once it is back. Id 0 is the phone. */
function deliver(account, id, tag, attrs, content) {
	if (id === 0) return void account.primary.receive({ tag, attrs, content })
	const device = account.devices.get(id)
	if (!device) return
	if (device.connection) device.connection.send(tag, attrs, content)
	else device.offline.push({ tag, attrs, content })
}

/** How `sender` appears to someone who reached them at an address on `server`. */
const address = (sender, server) => (server.endsWith('lid') ? sender.lid : sender.jid)
const bare = jid => jid.replace(/:\d+@/, '@')

/** Passes a message on, the way the real server rewrites it for each recipient. */
function relay(sender, node) {
	const { to, id, type } = node.attrs
	const { server } = jidDecode(to)
	const identity = child(node, 'device-identity')
	const direct = children(node, 'enc')
	const common = { id, type, t: `${now()}`, notify: sender.account.name, ...(node.attrs.edit ? { edit: node.attrs.edit } : {}), ...(node.attrs.category ? { category: node.attrs.category } : {}) }
	const extra = (node.content ?? []).filter(c => !['enc', 'participants', 'device-identity'].includes(c.tag))
	const targets = children(child(node, 'participants'), 'to').map(c => [c.attrs.jid, children(c, 'enc')])

	if (server === 'g.us') {
		const group = groups.get(to)
		const attrs = { ...common, from: to, participant: address(sender, 'lid'), participant_pn: sender.jid, addressing_mode: 'lid' }
		for (const account of group.accounts()) {
			for (const device of [0, ...account.devices.keys()]) {
				if (account === sender.account && device === sender.id) continue
				const own = targets.find(([jid]) => findAccount(jid) === account && (jidDecode(jid).device ?? 0) === device)?.[1] ?? []
				if (node.attrs.participant && !own.length) continue
				deliver(account, device, 'message', attrs, [...own, ...direct, ...(own.some(e => e.attrs.type === 'pkmsg') && identity ? [identity] : []), ...extra])
			}
		}
		return
	}
	if (to === 'status@broadcast') {
		// Goes to whoever got a sender key from this device, now or before.
		const audience = (sender.audience ??= new Set([sender.account]))
		for (const [jid] of targets) if (findAccount(jid)) audience.add(findAccount(jid))
		const attrs = { ...common, from: to, participant: address(sender, 'lid'), participant_pn: sender.jid }
		for (const account of audience) {
			for (const device of [0, ...account.devices.keys()]) {
				if (account === sender.account && device === sender.id) continue
				const own = targets.find(([jid]) => findAccount(jid) === account && (jidDecode(jid).device ?? 0) === device)?.[1] ?? []
				deliver(account, device, 'message', attrs, [...own, ...direct, ...(own.some(e => e.attrs.type === 'pkmsg') && identity ? [identity] : []), ...extra])
			}
		}
		return
	}
	for (const [jid, enc] of targets.length ? targets : [[to, direct]]) {
		const account = findAccount(jid)
		if (!account) continue
		const from = address(sender, jidDecode(jid).server)
		const attrs = { ...common, from, ...(from.endsWith('lid') ? { sender_pn: sender.jid } : { sender_lid: sender.lid }), addressing_mode: from.endsWith('lid') ? 'lid' : 'pn' }
		if (account === sender.account && targets.length) attrs.recipient = bare(to)
		deliver(account, jidDecode(jid).device ?? 0, 'message', attrs, [...enc, ...(enc.some(e => e.attrs.type === 'pkmsg') && identity ? [identity] : []), ...extra])
	}
}

function relayReceipt(sender, node) {
	const { to, id, type, participant, recipient } = node.attrs
	const { server, device } = jidDecode(to)
	const inGroup = server === 'g.us'
	const target = findAccount(inGroup ? (participant ?? sender.jid) : to)
	if (!target) return
	const addressed = inGroup && participant ? jidDecode(participant).device : device
	const from = address(sender, inGroup ? 'lid' : server)
	const attrs = { id, t: `${now()}`, ...(type ? { type } : {}), ...(inGroup ? { from: to, participant: from } : { from }), ...(recipient ? { recipient } : {}) }
	for (const other of addressed === undefined ? target.devices.keys() : [addressed]) {
		if (target === sender.account && other === sender.id) continue
		deliver(target, other, 'receipt', attrs, node.content)
	}
}

class Connection {
	constructor(socket) {
		this.socket = socket
		this.noise = new NoiseResponder(identity, data => socket.send(data))
		this.tag = 0
		this.queue = Promise.resolve()
		/** Messages the device did not confirm yet, by id. */
		this.unconfirmed = new Map()
		socket.on('message', data => {
			this.queue = this.queue.then(() => this.onData(data)).catch(error => {
				process.stderr.write(`fake server: ${error.stack}\n`)
				socket.close()
			})
		})
		socket.on('close', () => {
			if (this.device?.connection === this) this.leave()
		})
	}

	/** What the device did not confirm waits for its next connection. */
	leave() {
		this.device.connection = undefined
		this.device.offline.unshift(...this.unconfirmed.values())
		this.unconfirmed.clear()
	}

	send(tag, attrs = {}, content) {
		if (tag === 'message') this.unconfirmed.set(attrs.id, { tag, attrs, content })
		this.noise.write(encodeBinaryNode({ tag, attrs, content }))
	}

	async onData(data) {
		for (const event of this.noise.feed(data)) {
			if (event.payload) this.onLogin(event.payload, event.staticKey)
			else await this.onStanza(await decodeBinaryNode(event.data))
		}
	}

	onLogin(payload, staticKey) {
		this.payload = proto.ClientPayload.toObject(payload, { longs: Number, enums: String })
		this.staticKey = staticKey
		if (payload.devicePairingData) return this.askToPair(payload.devicePairingData)

		const device = accounts.get(String(payload.username))?.devices.get(payload.device ?? 0)
		if (!device || !device.noiseKey.equals(staticKey)) return this.send('failure', { reason: '401', location: 'test' })
		if (device.connection) {
			device.connection.send('stream:error', {}, [{ tag: 'conflict', attrs: { type: 'replaced' } }])
			device.connection.socket.close()
			device.connection.leave()
		}
		device.connection = this
		this.device = device
		device.payloads.push(this.payload)
		this.send('success', { t: `${now()}`, lid: device.lid, location: 'test', props: '1' })
		this.send('ib', {}, [{ tag: 'edge_routing', attrs: {}, content: [{ tag: 'routing_info', attrs: {}, content: Buffer.from([8, 5, 8, 9]) }] }])
		this.send('ib', { from: SERVER }, [{ tag: 'offline_preview', attrs: { count: `${device.offline.length}` } }])
		if (!device.offline.length) this.send('ib', { from: SERVER }, [{ tag: 'offline', attrs: { count: '0' } }])
		if (device.payloads.length === 2) device.account.primary.welcome(device)
	}

	askToPair(data) {
		this.registration = {
			registrationId: Buffer.from(data.eRegid).readUInt32BE(0),
			identity: Buffer.from(data.eIdent),
			signedPreKey: { id: Buffer.from(data.eSkeyId), value: Buffer.from(data.eSkeyVal), signature: Buffer.from(data.eSkeySig) },
			deviceProps: proto.DeviceProps.toObject(proto.DeviceProps.decode(data.deviceProps), { enums: String })
		}
		const refs = Array.from({ length: 6 }, () => `2@${randomBytes(24).toString('base64')}`)
		refs.forEach(ref => unpaired.set(ref, this))
		this.send('iq', { from: SERVER, type: 'set', id: `${++this.tag}`, xmlns: 'md' }, [
			{ tag: 'pair-device', attrs: {}, content: refs.map(ref => ({ tag: 'ref', attrs: {}, content: Buffer.from(ref) })) }
		])
	}

	/** The phone scanned the QR: hand out an account and a device id. */
	pair({ identityKey, advSecret, phone = String(nextPhone++) }) {
		const account = accounts.get(phone) ?? {
			phone,
			lid: `9${phone}`,
			accountKey: Curve.generateKeyPair(),
			name: `User ${phone}`,
			devices: new Map(),
			collections: new Map()
		}
		account.primary ??= new Phone(account, { accounts, bundle, relay, syncAppState })
		accounts.set(phone, account)
		const id = Math.max(0, ...account.devices.keys()) + 1
		const details = proto.ADVDeviceIdentity.encode({ rawId: 7, timestamp: now(), keyIndex: id, accountType: 0, deviceType: 0 }).finish()
		const signed = proto.ADVSignedDeviceIdentity.encode({
			details,
			accountSignatureKey: account.accountKey.public,
			accountSignature: Curve.sign(account.accountKey.private, Buffer.concat([Buffer.from([6, 0]), details, identityKey]))
		}).finish()
		const wrapped = proto.ADVSignedDeviceIdentityHMAC.encode({ details: signed, hmac: hmacSign(signed, advSecret) }).finish()
		this.device = {
			account,
			id,
			jid: `${phone}:${id}@${SERVER}`,
			lid: `${account.lid}:${id}@lid`,
			noiseKey: this.staticKey,
			...this.registration,
			payloads: [this.payload],
			preKeys: new Map(),
			stanzas: [],
			offline: []
		}
		this.send('iq', { from: SERVER, type: 'set', id: `${++this.tag}`, xmlns: 'md', t: `${now()}` }, [
			{
				tag: 'pair-success',
				attrs: {},
				content: [
					{ tag: 'device-identity', attrs: {}, content: wrapped },
					{ tag: 'platform', attrs: { name: 'android' } },
					{ tag: 'device', attrs: { jid: this.device.jid, lid: this.device.lid } }
				]
			}
		])
		return this.device
	}

	onPairSigned(node) {
		const encoded = child(child(node, 'pair-device-sign'), 'device-identity')
		const signed = proto.ADVSignedDeviceIdentity.decode(encoded.content)
		const { account, identity: key } = this.device
		const message = Buffer.concat([Buffer.from([6, 1]), signed.details, key, account.accountKey.public])
		if (!Curve.verify(key, message, signed.deviceSignature)) throw new Error('bad device signature')
		this.device.signedIdentity = Buffer.from(encoded.content)
		account.devices.set(this.device.id, this.device)
		// Everyone who may write to the account hears about the new device.
		for (const other of accounts.values()) {
			for (const id of other.devices.keys()) {
				if (other === account && id === this.device.id) continue
				deliver(other, id, 'notification', { from: `${account.phone}@${SERVER}`, lid: `${account.lid}@lid`, type: 'devices', id: `d${++stanzaId}`, t: `${now()}` }, [
					{ tag: 'add', attrs: { device_hash: '2:test' }, content: [{ tag: 'device', attrs: { jid: this.device.jid, lid: this.device.lid, 'key-index': `${this.device.id}` } }, deviceList(account)] }
				])
			}
		}
		this.send('stream:error', { code: '515' })
		this.socket.close()
	}

	async onStanza(node) {
		if (node.tag === 'iq' && node.attrs.type === 'result') {
			if (child(node, 'pair-device-sign')) this.onPairSigned(node)
			return
		}
		if (node.tag === 'receipt' || node.tag === 'ack') {
			for (const id of [node.attrs.id, ...children(child(node, 'list'), 'item').map(item => item.attrs.id)]) this.unconfirmed.delete(id)
		}
		;(this.device?.stanzas ?? (this.early ??= [])).push(node)
		if (node.tag === 'iq') {
			const content = await answer(this, node)
			if (content === null) return
			this.send('iq', { from: node.attrs.to ?? SERVER, type: content?.error ? 'error' : 'result', id: node.attrs.id }, content?.error ? [{ tag: 'error', attrs: content.error }] : content)
		} else if (node.tag === 'ib' && child(node, 'offline_batch')) {
			const { offline } = this.device
			const batch = offline.splice(0, Number(child(node, 'offline_batch').attrs.count))
			for (const { tag, attrs, content } of batch) this.send(tag, { ...attrs, offline: '0' }, content)
			this.delivered = (this.delivered ?? 0) + batch.length
			if (!offline.length) this.send('ib', { from: SERVER }, [{ tag: 'offline', attrs: { count: `${this.delivered}` } }])
		} else if (node.tag === 'message') {
			const { to, id } = node.attrs
			const ack = { class: 'message', id, from: to, t: `${now()}` }
			if (to.endsWith('@newsletter')) {
				const number = channels.receive(this.device, node)
				return this.send('ack', { ...ack, ...(number ? { server_id: `${number}` } : {}) })
			}
			this.send('ack', ack)
			relay(this.device, node)
		} else if (node.tag === 'call') {
			await calls.receive(this.device, node)
		} else if (node.tag === 'receipt') {
			this.send('ack', { class: 'receipt', id: node.attrs.id, from: node.attrs.to, ...(node.attrs.type ? { type: node.attrs.type } : {}) })
			relayReceipt(this.device, node)
		} else if (node.tag === 'chatstate') {
			const { to } = node.attrs
			const inGroup = to.endsWith('@g.us')
			for (const account of inGroup ? groups.get(to).accounts() : [findAccount(to)]) {
				if (account === this.device.account) continue
				const from = bare(address(this.device, inGroup ? 'lid' : jidDecode(to).server))
				for (const id of account.devices.keys()) if (account.devices.get(id).connection) deliver(account, id, 'chatstate', inGroup ? { from: to, participant: from } : { from }, node.content)
			}
		} else if (node.tag === 'presence') {
			const { account } = this.device
			if (node.attrs.type === 'subscribe') (account.watchers ??= new Set()).size, (findAccount(node.attrs.to).watchers ??= new Set()).add([this.device, node.attrs.to])
			else if (node.attrs.type === 'available' || node.attrs.type === 'unavailable') {
				if (node.attrs.name) account.name = node.attrs.name
				for (const [device, from] of account.watchers ?? []) device.connection?.send('presence', { from, ...(node.attrs.type === 'unavailable' ? { type: 'unavailable', last: `${now()}` } : {}) })
			}
		}
	}
}

/** Numbers as big-endian bytes. */
const big = (value, length) => {
	const out = Buffer.alloc(length)
	out.writeUIntBE(value, 0, length)
	return out
}

/** The keys to start a session with a device. */
function bundle(jid) {
	const account = findAccount(jid)
	const id = jidDecode(jid).device ?? 0
	const device = id === 0 ? account?.primary.keys() : account?.devices.get(id)
	if (!device) return { tag: 'user', attrs: { jid }, content: [{ tag: 'error', attrs: { code: '406', text: 'not-acceptable' } }] }
	const [preKey] = device.preKeys
	if (preKey) device.preKeys.delete(preKey[0])
	const key = (tag, { id, value, signature }) => ({
		tag,
		attrs: {},
		content: [
			{ tag: 'id', attrs: {}, content: Buffer.isBuffer(id) ? id : big(id, 3) },
			{ tag: 'value', attrs: {}, content: value },
			...(signature ? [{ tag: 'signature', attrs: {}, content: signature }] : [])
		]
	})
	return {
		tag: 'user',
		attrs: { jid, t: `${now()}` },
		content: [
			{ tag: 'registration', attrs: {}, content: big(device.registrationId, 4) },
			{ tag: 'type', attrs: {}, content: Buffer.from([5]) },
			{ tag: 'identity', attrs: {}, content: device.identity },
			key('skey', device.signedPreKey),
			...(preKey ? [key('key', { id: preKey[0], value: preKey[1] })] : []),
			...(device.signedIdentity ? [{ tag: 'device-identity', attrs: {}, content: device.signedIdentity }] : [])
		]
	}
}

/** What the server holds of a device's keys, for the device to compare. */
function digest(device) {
	const { id, value, signature } = device.signedPreKey
	const leaf = (tag, content) => ({ tag, attrs: {}, content })
	const ids = [...device.preKeys.keys()].sort((a, b) => a - b)
	const hash = createHash('sha1').update(device.identity).update(value).update(signature)
	for (const key of ids) hash.update(device.preKeys.get(key))
	return [
		leaf('digest', [
			leaf('registration', big(device.registrationId, 4)),
			leaf('type', Buffer.from([5])),
			leaf('identity', device.identity),
			leaf('skey', [leaf('id', Buffer.isBuffer(id) ? id : big(id, 3)), leaf('value', value), leaf('signature', signature)]),
			leaf('list', ids.map(key => leaf('id', big(key, 3)))),
			leaf('hash', hash.digest())
		])
	]
}

/** The account's list of its devices, signed by the phone. */
function deviceList(account) {
	const ids = [...account.devices.keys()]
	const details = proto.ADVKeyIndexList.encode({ rawId: 7, timestamp: now(), currentIndex: Math.max(0, ...ids), validIndexes: [0, ...ids] }).finish()
	const accountSignature = Curve.sign(account.accountKey.private, Buffer.concat([Buffer.from([6, 2]), details]))
	return { tag: 'key-index-list', attrs: { ts: `${now()}` }, content: Buffer.from(proto.ADVSignedKeyIndexList.encode({ details, accountSignature }).finish()) }
}

/** App state: patches are numbered, stored and passed to the account's other devices. */
function syncAppState(device, query) {
	const { account } = device
	const results = children(query, 'collection').map(({ attrs, content }) => {
		const { name } = attrs
		const patches = account.collections.get(name) ?? []
		account.collections.set(name, patches)
		const known = Number(attrs.version ?? 0)
		const patch = (content ?? []).find(c => c.tag === 'patch')
		const list = from => patches.slice(from).map(content => ({ tag: 'patch', attrs: {}, content }))
		if (patch) {
			if (known !== patches.length) {
				return { tag: 'collection', attrs: { name, type: 'error', version: `${patches.length}` }, content: [{ tag: 'error', attrs: { code: '409', text: 'conflict' } }, { tag: 'patches', attrs: {}, content: list(known) }] }
			}
			const decoded = proto.SyncdPatch.decode(patch.content)
			decoded.version = { version: patches.length + 1 }
			patches.push(Buffer.from(proto.SyncdPatch.encode(decoded).finish()))
			for (const id of account.devices.keys()) {
				if (id !== device.id) deliver(account, id, 'notification', { type: 'server_sync', from: SERVER, id: `s${++stanzaId}`, t: `${now()}` }, [{ tag: 'collection', attrs: { name, version: `${patches.length}` } }])
			}
			return { tag: 'collection', attrs: { name, version: `${patches.length}` } }
		}
		return { tag: 'collection', attrs: { name, version: `${patches.length}`, has_more_patches: 'false' }, content: known < patches.length ? [{ tag: 'patches', attrs: {}, content: list(known) }] : undefined }
	})
	return [{ tag: 'sync', attrs: {}, content: results }]
}

/** The content of the answer to a query; `{error}` refuses it and null stays silent. */
const answer = async (connection, node) => {
	const { device } = connection
	const [query] = Array.isArray(node.content) ? node.content : []
	switch (node.attrs.xmlns) {
		case 'encrypt':
			if (node.attrs.type === 'get' && query.tag === 'count') return [{ tag: 'count', attrs: { value: `${device.preKeys.size}` } }]
			if (query.tag === 'digest') return digest(device)
			if (query.tag === 'identity') return [{ tag: 'list', attrs: {}, content: children(query, 'user').map(({ attrs }) => ({ tag: 'user', attrs, content: [{ tag: 'identity', attrs: {}, content: Buffer.from(findAccount(attrs.jid).accountKey.public) }] })) }]
			if (query.tag === 'rotate') {
				const key = child(query, 'skey')
				device.signedPreKey = { id: bytes(child(key, 'id')), value: bytes(child(key, 'value')), signature: bytes(child(key, 'signature')) }
				return []
			}
			if (node.attrs.type === 'get' && query.tag === 'key') return [{ tag: 'list', attrs: {}, content: children(query, 'user').map(u => bundle(u.attrs.jid)) }]
			for (const key of children(child(node, 'list'), 'key')) device.preKeys.set(uint(child(key, 'id')), bytes(child(key, 'value')))
			return []
		case 'w:sync:app:state':
			return syncAppState(device, query)
		case 'abt':
			return [{ tag: 'props', attrs: { protocol: '1', ab_key: 'k', hash: 'h', refresh: '86400' }, content: ['23845', '24610', '32553'].map(code => ({ tag: 'prop', attrs: { config_code: code, config_value: '1' } })) }]
		case 'privacy': {
			if (query.tag === 'tokens') return []
			const settings = (device.account.privacy ??= { last: 'all', online: 'all', profile: 'all', status: 'all', readreceipts: 'all', groupadd: 'all', calladd: 'all', messages: 'all' })
			const categories = () => Object.entries(settings).map(([name, value]) => ({ tag: 'category', attrs: { name, value } }))
			if (node.attrs.type === 'set') for (const { attrs } of query.content) settings[attrs.name] = attrs.value
			return [{ tag: 'privacy', attrs: {}, content: categories() }]
		}
		case 'blocklist': {
			const blocked = (device.account.blocked ??= new Map())
			if (node.attrs.type === 'set') query.attrs.action === 'block' ? blocked.set(query.attrs.jid, query.attrs) : blocked.delete(query.attrs.jid)
			return [{ tag: 'list', attrs: { dhash: `h${blocked.size}` }, content: [...blocked.keys()].map(jid => ({ tag: 'item', attrs: { jid, t: `${now()}` } })) }]
		}
		case 'w:g2':
			return groups.answer(device, node, query)
		case 'newsletter':
			return channels.answer(device, node, query)
		case 'w:mex': {
			const { variables } = JSON.parse(Buffer.from(query.content).toString())
			const { account } = device
			const data = groups.query(account, query.attrs.query_id, variables) ?? shops.query(query.attrs.query_id, variables, account) ?? channels.query(account, query.attrs.query_id, variables)
			return [{ tag: 'result', attrs: {}, content: Buffer.from(JSON.stringify({ data })) }]
		}
		case 'w:biz':
			return shops.answer(device.account, node, query)
		case 'fb:thrift_iq':
			return shops.authorize(device, query)
		case 'passive':
			return [{ tag: query.tag, attrs: {} }]
		case 'w:profile:picture': {
			const jid = node.attrs.target ?? device.jid
			const owner = jid.endsWith('@g.us') ? groups.get(jid) : findAccount(jid)
			if (node.attrs.type === 'get') {
				const { id, type } = owner.picture ? { id: owner.picture, type: query.attrs.type } : {}
				return [id ? { tag: 'picture', attrs: { id, type, url: `https://pps.test/${id}-${type}.jpg` } } : { tag: 'picture', attrs: {}, content: [{ tag: 'error', attrs: { code: '404', text: 'item-not-found' } }] }]
			}
			owner.picture = query ? `${++stanzaId}` : undefined
			return [{ tag: 'picture', attrs: { id: owner.picture ?? '0' } }]
		}
		case 'w:m':
			return [{ tag: 'media_conn', attrs: { auth: 'test-auth', ttl: '3600', auth_ttl: '3600', max_buckets: '12' }, content: [{ tag: 'host', attrs: { hostname: 'media.test' } }] }]
		case 'usync': {
			const requested = child(query, 'query').content.map(c => c.tag)
			const users = children(child(query, 'list'), 'user').flatMap(user => {
				const phone = bytes(child(user, 'contact'))?.toString().replace('+', '')
				const jid = phone ? `${phone}@${SERVER}` : user.attrs.jid
				const { user: name, server } = jidDecode(jid)
				const account = [...accounts.values()].find(a => (server === 'lid' ? a.lid : a.phone) === name)
				const parts = {
					contact: () => ({ tag: 'contact', attrs: { type: account ? 'in' : 'out' } }),
					lid: () => ({ tag: 'lid', attrs: account ? { val: `${account.lid}@lid` } : {} }),
					status: () => ({ tag: 'status', attrs: { t: '1700000000' }, content: Buffer.from('Hey there') }),
					devices: () => ({
						tag: 'devices',
						attrs: {},
						content: [...(account?.devices.size ? [deviceList(account)] : []), { tag: 'device-list', attrs: {}, content: [{ tag: 'device', attrs: { id: '0' } }, ...[...(account?.devices.keys() ?? [])].map(id => ({ tag: 'device', attrs: { id: `${id}`, 'key-index': `${id}` } }))] }]
					})
				}
				return { tag: 'user', attrs: { jid }, content: requested.filter(tag => parts[tag]).map(tag => parts[tag]()) }
			})
			return [{ tag: 'usync', attrs: { ...query.attrs }, content: [{ tag: 'result', attrs: {} }, { tag: 'list', attrs: {}, content: users }] }]
		}
		case 'md':
			if (query.tag === 'remove-companion-device') {
				device.account.devices.delete(device.id)
				setTimeout(() => connection.socket.close(), 50)
			}
			if (query.tag === 'link_code_companion_reg') {
				connection.companionHello = query
				return [{ tag: 'link_code_companion_reg', attrs: { stage: 'companion_hello' }, content: [{ tag: 'link_code_pairing_ref', attrs: {}, content: randomBytes(16) }] }]
			}
			return []
		default:
			return []
	}
}

/** Stanzas in a form JSON can carry. */
const plain = node => ({
	tag: node.tag,
	attrs: node.attrs,
	...(node.content === undefined ? {} : { content: Array.isArray(node.content) ? node.content.map(plain) : { $b: Buffer.from(node.content).toString('base64') } })
})
const parse = node => ({
	tag: node.tag,
	attrs: node.attrs ?? {},
	content: Array.isArray(node.content) ? node.content.map(parse) : node.content?.$b !== undefined ? Buffer.from(node.content.$b, 'base64') : node.content
})

const routes = {
	'/scan': ({ qr, phone }) => {
		const [ref, , identityKey, advSecret] = qr.split('#').pop().split(',')
		const connection = unpaired.get(ref)
		if (!connection) throw new Error('unknown ref')
		const { jid, lid } = connection.pair({ identityKey: Buffer.from(identityKey, 'base64'), advSecret: Buffer.from(advSecret, 'base64'), phone })
		return { jid, lid }
	},
	'/send': ({ jid, node }) => {
		const device = findDevice(jid)
		const { tag, attrs, content } = parse(node)
		if (device.connection) device.connection.send(tag, attrs, content)
		else device.offline.push({ tag, attrs, content })
		return {}
	},
	'/phone': ({ jid }) => findAccount(jid).primary.received,
	'/phone/send': ({ jid, to, message }) => findAccount(jid).primary.write(to, message).then(id => ({ id })),
	'/history': ({ jid, sync }) => findAccount(jid).primary.sendHistory(findDevice(jid), sync).then(() => ({})),
	'/setting': ({ jid, ...change }) => findAccount(jid).primary.change(change).then(() => ({})),
	'/settings': ({ jid, collection }) => findAccount(jid).primary.settings(collection),
	'/drop': ({ jid }) => {
		findDevice(jid).connection.socket.terminate()
		return {}
	},
	'/call': ({ id }) => calls.counts(id),
	'/call/lose': ({ id }) => (calls.lose(id), {}),
	'/stanzas': ({ jid }) => findDevice(jid).stanzas.map(plain),
	'/payloads': ({ jid }) => findDevice(jid).payloads,
	'/device': ({ jid }) => {
		const { registrationId, preKeys, deviceProps } = findDevice(jid)
		return { registrationId, preKeys: preKeys.size, deviceProps }
	}
}

const http = createServer((request, response) => {
	const chunks = []
	request.on('data', chunk => chunks.push(chunk))
	request.on('end', async () => {
		const url = new URL(request.url, 'http://localhost')
		response.setHeader('Access-Control-Allow-Origin', '*')
		response.setHeader('Access-Control-Allow-Headers', '*')
		if (request.method === 'OPTIONS') return response.end()
		if (url.pathname.startsWith('/engine/')) {
			const name = url.pathname.split('/').pop()
			response.setHeader('Content-Type', name.endsWith('.js') ? 'text/javascript' : 'application/wasm')
			return createReadStream(new URL(`../../web/${name}`, import.meta.url)).pipe(response)
		}
		if (url.pathname.startsWith('/media/')) {
			// Uploads go to /media/<host>/<kind>/<token>, and come back from the same path.
			const path = url.pathname.split('/').slice(3).join('/')
			if (request.method === 'POST') {
				if (path === 'graphql') return response.end(JSON.stringify(shops.graph(JSON.parse(Buffer.concat(chunks)))))
				if (url.searchParams.has('resume')) return response.end(JSON.stringify(media.has(path) ? { resume: 'complete', url: `https://media.test/${path}`, direct_path: `/${path}` } : { resume: 'none' }))
				media.set(path, Buffer.concat(chunks))
				return response.end(JSON.stringify({ url: `https://media.test/${path}`, direct_path: `/${path}`, handle: 'h' }))
			}
			if (!media.has(path)) response.statusCode = 404
			return response.end(media.get(path))
		}
		try {
			const args = request.method === 'POST' ? JSON.parse(Buffer.concat(chunks)) : Object.fromEntries(url.searchParams)
			const result = await routes[url.pathname](args)
			response.end(JSON.stringify(result))
		} catch (error) {
			response.statusCode = 400
			response.end(JSON.stringify({ error: String(error?.stack ?? error) }))
		}
	})
})
new WebSocketServer({ server: http }).on('connection', socket => new Connection(socket))
http.listen(Number(process.argv[2] ?? 0), '127.0.0.1', () => {
	console.log(JSON.stringify({ port: http.address().port, rootKey: Buffer.from(identity.root.public).toString('base64'), relay: fingerprint }))
})
// Stops with the test that started it.
process.stdin.resume()
process.stdin.on('end', () => process.exit(0))
