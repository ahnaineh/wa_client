// The phone of an account: device 0, with a Signal session of its own.
import { randomBytes } from 'node:crypto'
import { deflateSync } from 'node:zlib'
import { addTransactionCapability, Curve, initAuthCreds, jidDecode, proto } from 'baileys'
import { makeLibSignalRepository } from 'baileys/lib/Signal/libsignal.js'
import { decodePatches, encodeSyncdPatch, newLTHashState } from 'baileys/lib/Utils/chat-utils.js'
import { parseAndInjectE2ESessions } from 'baileys/lib/Utils/signal.js'

const child = (node, tag) => (Array.isArray(node?.content) ? node.content.find(c => c.tag === tag) : undefined)
const silent = { level: 'silent', trace() {}, debug() {}, info() {}, warn() {}, error() {}, child: () => silent }

const pad = message => {
	const encoded = Buffer.from(proto.Message.encode(proto.Message.fromObject(message)).finish())
	const count = (randomBytes(1)[0] & 15) + 1
	return Buffer.concat([encoded, Buffer.alloc(count, count)])
}
const unpad = data => data.subarray(0, data.length - data.at(-1))

export class Phone {
	constructor(account, world) {
		this.account = account
		this.world = world
		this.received = []
		const store = {}
		this.creds = { ...initAuthCreds(), signedIdentityKey: account.accountKey }
		this.creds.signedPreKey = (() => {
			const keyPair = Curve.generateKeyPair()
			return { keyId: 1, keyPair, signature: Curve.sign(account.accountKey.private, Buffer.concat([Buffer.from([5]), keyPair.public])) }
		})()
		const keys = addTransactionCapability(
			{
				get: async (type, ids) => Object.fromEntries(ids.filter(id => store[type]?.[id]).map(id => [id, store[type][id]])),
				set: async set => {
					for (const type in set) for (const id in set[type]) (store[type] ??= {})[id] = set[type][id] ?? undefined
				}
			},
			silent,
			{ maxCommitRetries: 3, delayBetweenTriesMs: 10 }
		)
		this.signal = makeLibSignalRepository({ creds: this.creds, keys }, silent)
		this.preKeys = new Map()
		const made = {}
		for (let id = 1; id <= 200; id++) {
			made[id] = Curve.generateKeyPair()
			this.preKeys.set(id, Buffer.from(made[id].public))
		}
		this.ready = keys.set({ 'pre-key': made })
		this.queue = this.ready
		this.appStateKey = { keyId: { keyId: Buffer.from([0, 0, 0, 1, 2, 3]) }, keyData: { keyData: randomBytes(32), fingerprint: { rawId: 7, currentIndex: 1, deviceIndexes: [0, 1] }, timestamp: `${Date.now()}` } }
		this.jid = `${account.phone}@s.whatsapp.net`
		this.lid = `${account.lid}@lid`
		this.id = 0
	}

	keys() {
		const { keyId, keyPair, signature } = this.creds.signedPreKey
		return {
			registrationId: this.creds.registrationId,
			identity: Buffer.from(this.account.accountKey.public),
			signedPreKey: { id: keyId, value: Buffer.from(keyPair.public), signature: Buffer.from(signature) },
			preKeys: this.preKeys
		}
	}

	/** Sessions live under the private id, however someone was reached. */
	canonical(jid) {
		const { user, server, device } = jidDecode(jid)
		if (server === 'lid') return jid
		const { lid } = this.world.accounts.get(user)
		return `${lid}${device ? `:${device}` : ''}@lid`
	}

	async encrypt(address, message) {
		const jid = this.canonical(address)
		await this.ready
		const { exists } = await this.signal.validateSession(jid)
		if (!exists) await parseAndInjectE2ESessions({ tag: 'iq', attrs: {}, content: [{ tag: 'list', attrs: {}, content: [this.world.bundle(jid)] }] }, this.signal)
		const { type, ciphertext } = await this.signal.encryptMessage({ jid, data: pad(message) })
		return { tag: 'enc', attrs: { v: '2', type }, content: Buffer.from(ciphertext) }
	}

	receive(node) {
		// One at a time, as sessions change with each message.
		this.queue = this.queue.then(() => this.open(node)).catch(error => this.received.push({ error: String(error?.stack ?? error), attrs: node.attrs }))
	}

