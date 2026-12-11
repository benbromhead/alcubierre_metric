// Run: node --test plugins/swarm/test/swarm.test.ts  (node >= 22.18: built-in sqlite + type stripping)
import assert from "node:assert/strict";
import { DatabaseSync } from "node:sqlite";
import { test } from "node:test";
import { LEASE_MS, STALE_MS, Store } from "../extension/store.ts";
import { BoardView, keyOf } from "../extension/view.ts";

function setup() {
	const clock = { t: 1_700_000_000_000 };
	const store = new Store(new DatabaseSync(":memory:"), () => clock.t);
	const swarm = store.createSwarm("ship it", "/repo");
	const join = (handle: string, role: string, session = `sess-${handle}`) =>
		store.join(swarm.id, { handle, role, agentId: handle, sessionId: session, pid: 1, model: `p/${handle}` });
	return { clock, store, swarm, join };
}

test("claims follow priority and dependencies", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	const [build, docs] = store.addTasks(swarm.id, lead, [
		{ key: "build", title: "build", priority: 1 },
		{ title: "docs", deps: ["build"], priority: 5 },
	]);
	assert.deepEqual(JSON.parse(docs.deps), [build.id]);
	assert.equal(store.claim(swarm.id, w1).task?.id, build.id, "docs outranks build but waits on it");
	assert.match(store.claim(swarm.id, w1, docs.id).reason ?? "", new RegExp(`waiting on #${build.id}`));
	store.updateTask(swarm.id, w1, build.id, "done", "built");
	assert.equal(store.claim(swarm.id, w1).task?.id, docs.id);
	assert.throws(() => store.addTasks(swarm.id, lead, [{ title: "x", deps: ["later"] }, { key: "later", title: "y" }]));
});

test("expired leases are reclaimable, renewed by activity, and announced", () => {
	const { clock, store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	const w2 = join("W2", "worker");
	const [task] = store.addTasks(swarm.id, lead, [{ title: "t" }]);
	store.claim(swarm.id, w1);
	clock.t += LEASE_MS - 1000;
	store.touch(swarm.id, "W1", { state: "working" });
	clock.t += LEASE_MS - 1000;
	assert.match(store.claim(swarm.id, w2, task.id).reason ?? "", /claimed by W1/, "touch renewed the lease");
	clock.t += 2000;
	const res = store.claim(swarm.id, w2, task.id);
	assert.equal(res.task?.claimed_by, "W2");
	assert.equal(res.task?.attempts, 2);
	assert.equal(res.reclaimed?.recipient, "Main");
	assert.throws(() => store.updateTask(swarm.id, w1, task.id, "done"), /claimed by W2/);
});

test("recipients default to the coordinator and inboxes track delivery", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	join("W2", "worker");
	assert.equal(store.post(swarm.id, w1, { body: "hi" }).recipient, "Main");
	assert.equal(store.post(swarm.id, lead, { body: "all" }).recipient, "*");
	assert.equal(store.post(swarm.id, lead, { to: "@workers", body: "go", kind: "directive" }).recipient, "@worker");
	assert.equal(store.post(swarm.id, { handle: "user", role: "operator" }, { body: "status?" }).recipient, "Main");
	store.post(swarm.id, { handle: "user", role: "operator" }, { body: "typed into Main", origin: "sess-Main" });
	assert.throws(() => store.post(swarm.id, lead, { to: "nobody", body: "x" }), /unknown recipient/);
	const inbox = store.inbox(swarm.id, "W2");
	assert.deepEqual(
		inbox.map(p => p.body),
		["all", "go"],
	);
	assert.deepEqual(store.recipients(inbox[1]).map(m => m.handle).sort(), ["W1", "W2"]);
	store.markDelivered("W2", [inbox[0].id]);
	assert.deepEqual(
		store.inbox(swarm.id, "W2").map(p => p.body),
		["go"],
	);
	assert.deepEqual(
		store.inbox(swarm.id, "Main").map(p => p.body),
		["hi", "status?"],
		"own posts and posts mirrored from Main's own session excluded",
	);
});

