// Groups on the test server.
const child = (node, tag) => (Array.isArray(node?.content) ? node.content.find(c => c.tag === tag) : undefined)
const children = (node, tag) => (Array.isArray(node?.content) ? node.content.filter(c => c.tag === tag) : [])
const now = () => Math.floor(Date.now() / 1000)
let nextGroup = 120363000000000100n
let nextNotice = 0

class Group {
	constructor(id, subject, creator) {
		Object.assign(this, { id, subject, creator, created: now(), members: new Map([[creator, 'superadmin']]), settings: {}, invite: `CODE${nextGroup}`, requests: new Map(), modes: new Map() })
	}
	accounts() {
		return [...this.members.keys()]
	}
	node() {
		const flags = Object.entries(this.settings).filter(([, v]) => v).map(([tag, v]) => ({ tag, attrs: v === true ? {} : v }))
		return {
			tag: 'group',
			attrs: { id: this.id, creation: `${this.created}`, creator: `${this.creator.lid}@lid`, creator_pn: `${this.creator.phone}@s.whatsapp.net`, subject: this.subject, s_t: `${this.created}`, s_o: `${this.creator.lid}@lid`, size: `${this.members.size}`, addressing_mode: 'lid' },
			content: [
				...flags,
				...this.modes.values(),
				...(this.community ? [{ tag: 'parent', attrs: this.closed ? { default_membership_approval_mode: 'request_required' } : {} }] : []),
				...(this.parent ? [{ tag: 'linked_parent', attrs: { jid: `${this.parent.id}@g.us` } }] : []),
				...(this.main ? [{ tag: 'default_sub_group', attrs: {} }] : []),
				...(this.description ? [{ tag: 'description', attrs: { id: 'D1', t: `${now()}`, participant: `${this.creator.lid}@lid` }, content: [{ tag: 'body', attrs: {}, content: Buffer.from(this.description) }] }] : []),
				...[...this.members].map(([a, role]) => ({ tag: 'participant', attrs: { jid: `${a.lid}@lid`, phone_number: `${a.phone}@s.whatsapp.net`, ...(role === 'member' ? {} : { type: role }) } }))
			]
		}
	}
}

export class Groups {
	constructor(world) {
		this.world = world
		this.all = new Map()
	}

	get(jid) {
		const group = this.all.get(jid.split('@')[0])
		if (!group) throw new Error(`no group ${jid}`)
		return group
	}

	/** The groups of a community. */
	within(community) {
		return [...this.all.values()].filter(g => g.parent === community)
	}

	query(account, id, { group_id: jid }) {
		if (id !== '9935467776504344') return
		const describe = g => ({ id: `${g.id}@g.us`, subject: { value: g.subject }, participants_count: g.members.size, properties: { general_chat: !!g.general, hidden_group: false } })
		const groups = this.within(this.get(jid))
		return { xwa2_group_query_by_id: { default_sub_group: groups.filter(g => g.main).map(describe)[0] ?? null, sub_groups: { edges: groups.filter(g => !g.main).map(g => ({ node: describe(g) })) } } }
	}

	/** Tells every device of every member, and `also`, but not the one that did it. */
	notify(group, device, action, also = []) {
		const attrs = { from: `${group.id}@g.us`, type: 'w:gp2', id: `g${++nextNotice}`, t: `${now()}`, participant: `${device.account.lid}@lid`, participant_pn: `${device.account.phone}@s.whatsapp.net`, notify: device.account.name, addressing_mode: 'lid' }
		for (const account of new Set([...group.accounts(), ...also])) {
			for (const id of account.devices.keys()) {
				if (account === device.account && id === device.id) continue
				this.world.deliver(account, id, 'notification', attrs, [action])
			}
		}
	}