	async open(node) {
		if (node.tag !== 'message') return void this.received.push({ tag: node.tag, attrs: node.attrs })
		const author = this.canonical(node.attrs.participant ?? node.attrs.from)
		for (const enc of node.content.filter(c => c.tag === 'enc')) {
			const { type } = enc.attrs
			const data =
				type === 'skmsg'
					? await this.signal.decryptGroupMessage({ group: node.attrs.from, authorJid: author, msg: enc.content })
					: await this.signal.decryptMessage({ jid: author, type, ciphertext: enc.content })
			let message = proto.Message.decode(unpad(Buffer.from(data)))
			message = message.deviceSentMessage?.message ?? message
			if (message.senderKeyDistributionMessage) {
				await this.signal.processSenderKeyDistributionMessage({ item: message.senderKeyDistributionMessage, authorJid: author })
			}
			const kind = message.protocolMessage?.type
			if (kind === proto.Message.ProtocolMessage.Type.APP_STATE_SYNC_KEY_REQUEST) await this.shareKeys(author)
			this.received.push({ attrs: node.attrs, type, message: proto.Message.toObject(message, { longs: Number, enums: String, bytes: String }) })
		}
	}

	async toDevice(jid, message, attrs = {}) {
		const enc = await this.encrypt(jid, message)
		const id = `PHONE${randomBytes(8).toString('hex').toUpperCase()}`
		this.world.relay(this, { tag: 'message', attrs: { to: jid, id, type: 'text', ...attrs }, content: [enc] })
		return id
	}

	shareKeys(jid) {
		return this.toDevice(jid, { protocolMessage: { type: 'APP_STATE_SYNC_KEY_SHARE', appStateSyncKeyShare: { keys: [this.appStateKey] } } }, { category: 'peer' })
	}

	/** What a phone sends to a device it just linked. */
	async welcome(device) {
		// Its keys arrive a moment after the login.
		if (!this.account.collections.has('critical_block')) await this.change({ collection: 'critical_block', index: ['setting_pushName'], value: { pushNameSetting: { name: this.account.name } } })
		while (!device.preKeys.size) await new Promise(resolve => setTimeout(resolve, 20))
		await this.shareKeys(device.lid)
	}

	/** The state of a collection of synced settings, checked the way a client does. */
	async collection(name) {
		const patches = (this.account.collections.get(name) ?? []).map(patch => proto.SyncdPatch.decode(patch))
		return decodePatches(name, patches, newLTHashState(), async () => this.appStateKey.keyData, {}, undefined, silent, true)
	}

	/** Every synced setting that was set, latest last. */
	async settings(name) {
		const { mutationMap } = await this.collection(name)
		return Object.values(mutationMap).map(({ index, syncAction }) => ({ index, value: proto.SyncActionValue.toObject(syncAction.value, { longs: Number, enums: String }) }))
	}

	/** Changes a synced setting, such as pinning a chat. */
	async change({ collection, index, value, version = 1, remove = false }) {
		const { state } = await this.collection(collection)
		const syncAction = proto.SyncActionValue.fromObject({ timestamp: Date.now(), ...value })
		const keyId = this.appStateKey.keyId.keyId.toString('base64')
		const { patch } = await encodeSyncdPatch({ type: collection, index, syncAction, apiVersion: version, operation: remove ? 1 : 0 }, keyId, state, async () => this.appStateKey.keyData)
		const content = [{ tag: 'patch', attrs: {}, content: Buffer.from(proto.SyncdPatch.encode(patch).finish()) }]
		this.world.syncAppState(this, { content: [{ tag: 'collection', attrs: { name: collection, version: `${state.version}` }, content }] })
	}

	/** Writes to a person, on all their devices, with a copy for this account's others. */
	async write(to, message) {
		const id = `PHONE${randomBytes(8).toString('hex').toUpperCase()}`
		const { user, server } = jidDecode(to)
		const account = [...this.world.accounts.values()].find(a => (server === 'lid' ? a.lid : a.phone) === user)
		const targets = []
		for (const device of account.devices.keys()) {
			const jid = `${user}:${device}@${server}`
			targets.push({ tag: 'to', attrs: { jid }, content: [await this.encrypt(jid, message)] })
		}
		for (const device of this.account.devices.keys()) {
			const jid = `${this.account.lid}:${device}@lid`
			targets.push({ tag: 'to', attrs: { jid }, content: [await this.encrypt(jid, { deviceSentMessage: { destinationJid: to, message } })] })
		}
		this.world.relay(this, { tag: 'message', attrs: { to, id, type: 'text' }, content: [{ tag: 'participants', attrs: {}, content: targets }] })
		return id
	}

	/** `sync` is a HistorySync as JSON; it travels inside the notification. */
	async sendHistory(device, sync) {
		const payload = deflateSync(proto.HistorySync.encode(proto.HistorySync.fromObject(sync)).finish())
		await this.toDevice(device.lid, { protocolMessage: { type: 'HISTORY_SYNC_NOTIFICATION', historySyncNotification: { syncType: sync.syncType, chunkOrder: 1, progress: 100, initialHistBootstrapInlinePayload: payload } } }, { category: 'peer' })
	}
}
