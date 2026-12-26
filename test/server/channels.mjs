// Channels on the test server, and the GraphQL queries about them.
const child = (node, tag) => (Array.isArray(node?.content) ? node.content.find(c => c.tag === tag) : undefined)
const JOIN = '24404358912487870'
const now = () => Math.floor(Date.now() / 1000)
let nextChannel = 120363000000000900n
let nextNotice = 0

export class Channels {
	constructor(world) {
		this.world = world
		this.all = new Map()
	}

	/** The way the server describes a channel to someone. */
	describe(channel, account) {
		const role = channel.owner === account ? 'OWNER' : channel.followers.has(account) ? 'SUBSCRIBER' : 'GUEST'
		const picture = channel.picture ? { direct_path: `/v/channel-${channel.picture}` } : null
		return {
			id: channel.id,
			state: { type: 'ACTIVE' },
			thread_metadata: { name: { text: channel.name }, description: { text: channel.description ?? '' }, subscribers_count: `${channel.followers.size}`, verification: 'UNVERIFIED', invite: channel.invite, creation_time: `${channel.created}`, picture, preview: picture },
			viewer_metadata: { role, settings: Object.entries(channel.settings.get(account) ?? {}).map(([type, value]) => ({ type, value })) }
		}
	}

	get(id) {
		const channel = this.all.get(id) ?? [...this.all.values()].find(c => c.invite === id)
		if (!channel) throw new Error(`no channel ${id}`)
		return channel
	}

	query(account, id, variables) {
		const { input, newsletter_id: channelId, updates } = variables
		switch (id) {
			case '25149874324715067': {
				const jid = `${nextChannel++}@newsletter`
				const channel = { id: jid, name: input.name, description: input.description, owner: account, followers: new Map([[account, now()]]), settings: new Map(), invite: `CH${nextChannel}`, created: now(), messages: [] }
				this.all.set(jid, channel)
				return { xwa2_newsletter_create: this.describe(channel, account) }
			}
			case '25399611239711790':
				return { xwa2_newsletter_subscribed: [...this.all.values()].filter(c => c.followers.has(account)).map(c => this.describe(c, account)) }
			case '27456920720571478':
				return { xwa2_newsletter: this.describe(this.get(input.key), account) }
			case '30062808666639665':
				return { xwa2_newsletter_delete_v2: this.all.delete(channelId) ? { id: channelId } : null }
			case '27472091235714801': {
				const { followers, owner } = this.get(input.newsletter_id)
				return { xwa2_newsletter_followers: { followers: { edges: [...followers].map(([a, t]) => ({ node: { id: `${a.lid}@lid`, pn: `${a.phone}@s.whatsapp.net`, display_name: a.name }, role: a === owner ? 'OWNER' : 'SUBSCRIBER', follow_time: `${t}` })) } } }
			}
		}
		if (updates) {
			const channel = this.get(channelId)
			if (updates.name !== undefined) channel.name = updates.name
			if (updates.description !== undefined) channel.description = updates.description
			if (updates.picture !== undefined) channel.picture = updates.picture ? ++nextNotice : undefined
			return { xwa2_newsletter_update: this.describe(channel, account) }
		}
		if (input?.type && input.value) {
			const channel = this.get(input.newsletter_id)
			const mine = channel.settings.get(account) ?? {}
			mine[input.type] = input.value
			channel.settings.set(account, mine)
			return { xwa2_newsletter_update_user_setting: { id: channel.id } }
		}
		const channel = this.get(channelId)
		if (id === JOIN) channel.followers.set(account, now())
		else channel.followers.delete(account)
		return id === JOIN ? { xwa2_newsletter_join_v2: this.describe(channel, account) } : { xwa2_newsletter_leave_v2: { id: channel.id } }
	}

	/** A post, reaction, vote, edit or deletion. Returns the post's number. */
	receive(device, node) {
		const channel = this.get(node.attrs.to)
		const { type, id, edit, server_id: target } = node.attrs
		const post = channel.messages.find(m => (target ? m.server === Number(target) : m.id === id))
		const { account } = device
		if (type === 'reaction') {
			const { code } = child(node, 'reaction').attrs
			code ? post.reactions.set(account, code) : post.reactions.delete(account)
			return this.update(channel, post)
		}
		if (child(node, 'votes')) {
			post.votes.set(account, child(node, 'votes').content.map(v => Buffer.from(v.content)))
			return this.update(channel, post)
		}
		if (account !== channel.owner) return
		const plaintext = child(node, 'plaintext')
		if (edit) {
			Object.assign(post, { edited: Date.now(), plaintext, edit })
		} else {
			channel.messages.push({ id, type, server: channel.messages.length + 101, t: now(), plaintext, reactions: new Map(), votes: new Map(), author: account })
		}
		const sent = edit ? post : channel.messages.at(-1)
		for (const follower of channel.followers.keys()) {
			for (const other of follower.devices.keys()) {
				if (follower === account && other === device.id) continue
				this.world.deliver(follower, other, 'message', { from: channel.id, id, type, server_id: `${sent.server}`, t: `${sent.t}`, ...(edit ? { edit } : {}) }, node.content)
			}
		}
		return sent.server
	}

	counts(post) {
		const tally = list => Object.entries(list.reduce((all, key) => ({ ...all, [key]: (all[key] ?? 0) + 1 }), {}))
		return [
			{ tag: 'reactions', attrs: {}, content: tally([...post.reactions.values()]).map(([code, count]) => ({ tag: 'reaction', attrs: { code, count: `${count}` } })) },
			{ tag: 'votes', attrs: {}, content: tally([...post.votes.values()].flat().map(v => v.toString('hex'))).map(([hash, count]) => ({ tag: 'vote', attrs: { count: `${count}` }, content: Buffer.from(hash, 'hex') })) }
		]
	}

	update(channel, post) {
		const content = [{ tag: 'live_updates', attrs: {}, content: [{ tag: 'messages', attrs: { t: `${now()}` }, content: [{ tag: 'message', attrs: { server_id: `${post.server}`, id: post.id }, content: this.counts(post) }] }] }]
		for (const [account, id] of channel.watchers ?? []) this.world.deliver(account, id, 'notification', { from: channel.id, type: 'newsletter', id: `n${++nextNotice}`, t: `${now()}` }, content)
	}

	answer(device, node, query) {
		if (query.tag === 'live_updates') {
			;(this.get(node.attrs.to).watchers ??= []).push([device.account, device.id])
			return [{ tag: 'live_updates', attrs: { duration: '300' } }]
		}
		if (query.tag === 'messages') {
			const { jid, count, before } = query.attrs
			const channel = this.get(jid)
			const found = channel.messages.filter(m => !before || m.server < Number(before)).slice(-Number(count))
			return [{
				tag: 'messages',
				attrs: { jid, t: `${now()}` },
				content: found.map(m => ({
					tag: 'message',
					attrs: { id: m.id, server_id: `${m.server}`, t: `${m.t}`, type: m.type, ...(m.author === device.account ? { is_sender: 'true' } : {}) },
					content: [m.plaintext ?? { tag: 'plaintext', attrs: {} }, ...(m.edited ? [{ tag: 'meta', attrs: { msg_edit_t: `${m.edited}`, original_msg_t: `${m.t}` } }] : []), ...this.counts(m), { tag: 'views_count', attrs: { count: '7' } }]
				}))
			}]
		}
		return []
	}
}
