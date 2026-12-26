// The relay that carries a call's sound and pictures: DTLS over UDP, then SCTP, then
// one data channel that both sides agreed on beforehand. Browsers check the path with
// STUN first. Everything that is not for the relay itself goes to the others.
import { createHmac, X509Certificate } from 'node:crypto'
import { createSocket } from 'node:dgram'
import { crc32 } from 'node:zlib'
import { createRequire } from 'node:module'

// werift does not export the layers below its RTCPeerConnection.
const require = createRequire(import.meta.url)
const werift = require.resolve('werift').replace(/werift\/lib\/.*/, 'werift/lib/')
const { DtlsServer } = require(`${werift}dtls/src/server.js`)
const { CipherContext } = require(`${werift}dtls/src/context/cipher.js`)
const { SCTP } = require(`${werift}sctp/src/sctp.js`)

const certificate = await CipherContext.createSelfSignedCertificateWithKey({ hash: 4, signature: 3 })
export const fingerprint = new X509Certificate(certificate.certPem).fingerprint256

const COOKIE = 0x2112a442
const BINARY = 53
const isStun = data => data.length >= 20 && data[0] < 4 && data.readUInt32BE(4) === COOKIE

function stun(type, transaction, attributes = []) {
	const body = Buffer.concat(attributes.map(([kind, value]) => {
		const head = Buffer.alloc(4)
		head.writeUInt16BE(kind)
		head.writeUInt16BE(value.length, 2)
		return Buffer.concat([head, value, Buffer.alloc((4 - (value.length % 4)) % 4)])
	}))
	const head = Buffer.alloc(8)
	head.writeUInt16BE(type)
	head.writeUInt16BE(body.length, 2)
	head.writeUInt32BE(COOKIE, 4)
	return Buffer.concat([head, transaction, body])
}

/** Adds an attribute that covers the message before it, whose length must already count it. */
function sealed(message, kind, size, seal) {
	const start = Buffer.from(message)
	start.writeUInt16BE(message.length - 20 + 4 + size, 2)
	const head = Buffer.alloc(4)
	head.writeUInt16BE(kind)
	head.writeUInt16BE(size, 2)
	return Buffer.concat([start, head, seal(start)])
}

/** Answers a browser that asks whether this path works. */
function reachable(request, { address, port }, password) {
	const mapped = Buffer.alloc(8)
	mapped[1] = 1
	mapped.writeUInt16BE(port ^ (COOKIE >>> 16), 2)
	mapped.writeUInt32BE((Buffer.from(address.split('.').map(Number)).readUInt32BE() ^ COOKIE) >>> 0, 4)
	const answer = sealed(stun(0x0101, request.subarray(8, 20), [[0x0020, mapped]]), 0x0008, 20, data => createHmac('sha1', password).update(data).digest())
	return sealed(answer, 0x8028, 4, data => {
		const sum = Buffer.alloc(4)
		sum.writeUInt32BE((crc32(data) ^ 0x5354554e) >>> 0)
		return sum
	})
}

export class Relay {
	/** `password` is what the server tells clients as the relay's `<key>`. */
	static async open(password) {
		const relay = new Relay()
		relay.password = password
		relay.members = new Map()
		relay.counts = { packets: 0, bytes: 0, lost: 0 }
		relay.socket = createSocket('udp4')
		relay.socket.on('message', (data, from) => relay.onDatagram(data, from))
		await new Promise(resolve => relay.socket.bind(0, '127.0.0.1', resolve))
		relay.port = relay.socket.address().port
		return relay
	}

	onDatagram(data, from) {
		if (isStun(data)) return this.socket.send(reachable(data, from, this.password), from.port, from.address)
		const key = `${from.address}:${from.port}`
		if (!this.members.has(key)) this.members.set(key, this.welcome(from, key))
		this.members.get(key).transport.onData?.(data)
	}

	welcome(from, key) {
		const transport = { send: async data => void (this.closed || this.socket.send(data, from.port, from.address)), close() {} }
		const dtls = new DtlsServer({ transport, cert: certificate.certPem, key: certificate.keyPem, signatureHash: certificate.signatureHash, extendedMasterSecret: true })
		const below = { send: data => dtls.send(data), close() {} }
		const sctp = SCTP.server(below, 5000)
		const member = { transport, sctp, dtls }
		dtls.onData.subscribe(data => below.onData?.(data))
		dtls.onConnect.subscribe(() => sctp.start(5000).catch(() => {}))
		dtls.onError.subscribe(error => process.stderr.write(`relay: ${error.message}\n`))
		dtls.onClose.subscribe(() => this.members.delete(key))
		sctp.onReceive.subscribe((stream, kind, data) => this.onPacket(member, data))
		return member
	}

	onPacket(member, data) {
		const send = (to, data) => void to.sctp.send(0, BINARY, data, { ordered: false, maxRetransmits: 0 }).catch(() => {})
		if (isStun(data)) {
			const answers = { 0x0001: 0x0101, 0x0003: 0x0103, 0x0801: 0x0802 }
			const type = answers[data.readUInt16BE()]
			if (type) {
				member.allocated = true
				return send(member, stun(type, data.subarray(8, 20)))
			}
		}
		this.counts.packets++
		this.counts.bytes += data.length
		for (const other of this.members.values()) if (other !== member && other.allocated) send(other, data)
	}

	/** Ends the connection to one side. */
	dropOne() {
		const [member] = this.members.values()
		member.sctp.stop().catch(() => {})
	}

	close() {
		if (this.closed) return
		this.closed = true
		for (const { sctp, dtls } of this.members.values()) {
			sctp.stop?.().catch?.(() => {})
			dtls.close()
		}
		this.socket.close()
	}
}
