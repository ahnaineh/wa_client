// The real Baileys as the other side of a test. Reads commands as JSON lines
// {id, method, args} and answers {id, result | error}; events arrive as {event, data}.
//
//   node baileys_peer.mjs <server port> <root key> [phone]
import http from 'node:http'
import https from 'node:https'
import { syncBuiltinESMExports } from 'node:module'
import { createInterface } from 'node:readline'
import makeWASocket, { BufferJSON, downloadMediaMessage, initAuthCreds, proto } from 'baileys'

const [port, rootKey, phone] = process.argv.slice(2)
const say = line => process.stdout.write(JSON.stringify(line, BufferJSON.replacer) + '\n')
const silent = { level: 'silent', trace() {}, debug() {}, info() {}, warn() {}, error: (...a) => process.stderr.write(`baileys: ${a.map(x => x?.stack ?? JSON.stringify(x)).join(' ')}\n`), child: () => silent }

// Its media goes to the test server as well.
const direct = globalThis.fetch
const redirect = url => String(url).replace(/^https:\/\/[^/]+\//, `http://127.0.0.1:${port}/media/any/`)
globalThis.fetch = (url, options) => direct(redirect(url), options && { ...options, dispatcher: undefined })

https.request = (options, callback) => http.request({ ...options, hostname: '127.0.0.1', port, path: `/media/any${options.path}`, agent: undefined }, callback)
syncBuiltinESMExports()

const data = {}
const auth = {
	creds: initAuthCreds(),
	keys: {
		get: async (type, ids) => Object.fromEntries(ids.filter(id => data[type]?.[id]).map(id => [id, data[type][id]])),
		set: async set => {
			for (const t in set) for (const id in set[t]) (data[t] ??= {})[id] = set[t][id] ?? undefined
		}
	}
}
const sent = new Map()
let sock
let scanned

function start() {
	sock = makeWASocket({
		auth,
		logger: silent,
		waWebSocketUrl: `ws://127.0.0.1:${port}/ws/chat`,
		noiseCertificateRoot: { publicKey: Buffer.from(rootKey, 'base64') },
		getMessage: async key => sent.get(key.id),
		shouldSyncHistoryMessage: () => true
	})
	sock.ev.on('creds.update', update => Object.assign(auth.creds, update))
	sock.ev.on('connection.update', async update => {
		if (update.qr && !scanned) {
			scanned = true
			await direct(`http://127.0.0.1:${port}/scan`, { method: 'POST', body: JSON.stringify({ qr: update.qr, phone }) })
		}
		if (update.connection === 'open') say({ event: 'open', data: { id: sock.user.id, lid: sock.user.lid } })
		if (update.connection === 'close') {
			const code = update.lastDisconnect?.error?.output?.statusCode
			if (code === 515) start()
			else say({ event: 'close', data: { code } })
		}
	})
	for (const name of ['messages.upsert', 'messages.update', 'message-receipt.update', 'messages.reaction', 'groups.upsert', 'groups.update', 'group-participants.update', 'presence.update', 'chats.update', 'contacts.upsert', 'contacts.update', 'messaging-history.set', 'messages.media-update', 'blocklist.update']) {
		sock.ev.on(name, data => say({ event: name, data }))
	}
}
start()

const methods = {
	sendMessage: async (...args) => {
		const message = await sock.sendMessage(...args)
		sent.set(message.key.id, message.message)
		return message
	},
	download: async message => (await downloadMediaMessage({ ...message, message: proto.Message.fromObject(message.message) }, 'buffer', {})).toString('base64')
}
createInterface({ input: process.stdin }).on('line', async line => {
	const { id, method, args } = JSON.parse(line, BufferJSON.reviver)
	try {
		say({ id, result: (await (methods[method] ?? sock[method].bind(sock))(...args)) ?? null })
	} catch (error) {
		say({ id, error: String(error?.stack ?? error) })
	}
}).on('close', () => process.exit(0))
