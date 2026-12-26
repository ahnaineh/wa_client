// Calls: passes signals between devices, and gives every call a relay.
import { randomBytes } from 'node:crypto'
import { jidDecode } from 'baileys'
import { Relay } from './relay.mjs'

const leaf = (tag, content, attrs = {}) => ({ tag, attrs, content })
const children = (node, tag) => (Array.isArray(node?.content) ? node.content : []).filter(c => c.tag === tag)
const child = (node, tag) => children(node, tag)[0]

export class Calls {
	constructor({ deliver, findAccount, address, now }) {
		Object.assign(this, { deliver, findAccount, address, now })
		this.calls = new Map()
		this.links = new Map()
		this.sequence = 0
	}

	/** The `<relay>` block that tells one side how to reach the relay. */
	block({ relay, id, tokens }, own, other) {
		return {
			tag: 'relay',
			attrs: { uuid: id.slice(0, 16), self_pid: `${own}`, ...(other === undefined
				? { participant_uuid: randomBytes(16).toString('hex'), 'transaction-id': '1', warp_mi_tag_len: '4' }
				: { peer_pid: `${other}` }) },
			content: [
				leaf('key', Buffer.from(relay.password)),
				leaf('hbh_key', Buffer.from(tokens.hop.toString('base64'))),
				...(other === undefined ? [] : [leaf('warp_mi_tag_len', Buffer.from('4'))]),
				leaf('token', tokens.token, { id: '0' }),
				leaf('auth_token', tokens.auth, { id: '0' }),
				leaf('te2', Buffer.from([127, 0, 0, 1, relay.port >> 8, relay.port & 255]), { relay_id: '0', relay_name: 'test1c01', token_id: '0', auth_token_id: '0', protocol: '0', c2r_rtt: '1' })
			]
		}
	}

	async open(id) {
		const call = {
			id,
			relay: await Relay.open(randomBytes(16).toString('base64')),
			tokens: { hop: randomBytes(30), token: randomBytes(32), auth: randomBytes(16) }
		}
		this.calls.set(id, call)
		return call
	}

	async group(id, creator, media, group) {
		const call = await this.open(id)
		call.identity = { 'call-id': id, 'call-creator': creator }
		call.info = { media, 'connected-limit': '32', ...(group ? { 'group-jid': group } : {}) }
		call.members = new Map()
		call.transaction = 0
		return call
	}

	/** Only the answering device gets a PID and receives the next key. */
	connect(call, sender, capability) {
		const pid = call.members.get(sender.account)?.pid ?? call.members.size
		const device = leaf('device', capability ? [capability] : [], { jid: sender.lid, pid: `${pid}`, platform: 'web' })
		call.members.set(sender.account, { state: 'connected', sender, pid, devices: [device] })
		call.transaction++
	}

	roster(call, rekey = false) {
		const attrs = { ...call.identity, ...call.info, 'transaction-id': `${call.transaction}` }
		if (rekey) attrs.rekey = '1'
		const users = [...call.members].map(([account, { state, devices }]) =>
			leaf('user', devices, { jid: `${account.lid}@lid`, user_pn: `${account.phone}@s.whatsapp.net`, state }))
		return leaf('group_info', users, attrs)
	}

	send(call, device, action, sender) {
		const attrs = { from: `${call.id}@call`, id: `c${++this.sequence}`, t: `${this.now()}` }
		if (sender) attrs.participant = sender.lid
		device.connection?.send('call', attrs, [action])
	}

	/** One member distributes a fresh key to the rest after each change. */
	update(call) {
		const connected = [...call.members.values()].filter(m => m.state === 'connected')
		for (const member of connected) {
			const content = [this.roster(call, member === connected[0] && connected.length > 1)]
			if (!member.allocated) {
				content.push(this.block(call, member.pid))
				member.allocated = true
			}
			this.send(call, member.sender, leaf('group_update', content, call.identity))
		}
	}

	async offer(sender, action, ack) {
		const attrs = action.attrs
		const call = await this.group(attrs['call-id'], attrs['call-creator'], child(action, 'video') ? 'video' : 'audio', attrs['group-jid'])
		const users = children(child(action, 'group_info'), 'user')
		const own = users.find(user => this.findAccount(user.attrs.jid) === sender.account)
		this.connect(call, sender, child(child(own, 'device'), 'capability'))
		call.members.get(sender.account).allocated = true
		for (const user of users) {
			const account = this.findAccount(user.attrs.jid)
			if (account && account !== sender.account) call.members.set(account, { state: 'invited', pid: call.members.size, devices: children(user, 'device') })
		}
		ack([this.roster(call), this.block(call, 0)])
		const content = [...action.content.filter(c => c.tag !== 'group_info'), this.roster(call)]
		for (const [account, member] of call.members) {
			if (member.state !== 'invited') continue
			for (const target of member.devices) {
				const device = account.devices.get(jidDecode(target.attrs.jid).device)
				if (device) this.send(call, device, leaf('offer', content, attrs), sender)
			}
		}
	}