test("a new coordinator takes over and the old one becomes lead", () => {
	const { store, swarm, join } = setup();
	const main = join("Main", "coordinator");
	join("Coord", "coordinator");
	assert.equal(store.swarm(swarm.id)?.coordinator, "Coord");
	assert.equal(store.member(swarm.id, "Main")?.role, "lead");
	store.post(swarm.id, main, { to: "*", body: "broadcast" });
	const w = join("W1", "worker");
	assert.equal(store.post(swarm.id, w, { to: "coordinator", body: "x" }).recipient, "Coord");
	store.post(swarm.id, store.member(swarm.id, "Coord")!, { body: "to all" });
	assert.deepEqual(store.inbox(swarm.id, "Main"), [], "leads skip broadcasts");
});

test("handles are unique per session; rejoin keeps the handle", () => {
	const { store, swarm, join } = setup();
	join("Main", "coordinator", "s1");
	assert.equal(join("Main", "worker", "s2").handle, "Main-2");
	assert.equal(join("Main", "coordinator", "s1").handle, "Main");
	assert.equal(store.memberBySession("s2")?.handle, "Main-2");
	assert.equal(store.memberByAgent("Main", 1)?.swarm, swarm.id);
});

test("task updates: claimant or coordinator only; release clears the claim; report goes to coordinator", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	const w2 = join("W2", "worker");
	const [task] = store.addTasks(swarm.id, lead, [{ title: "t", assignee: "W1" }]);
	assert.match(store.claim(swarm.id, w2, task.id).reason ?? "", /assigned to W1/);
	store.claim(swarm.id, w1);
	assert.throws(() => store.updateTask(swarm.id, w2, task.id, "done"));
	const released = store.updateTask(swarm.id, w1, task.id, "open", "handing back");
	assert.equal(released.task.claimed_by, null);
	assert.equal(released.report?.recipient, "Main");
	assert.equal(released.report?.task, task.id);
	store.claim(swarm.id, w1);
	assert.equal(store.updateTask(swarm.id, lead, task.id, "cancelled").report, undefined);
});

test("status flags stale members, expired leases, and stalls", () => {
	const { clock, store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	store.addTasks(swarm.id, lead, [{ title: "a" }, { title: "b" }]);
	store.claim(swarm.id, w1);
	store.touch(swarm.id, "W1", { state: "working" });
	assert.equal(store.status(swarm.id).stalled, false);
	clock.t += Math.max(STALE_MS, LEASE_MS) + 1;
	const st = store.status(swarm.id);
	assert.equal(st.members.find(m => m.handle === "W1")?.health, "stale");
	assert.equal(st.expired.length, 1);
	assert.equal(st.stalled, true);
	assert.equal(st.counts.open, 1);
});

const plainTheme = new Proxy(
	{},
	{ get: (_t, key) => (key === "symbols" ? {} : (a: string, b?: string) => (b === undefined ? a : b)) },
);

test("board renders exactly the screen height at any size", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	store.addTasks(swarm.id, lead, Array.from({ length: 30 }, (_, i) => ({ title: `task ${i}` })));
	for (let i = 0; i < 80; i++) store.post(swarm.id, i % 2 ? w1 : lead, { body: `post ${i}\nsecond line` });
	for (const [rows, cols] of [
		[12, 60],
		[40, 160],
		[80, 200],
	]) {
		const view = new BoardView(store, swarm.id, plainTheme as never, () => ({ rows, columns: cols }), () => {});
		const lines = view.render(cols);
		assert.equal(lines.length, rows, `${rows}x${cols}`);
		assert.ok(lines.some(l => l.includes("post 79")), "follow shows newest post");
		view.handleInput("\t");
		view.handleInput("\x1b[B");
		assert.equal(view.render(cols).length, rows);
	}
});

test("keyOf decodes legacy and kitty sequences", () => {
	assert.equal(keyOf("\x1b"), "esc");
	assert.equal(keyOf("\x1b[27u"), "esc");
	assert.equal(keyOf("\r"), "enter");
	assert.equal(keyOf("\x1b[13u"), "enter");
	assert.equal(keyOf("\x1b[9;2u"), "shift+tab");
	assert.equal(keyOf("\x1b[Z"), "shift+tab");
	assert.equal(keyOf("\x1b[1;1:3A"), undefined, "kitty release ignored");
	assert.equal(keyOf("\x1b[B"), "down");
	assert.equal(keyOf("\x1b[106u"), "j");
	assert.equal(keyOf("m"), "m");
});
