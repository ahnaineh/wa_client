// Lets two real Baileys talk through the test server, to check the server itself.
import { spawn } from 'node:child_process'
import { createInterface } from 'node:readline'

const lines = child => createInterface({ input: child.stdout })
const server = spawn('node', ['server.mjs'], { stdio: ['pipe', 'pipe', 'inherit'] })
const { port, rootKey } = JSON.parse(await new Promise(resolve => lines(server).once('line', resolve)))
const peer = phone => {
	const child = spawn('node', ['baileys_peer.mjs', port, rootKey, phone], { stdio: ['pipe', 'pipe', 'inherit'] })
	const waiting = new Map()
	const seen = []
	let id = 0
	lines(child).on('line', line => {
		const m = JSON.parse(line)
		if (m.id !== undefined) waiting.get(m.id)(m)
		else seen.push(m)
	})
	const until = async test => {
		for (let i = 0; i < 400; i++) {
			const found = seen.find(test)
			if (found) return found.data
			await new Promise(r => setTimeout(r, 25))
		}
		throw new Error(`nothing for ${phone}; saw ${seen.map(s => s.event)}`)
	}
	const call = async (method, ...args) => {
		const m = await new Promise(resolve => {
			waiting.set(++id, resolve)
			child.stdin.write(JSON.stringify({ id, method, args }) + '\n')
		})
		if (m.error) throw new Error(m.error)
		return m.result
	}
	return { until, call, seen, child }
}
const text = t => s => s.event === 'messages.upsert' && s.data.messages.some(m => (m.message?.conversation ?? m.message?.extendedTextMessage?.text) === t)
const a = peer('15551110001')
const b = peer('15551110002')
await a.until(s => s.event === 'open')
await b.until(s => s.event === 'open')
console.log('both open')
await a.call('sendMessage', '15551110002@s.whatsapp.net', { text: 'hello' })
const got = await b.until(text('hello'))
console.log('direct ok', JSON.stringify(got.messages[0].key))
await b.call('sendMessage', got.messages[0].key.remoteJid, { text: 'hi back' })
await a.until(text('hi back'))
console.log('answer ok')
const group = await a.call('groupCreate', 'Test', ['15551110002@s.whatsapp.net'])
await a.call('sendMessage', group.id, { text: 'group hello' })
await b.until(text('group hello'))
await b.call('sendMessage', group.id, { text: 'group back' })
await a.until(text('group back'))
console.log('group ok')
const image = await a.call('sendMessage', '15551110002@s.whatsapp.net', { document: { type: 'Buffer', data: Buffer.from('file!').toString('base64') }, fileName: 'x.txt', mimetype: 'text/plain' })
console.log('media ok', image.key.id)
const phone = await (await fetch(`http://127.0.0.1:${port}/phone?jid=15551110002@s.whatsapp.net`)).json()
console.log('phone got', phone.map(p => p.error ?? p.tag ?? Object.keys(p.message).join()).join(' | '))
a.child.stdin.end(); b.child.stdin.end(); server.stdin.end()
process.exit(0)