	control(call, sender, action) {
		const member = call?.members.get(sender.account)
		if (!member) return
		if (action.tag === 'accept' && member.state === 'invited') {
			this.connect(call, sender, child(action, 'capability'))
			this.update(call)
		} else if (action.tag === 'terminate' || action.tag === 'reject') {
			if (member.sender && member.sender !== sender) return
			member.state = 'disconnected'
			call.transaction++
			if ([...call.members.values()].some(m => m.state === 'connected')) this.update(call)
			else this.end(call.id)
		} else if (action.tag === 'user_action' && member.sender === sender) {
			for (const other of call.members.values()) {
				if (other.state === 'connected' && other !== member) this.send(call, other.sender, action, sender)
			}
		}
	}

	async link(sender, action, ack) {
		const { media, token } = action.attrs
		if (action.tag === 'link_create') {
			const token = randomBytes(16).toString('base64url')
			this.links.set(token, { media, creator: sender })
			return ack([leaf('link_create', undefined, { token, media })])
		}
		const link = this.links.get(token)
		if (!link || link.media !== media) return ack()
		if (action.tag === 'link_query') {
			const { lid, phone } = link.creator.account
			return ack([leaf('link_query', undefined, { token, media, link_creator: `${lid}@lid`, link_creator_pn: `${phone}@s.whatsapp.net` })])
		}
		// Concurrent joiners share the same allocation. The first waits for company.
		link.call ??= this.group(`00${randomBytes(15).toString('hex')}`, link.creator.lid, media)
		const call = await link.call
		call.link = link
		this.connect(call, sender, child(action, 'capability'))
		ack([this.roster(call)])
		if ([...call.members.values()].filter(m => m.state === 'connected').length > 1) this.update(call)
	}

	async receive(sender, node) {
		const { to, id } = node.attrs
		const action = node.content[0]
		const callId = action.attrs['call-id']
		const ack = content => sender.connection?.send('ack', { class: 'call', type: action.tag, id, from: to }, content)
		const pass = (jid, content, exact = false) => {
			const { server, device = exact ? 0 : undefined } = jidDecode(jid)
			const account = this.findAccount(jid)
			if (!account) return
			const attrs = { from: this.address(sender, server), id, t: `${this.now()}`, notify: sender.account.name, platform: 'web', version: '2.3000.0' }
			for (const other of device === undefined ? [0, ...account.devices.keys()] : [device]) {
				if (account === sender.account && other === sender.id) continue
				if (other && !account.devices.get(other)?.connection && action.tag !== 'offer') continue
				this.deliver(account, other, 'call', attrs, [content])
			}
		}

		if (action.tag === 'enc_rekey') return pass(to, action, true)
		if (['link_create', 'link_query', 'link_join'].includes(action.tag)) return this.link(sender, action, ack)
		if (to === `${callId}@call`) {
			if (action.tag === 'offer') return this.offer(sender, action, ack)
			ack()
			return this.control(this.calls.get(callId), sender, action)
		}
		if (action.tag !== 'offer') {
			ack()
			// Tells one other device to stop ringing; the call goes on.
			const elsewhere = action.attrs.reason?.endsWith('_elsewhere')
			pass(to, action, elsewhere)
			if (!elsewhere && (action.tag === 'terminate' || action.tag === 'reject')) this.end(callId)
			return
		}
		const call = await this.open(callId)
		ack([this.block(call, 1, 2)])
		const targets = child(action, 'destination') ? children(child(action, 'destination'), 'to').map(({ attrs, content }) => [attrs.jid, content]) : [[to, children(action, 'enc')]]
		const rest = action.content.filter(c => !['destination', 'enc', 'device-identity', 'privacy'].includes(c.tag))
		const identity = child(action, 'device-identity')
		for (const [jid, enc] of targets) {
			const content = [...rest, ...enc, ...(identity && enc.some(e => e.attrs.type === 'pkmsg') ? [identity] : []), this.block(call, 2, 1)]
			pass(jid, { tag: 'offer', attrs: { ...action.attrs, caller_pn: `${sender.account.phone}@s.whatsapp.net` }, content }, true)
		}
	}

	end(callId) {
		const call = this.calls.get(callId)
		if (call?.link) delete call.link.call
		// What is still under way may arrive.
		if (call) setTimeout(() => call.relay.close(), 500)
	}

	lose(callId) {
		this.calls.get(callId).relay.dropOne()
	}

	/** What a call's relay carried. */
	counts(callId) {
		return this.calls.get(callId).relay.counts
	}
}
