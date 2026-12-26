// The server's side of WhatsApp's Noise_XX_25519_AESGCM_SHA256 handshake.
import { createCipheriv, createDecipheriv, createHash, hkdfSync } from 'node:crypto'
import { Curve, proto } from 'baileys'

const sha256 = (...parts) => createHash('sha256').update(Buffer.concat(parts)).digest()
const iv = counter => {
	const out = Buffer.alloc(12)
	out.writeUInt32BE(counter, 8)
	return out
}
const seal = (key, counter, data, aad) => {
	const cipher = createCipheriv('aes-256-gcm', key, iv(counter))
	cipher.setAAD(aad)
	return Buffer.concat([cipher.update(data), cipher.final(), cipher.getAuthTag()])
}
const open = (key, counter, data, aad) => {
	const cipher = createDecipheriv('aes-256-gcm', key, iv(counter))
	cipher.setAAD(aad)
	cipher.setAuthTag(data.subarray(-16))
	return Buffer.concat([cipher.update(data.subarray(0, -16)), cipher.final()])
}
const expand = (salt, input) => {
	const out = Buffer.from(hkdfSync('sha256', input, salt, '', 64))
	return [out.subarray(0, 32), out.subarray(32)]
}

/** A root, an intermediate and a leaf certificate for a new static key. */
export const makeIdentity = () => {
	const [root, intermediate, server] = [Curve.generateKeyPair(), Curve.generateKeyPair(), Curve.generateKeyPair()]
	const certificate = (signer, details) => {
		const bytes = proto.CertChain.NoiseCertificate.Details.encode(details).finish()
		return { details: bytes, signature: Curve.sign(signer.private, bytes) }
	}
	const chain = proto.CertChain.encode({
		intermediate: certificate(root, { serial: 1, issuerSerial: 0, key: intermediate.public }),
		leaf: certificate(intermediate, { serial: 2, issuerSerial: 1, key: server.public })
	}).finish()
	return { root, server, chain }
}

export class NoiseResponder {
	#buffer = Buffer.alloc(0)
	#stage = 'intro'
	#ephemeral = Curve.generateKeyPair()
	#counter = 0
	#reads = 0
	#writes = 0

	constructor(identity, send) {
		this.identity = identity
		this.send = send
	}

	#authenticate(data) {
		this.#hash = sha256(this.#hash, data)
	}
	#hash
	#chainKey
	#key
	#mix(secret) {
		;[this.#chainKey, this.#key] = expand(this.#chainKey, secret)
		this.#counter = 0
	}
	#encrypt(data) {
		const out = seal(this.#key, this.#counter++, data, this.#hash)
		this.#authenticate(out)
		return out
	}
	#decrypt(data) {
		const out = open(this.#key, this.#counter++, data, this.#hash)
		this.#authenticate(data)
		return out
	}

	#frame(data) {
		const size = Buffer.alloc(3)
		size.writeUIntBE(data.length, 0, 3)
		this.send(Buffer.concat([size, data]))
	}

	/** Sends a transport frame. */
	write(data) {
		this.#frame(seal(this.#writeKey, this.#writes++, data, Buffer.alloc(0)))
	}
	#writeKey
	#readKey

	/** Returns the events the new bytes complete: `{payload}` once, then `{data}`. */
	feed(bytes) {
		this.#buffer = Buffer.concat([this.#buffer, bytes])
		const events = []
		if (this.#stage === 'intro') {
			if (this.#buffer.subarray(0, 2).toString() === 'ED') {
				const size = this.#buffer.readUIntBE(4, 3)
				this.routingInfo = this.#buffer.subarray(7, 7 + size)
				this.#buffer = this.#buffer.subarray(7 + size)
			}
			const header = this.#buffer.subarray(0, 4)
			if (header.subarray(0, 2).toString() !== 'WA') throw new Error('bad connection header')
			this.#hash = Buffer.from('Noise_XX_25519_AESGCM_SHA256\0\0\0\0')
			this.#chainKey = this.#key = this.#hash
			this.#authenticate(header)
			this.#buffer = this.#buffer.subarray(4)
			this.#stage = 'hello'
		}
		while (this.#buffer.length >= 3) {
			const size = this.#buffer.readUIntBE(0, 3)
			if (this.#buffer.length < 3 + size) break
			const frame = this.#buffer.subarray(3, 3 + size)
			this.#buffer = this.#buffer.subarray(3 + size)
			if (this.#stage === 'hello') this.#onHello(proto.HandshakeMessage.decode(frame).clientHello)
			else if (this.#stage === 'finish') events.push(this.#onFinish(proto.HandshakeMessage.decode(frame).clientFinish))
			else events.push({ data: open(this.#readKey, this.#reads++, frame, Buffer.alloc(0)) })
		}
		return events
	}

	#onHello({ ephemeral }) {
		this.#authenticate(ephemeral)
		this.#authenticate(this.#ephemeral.public)
		this.#mix(Curve.sharedKey(this.#ephemeral.private, ephemeral))
		const { server, chain } = this.identity
		const encryptedStatic = this.#encrypt(server.public)
		this.#mix(Curve.sharedKey(server.private, ephemeral))
		const payload = this.#encrypt(chain)
		this.#frame(
			proto.HandshakeMessage.encode({
				serverHello: { ephemeral: this.#ephemeral.public, static: encryptedStatic, payload }
			}).finish()
		)
		this.#stage = 'finish'
	}

	#onFinish(finish) {
		const staticKey = this.#decrypt(Buffer.from(finish.static))
		this.#mix(Curve.sharedKey(this.#ephemeral.private, staticKey))
		const payload = this.#decrypt(Buffer.from(finish.payload))
		;[this.#readKey, this.#writeKey] = expand(this.#chainKey, Buffer.alloc(0))
		this.#stage = 'transport'
		return { payload: proto.ClientPayload.decode(payload), staticKey }
	}
}