	answer(device, node, query) {
		const me = device.account
		const participant = account => ({ tag: 'participant', attrs: { jid: `${account.lid}@lid`, phone_number: `${account.phone}@s.whatsapp.net` } })
		const everyone = list => children(list, 'participant').map(p => this.world.findAccount(p.attrs.jid))
		if (query.tag === 'create') {
			const group = new Group(`${nextGroup++}`, query.attrs.subject, me)
			for (const account of everyone(query)) if (account) group.members.set(account, 'member')
			const described = child(child(query, 'description'), 'body')
			if (described) group.description = Buffer.from(described.content).toString()
			for (const tag of ['member_add_mode', 'membership_approval_mode']) if (child(query, tag)) group.modes.set(tag, child(query, tag))
			const seconds = child(query, 'ephemeral')?.attrs.expiration
			if (seconds) group.settings.ephemeral = { expiration: seconds }
			this.all.set(group.id, group)
			if (child(query, 'linked_parent')) group.parent = this.get(child(query, 'linked_parent').attrs.jid)
			if (child(query, 'parent')) {
				group.community = true
				group.closed = 'default_membership_approval_mode' in child(query, 'parent').attrs
				for (const [tag, subject] of [['main', group.subject], ['general', 'General']]) {
					if (tag === 'general' && !child(query, 'create_general_chat')) continue
					const sub = new Group(`${nextGroup++}`, subject, me)
					Object.assign(sub, { parent: group, [tag]: true })
					this.all.set(sub.id, sub)
				}
			}
			this.notify(group, device, { tag: 'create', attrs: { type: 'new' }, content: [group.node()] })
			return [group.node()]
		}
		if (query.tag === 'participating') {
			return [{ tag: 'groups', attrs: {}, content: [...this.all.values()].filter(g => g.members.has(me)).map(g => g.node()) }]
		}
		if (query.tag === 'invite' && node.attrs.to === '@g.us' || query.tag === 'invite' && !node.attrs.to.match(/^\d/)) {
			const group = [...this.all.values()].find(g => g.invite === query.attrs.code)
			if (!group) return { error: { code: '404', text: 'item-not-found' } }
			if (node.attrs.type === 'get') return [group.node()]
			if (child(group.modes.get('membership_approval_mode'), 'group_join')?.attrs.state === 'on') {
				group.requests.set(me, now())
				this.notify(group, device, { tag: 'created_membership_requests', attrs: { request_method: 'invite_link' }, content: [{ tag: 'requested_user', attrs: participant(me).attrs }] })
				return [{ tag: 'membership_approval_request', attrs: { jid: `${group.id}@g.us` } }]
			}
			group.members.set(me, 'member')
			this.notify(group, device, { tag: 'add', attrs: { reason: 'invite' }, content: [participant(me)] })
			return [{ tag: 'group', attrs: { jid: `${group.id}@g.us` } }]
		}
		if (query.tag === 'leave') {
			for (const { attrs } of query.content) {
				const group = this.get(attrs.id ?? attrs.jid)
				this.notify(group, device, { tag: 'remove', attrs: {}, content: [participant(me)] })
				group.members.delete(me)
			}
			return [{ tag: 'leave', attrs: {}, content: query.content.map(g => ({ tag: 'group', attrs: { ...g.attrs, type: '200' } })) }]
		}
		const group = this.get(node.attrs.to)
		if (query.tag === 'query_linked') return [{ tag: 'linked_group', attrs: {}, content: [this.get(query.attrs.jid).node()] }]
		if (query.tag === 'join_linked_group') {
			this.get(query.attrs.jid).members.set(me, 'member')
			return undefined
		}
		if (query.tag === 'linked_groups_participants') {
			return [{ tag: query.tag, attrs: {}, content: [...new Set(this.within(group).flatMap(g => g.accounts()))].map(participant) }]
		}
		if (query.tag === 'query') return [group.node()]
		const role = group.members.get(me)
		if (!role) return { error: { code: '403', text: 'forbidden' } }
		if (query.tag === 'invite') {
			if (node.attrs.type === 'set') group.invite = `CODE${Date.now()}`
			return [{ tag: 'invite', attrs: { code: group.invite } }]
		}
		if (role === 'member') return { error: { code: '403', text: 'forbidden' } }
		if (query.tag === 'membership_approval_requests') {
			return [{ tag: query.tag, attrs: {}, content: [...group.requests].map(([a, t]) => ({ tag: 'membership_approval_request', attrs: { ...participant(a).attrs, request_time: `${t}` } })) }]
		}
		if (query.tag === 'membership_requests_action') {
			const [action] = query.content
			const accounts = everyone(action)
			for (const account of accounts) {
				group.requests.delete(account)
				if (action.tag === 'approve') group.members.set(account, 'member')
			}
			if (action.tag === 'approve') this.notify(group, device, { tag: 'add', attrs: {}, content: accounts.map(participant) })
			return [{ tag: query.tag, attrs: {}, content: [{ tag: action.tag, attrs: {}, content: accounts.map(participant) }] }]
		}
		if (query.tag === 'links' || query.tag === 'unlink') {
			const list = query.tag === 'links' ? query.content[0] : query
			const results = list.content.map(({ attrs: { jid } }) => {
				const linked = this.all.get(jid.split('@')[0])
				if (!linked) return { tag: 'group', attrs: { jid, error: '404' } }
				linked.parent = query.tag === 'links' ? group : undefined
				return { tag: 'group', attrs: { jid } }
			})
			const answer = { ...list, content: results }
			return [query.tag === 'links' ? { ...query, content: [answer] } : answer]
		}
		if (query.tag === 'delete_parent') {
			for (const sub of this.within(group)) sub.main ? this.all.delete(sub.id) : (sub.parent = undefined)
			this.all.delete(group.id)
			return []
		}
		if (query.tag === 'remove' && query.attrs.linked_groups) for (const sub of this.within(group)) for (const account of everyone(query)) sub.members.delete(account)
		const change = { add: 'member', promote: 'admin', demote: 'member', remove: null }
		if (query.tag in change) {
			const accounts = everyone(query)
			this.notify(group, device, { tag: query.tag, attrs: {}, content: accounts.map(participant) }, query.tag === 'add' ? accounts : [])
			for (const account of accounts) change[query.tag] ? group.members.set(account, change[query.tag]) : group.members.delete(account)
			return [{ tag: query.tag, attrs: {}, content: accounts.map(participant) }]
		}
		const flags = { announcement: ['announcement', true], not_announcement: ['announcement'], locked: ['locked', true], unlocked: ['locked'], ephemeral: ['ephemeral', query.attrs], not_ephemeral: ['ephemeral'] }
		if (query.tag in flags) group.settings[flags[query.tag][0]] = flags[query.tag][1]
		// These come back the way they were set.
		if (['member_add_mode', 'membership_approval_mode', 'member_link_mode'].includes(query.tag)) group.modes.set(query.tag, query)
		if (query.tag === 'subject') group.subject = Buffer.from(query.content).toString()
		if (query.tag === 'description') group.description = child(query, 'body') ? Buffer.from(child(query, 'body').content).toString() : undefined
		this.notify(group, device, query.tag === 'subject' ? { tag: 'subject', attrs: { subject: group.subject, s_t: `${now()}`, s_o: `${me.lid}@lid` } } : query)
		return []
	}
}
