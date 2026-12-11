// Run: node --test plugins/swarm/test/swarm.test.ts  (node >= 22.18: built-in sqlite + type stripping)
import assert from "node:assert/strict";
import { DatabaseSync } from "node:sqlite";
import { test } from "node:test";
import { LEASE_MS, MAX_ATTEMPTS, STALE_MS, Store } from "../extension/store.ts";
import { type BoardAction, BoardView, formatClaim, formatStatus, keyOf } from "../extension/view.ts";

const OPERATOR = { handle: "user", role: "operator" };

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
	]).tasks;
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
	const [task] = store.addTasks(swarm.id, lead, [{ title: "t" }]).tasks;
	store.claim(swarm.id, w1);
	clock.t += LEASE_MS - 1000;
	store.touch(swarm.id, "W1", { state: "working" });
	clock.t += LEASE_MS - 1000;
	assert.match(store.claim(swarm.id, w2, task.id).reason ?? "", /claimed by W1/, "touch renewed the lease");
	clock.t += 2000;
	const res = store.claim(swarm.id, w2, task.id);
	assert.equal(res.task?.claimed_by, "W2");
	assert.equal(res.task?.attempts, 2);
	assert.deepEqual(
		res.notices.map(p => [p.recipient, p.kind]),
		[["Main", "alert"]],
	);
	assert.throws(() => store.updateTask(swarm.id, w1, task.id, "done"), /claimed by W2/);
});

test("a member holds one claim at a time; renewing its own expired lease is silent", () => {
	const { clock, store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	const [a, b] = store.addTasks(swarm.id, lead, [{ title: "a" }, { title: "b" }]).tasks;
	assert.equal(store.claim(swarm.id, w1).task?.id, a.id);
	const again = store.claim(swarm.id, w1);
	assert.equal(again.task?.id, a.id, "claim() returns the task already held instead of taking a second one");
	assert.equal(store.task(swarm.id, b.id)?.status, "open");
	clock.t += LEASE_MS + 1;
	const renewed = store.claim(swarm.id, w1, a.id);
	assert.equal(renewed.task?.attempts, 1);
	assert.deepEqual(renewed.notices, []);
	assert.ok((renewed.task?.lease_until ?? 0) > clock.t);
});

test("a task whose lease keeps expiring is blocked for the coordinator instead of retried forever", () => {
	const { clock, store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const [task] = store.addTasks(swarm.id, lead, [{ title: "cursed" }]).tasks;
	for (let i = 1; i <= MAX_ATTEMPTS; i++) {
		assert.equal(store.claim(swarm.id, join(`W${i}`, "worker")).task?.id, task.id);
		clock.t += LEASE_MS + 1;
	}
	const res = store.claim(swarm.id, join("W9", "worker"));
	assert.equal(res.task, undefined);
	assert.equal(store.task(swarm.id, task.id)?.status, "blocked");
	assert.deepEqual(
		res.notices.map(p => [p.recipient, p.kind, p.task]),
		[["Main", "alert", task.id]],
	);
});

test("recipients default to the coordinator and inboxes track delivery", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	join("W2", "worker");
	assert.equal(store.post(swarm.id, w1, { body: "hi" }).recipient, "Main");
	assert.equal(store.post(swarm.id, lead, { body: "all" }).recipient, "*");
	assert.equal(store.post(swarm.id, lead, { to: "@workers", body: "go", kind: "directive" }).recipient, "@worker");
	assert.equal(store.post(swarm.id, OPERATOR, { body: "status?" }).recipient, "Main");
	store.post(swarm.id, OPERATOR, { body: "typed into Main", origin: "sess-Main" });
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

test("recipient names: @role beats a handle of the same name, exact handles beat case-insensitive ones", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	join("worker", "worker");
	join("W1", "Worker");
	join("w1", "worker");
	assert.equal(store.member(swarm.id, "W1")?.role, "worker", "roles are stored lowercase");
	assert.equal(store.post(swarm.id, lead, { to: "@worker", body: "x" }).recipient, "@worker");
	assert.equal(store.post(swarm.id, lead, { to: "worker", body: "x" }).recipient, "worker");
	assert.equal(store.post(swarm.id, lead, { to: "W1", body: "x" }).recipient, "W1");
	assert.equal(store.post(swarm.id, lead, { to: "w1", body: "x" }).recipient, "w1");
	assert.equal(store.resolveRecipient(swarm.id, "@src/foo.ts"), undefined);
	assert.equal(store.resolveRecipient(swarm.id, "@all"), "*");
});

test("identity cannot be forged through join", () => {
	const { join } = setup();
	join("Main", "coordinator");
	for (const handle of ["user", "User", "swarm", "all", "coordinator", "operator"]) {
		assert.throws(() => join(handle, "worker"), /reserved/, handle);
	}
	for (const role of ["operator", "system", "has space", ""]) {
		assert.throws(() => join("X", role), /role/, role);
	}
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
	const coord = store.member(swarm.id, "Coord");
	assert.ok(coord);
	store.post(swarm.id, coord, { body: "to all" });
	assert.deepEqual(store.inbox(swarm.id, "Main"), [], "leads skip broadcasts");
});

test("the coordinator stays coordinator when it rejoins under another role", () => {
	const { store, swarm, join } = setup();
	join("Main", "coordinator");
	const w1 = join("W1", "worker");
	store.post(swarm.id, join("Main", "coordinator"), { body: "before" });
	const back = join("Main", "lead");
	assert.equal(back.role, "coordinator");
	assert.equal(store.post(swarm.id, back, { body: "to everyone" }).recipient, "*");
	const report = store.post(swarm.id, w1, { body: "report" });
	assert.equal(report.recipient, "Main");
	assert.deepEqual(
		store.recipients(report).map(m => m.handle),
		["Main"],
	);
});

test("handles are unique per session; rejoin keeps the handle; resume finds the latest membership", () => {
	const { clock, store, swarm, join } = setup();
	join("Main", "coordinator", "s1");
	assert.equal(join("Main", "worker", "s2").handle, "Main-2");
	assert.equal(join("Main", "coordinator", "s1").handle, "Main");
	assert.equal(store.memberBySession("s2")?.handle, "Main-2");
	const other = store.createSwarm("second", "/repo");
	clock.t += 1000;
	store.join(other.id, { handle: "Main", role: "coordinator", agentId: "Main", sessionId: "s1", pid: 1 });
	clock.t += 1000;
	store.touch(swarm.id, "Main", { state: "idle" });
	assert.equal(store.memberBySession("s1")?.swarm, swarm.id, "the membership used last wins, not the one joined last");
});

test("rebind moves a membership to a new session, process and agent; left and offline members are not live", () => {
	const { store, swarm, join } = setup();
	join("Main", "coordinator", "old");
	store.rebind(swarm.id, "Main", { sessionId: "new", agentId: "Main", pid: 7 });
	assert.equal(store.memberBySession("old"), undefined);
	assert.equal(store.memberBySession("new")?.pid, 7);
	assert.equal(store.memberByAgent("Main", 7)?.handle, "Main");
	store.touch(swarm.id, "Main", { state: "offline" });
	assert.equal(store.memberByAgent("Main", 7), undefined);
	store.touch(swarm.id, "Main", { state: "left" });
	assert.equal(store.memberBySession("new"), undefined);
});

test("members who left get no posts pushed; going offline frees their claims at once", () => {
	const { clock, store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	const w2 = join("W2", "worker");
	const [task] = store.addTasks(swarm.id, lead, [{ title: "t" }]).tasks;
	store.claim(swarm.id, w1);
	store.touch(swarm.id, "W1", { state: "offline" });
	clock.t += 1000;
	assert.equal(store.status(swarm.id).expired.length, 1);
	assert.equal(store.claim(swarm.id, w2, task.id).task?.claimed_by, "W2");
	store.touch(swarm.id, "Main", { state: "left" });
	const report = store.post(swarm.id, w2, { body: "anyone?" });
	assert.deepEqual(store.recipients(report), []);
});

test("a crash while waiting for mail does not leave the member unreachable", () => {
	const { store, swarm, join } = setup();
	join("Main", "coordinator");
	join("Mon", "monitor");
	store.touch(swarm.id, "Mon", { waiting: true });
	assert.equal(store.status(swarm.id).members.find(m => m.handle === "Mon")?.health, "waiting");
	store.touch(swarm.id, "Mon", { state: "idle" });
	assert.equal(store.member(swarm.id, "Mon")?.waiting, 0);
});

test("task updates: claimant or coordinator only; release clears the claim; report goes to coordinator", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	const w2 = join("W2", "worker");
	const [task] = store.addTasks(swarm.id, lead, [{ title: "t", assignee: "@w1", role: "Workers" }]).tasks;
	assert.match(store.claim(swarm.id, w2, task.id).reason ?? "", /assigned to w1/i);
	assert.equal(store.claim(swarm.id, w1).task?.id, task.id, "assignee and role pins tolerate @, case and plural");
	assert.throws(() => store.updateTask(swarm.id, w2, task.id, "done"));
	store.updateTask(swarm.id, w1, task.id, "failed", "compiler error X");
	assert.throws(() => store.updateTask(swarm.id, w1, task.id, "done"), /coordinator/, "no longer claimed: holder cannot revise");
	store.updateTask(swarm.id, lead, task.id, "open");
	assert.equal(store.claim(swarm.id, w1).task?.result, null, "a new attempt starts without the old failure note");
	const released = store.updateTask(swarm.id, w1, task.id, "open", "handing back");
	assert.equal(released.task.claimed_by, null);
	assert.equal(released.report?.recipient, "Main");
	assert.equal(released.report?.task, task.id);
	store.claim(swarm.id, w1);
	assert.equal(store.updateTask(swarm.id, lead, task.id, "cancelled").report, undefined);
	assert.throws(() => store.updateTask(swarm.id, w1, task.id, "done"), /coordinator/, "a cancel is not overridden by the holder");
});

test("finishing a dependency wakes an idle worker for the task it unblocks, once", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	const w2 = join("W2", "worker");
	join("Mon", "monitor");
	const added = store.addTasks(swarm.id, lead, [{ key: "a", title: "a" }, { title: "b", deps: ["a"] }]);
	const [a, b] = added.tasks;
	assert.deepEqual(
		added.notices.map(p => [p.recipient, p.kind, p.task]),
		[["W1", "directive", a.id]],
		"new claimable work wakes one idle worker per task",
	);
	store.claim(swarm.id, w1);
	store.touch(swarm.id, "W1", { state: "working" });
	const done = store.updateTask(swarm.id, w1, a.id, "done", "ok");
	assert.deepEqual(
		done.notices.map(p => [p.recipient, p.kind, p.task]),
		[["W2", "directive", b.id]],
	);
	assert.deepEqual(store.addTasks(swarm.id, lead, []).notices, [], "the same open task is not announced twice");
	assert.equal(store.claim(swarm.id, w2).task?.id, b.id);
});

test("dependents of a failed or cancelled task are surfaced instead of waiting forever", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	const [a, b] = store.addTasks(swarm.id, lead, [{ key: "a", title: "a" }, { title: "b", deps: ["a"] }]).tasks;
	store.claim(swarm.id, w1);
	const failed = store.updateTask(swarm.id, w1, a.id, "failed", "no");
	assert.deepEqual(
		failed.stranded.map(t => t.id),
		[b.id],
	);
	assert.deepEqual(
		failed.notices.map(p => [p.recipient, p.kind]),
		[["Main", "alert"]],
	);
	assert.match(store.claim(swarm.id, w1, b.id).reason ?? "", new RegExp(`#${a.id}.*failed`));
	const st = store.status(swarm.id);
	assert.deepEqual(
		st.stranded.map(t => t.id),
		[b.id],
	);
	assert.match(formatStatus(store, st), new RegExp(`#${b.id}.*can never run`));
});

test("status: stalls are judged without the caller and without monitors", () => {
	const { clock, store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	join("Mon", "monitor");
	store.addTasks(swarm.id, lead, [{ title: "a" }, { title: "b" }]);
	store.claim(swarm.id, w1);
	store.touch(swarm.id, "W1", { state: "working" });
	assert.equal(store.status(swarm.id).stalled, false);
	store.touch(swarm.id, "W1", { state: "idle" });
	store.touch(swarm.id, "Mon", { state: "working" });
	assert.equal(store.status(swarm.id).stalled, true, "a busy monitor is not progress");
	store.touch(swarm.id, "Main", { state: "working" });
	assert.equal(store.status(swarm.id).stalled, false);
	assert.equal(store.status(swarm.id, "Main").stalled, true, "the caller's own turn is not progress");
	store.touch(swarm.id, "W1", { state: "working" });
	clock.t += Math.max(STALE_MS, LEASE_MS) + 1;
	const st = store.status(swarm.id);
	assert.equal(st.members.find(m => m.handle === "W1")?.health, "stale");
	assert.equal(st.expired.length, 1);
	assert.equal(st.counts.open, 1);
});

test("closing a swarm stops claims and tells everyone", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	store.addTasks(swarm.id, lead, [{ title: "a" }]);
	assert.throws(() => store.close(swarm.id, w1, "nope"), /coordinator/);
	const notice = store.close(swarm.id, lead, "all green");
	assert.equal(notice.recipient, "*");
	assert.match(notice.body, /all green/);
	assert.match(store.claim(swarm.id, w1).reason ?? "", /closed/);
	const st = store.status(swarm.id);
	assert.equal(st.closed, true);
	assert.equal(st.stalled, false);
});

test("push and pull cannot both deliver one post", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	join("W1", "worker");
	const post = store.post(swarm.id, lead, { to: "W1", body: "go" });
	assert.equal(store.claimDelivery("W1", post.id), true);
	assert.equal(store.claimDelivery("W1", post.id), false);
	assert.deepEqual(store.inbox(swarm.id, "W1"), []);
	store.releaseDelivery("W1", post.id);
	assert.equal(store.unread(swarm.id, "W1"), 1);
});

test("decisions are kept for later joiners and shown with a claim", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	store.post(swarm.id, lead, { kind: "decision", body: "errors are Result<T, ParseError>, never panics" });
	const [task] = store.addTasks(swarm.id, lead, [{ title: "t", spec: "do it" }]).tasks;
	const w1 = join("W1", "worker");
	assert.deepEqual(
		store.decisions(swarm.id).map(p => p.body),
		["errors are Result<T, ParseError>, never panics"],
	);
	const claimed = store.claim(swarm.id, w1).task;
	assert.ok(claimed);
	const text = formatClaim(store, claimed);
	assert.match(text, /never panics/);
	assert.match(text, new RegExp(`swarm_task_update\\(task: ${task.id}`));
});

test("unpinned tasks are for workers; role-pinned tasks go to that role", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const verifier = join("V", "verifier");
	const w1 = join("W1", "worker");
	const added = store.addTasks(swarm.id, lead, [
		{ key: "impl", title: "impl" },
		{ title: "Verify impl", deps: ["impl"], role: "verifier" },
	]);
	const [impl, verify] = added.tasks;
	assert.deepEqual(
		added.notices.map(p => [p.recipient, p.task]),
		[["W1", impl.id]],
	);
	assert.equal(store.claim(swarm.id, verifier).task, undefined, "a verifier asking for the next task gets no implementation work");
	assert.match(store.claim(swarm.id, lead, impl.id).reason ?? "", /for role worker/);
	store.claim(swarm.id, w1);
	// The verifier already asked, saw nothing, and is still mid-turn waiting for mail: it must hear of the task.
	store.touch(swarm.id, "V", { state: "working", waiting: true });
	const done = store.updateTask(swarm.id, w1, impl.id, "done", "ok");
	assert.deepEqual(
		done.notices.map(p => [p.recipient, p.task]),
		[["V", verify.id]],
	);
	assert.equal(store.claim(swarm.id, verifier).task?.id, verify.id);
});

const plainTheme = new Proxy(
	{},
	{ get: (_t, key) => (key === "symbols" ? {} : (a: string, b?: string) => (b === undefined ? a : b)) },
);

function board(store: Store, swarmId: string, rows: number, columns: number, act: (a: BoardAction) => void = () => {}) {
	return new BoardView(store, swarmId, plainTheme as never, () => ({ rows, columns }), act);
}

test("board renders exactly the screen height at any size", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const w1 = join("W1", "worker");
	store.addTasks(swarm.id, lead, Array.from({ length: 30 }, (_, i) => ({ title: `task ${i}` })));
	for (let i = 0; i < 80; i++) store.post(swarm.id, i % 2 ? w1 : lead, { body: `post ${i}\nsecond line` });
	for (const [rows, cols] of [
		[10, 40],
		[12, 60],
		[24, 80],
		[40, 160],
		[80, 200],
	]) {
		const view = board(store, swarm.id, rows, cols);
		const lines = view.render(cols);
		assert.equal(lines.length, rows, `${rows}x${cols}`);
		assert.ok(lines.every(l => l.length <= cols), `${rows}x${cols}: no row exceeds the width`);
		assert.ok(lines.some(l => l.includes("post 79")), "follow shows newest post");
		assert.match(lines.at(-1) ?? "", /esc/, `${rows}x${cols}: the footer always shows how to leave`);
		view.handleInput("\t");
		view.handleInput("\x1b[B");
		assert.equal(view.render(cols).length, rows);
	}
});

test("board puts warnings before a long goal and live work before finished work", () => {
	const { store } = setup();
	const swarm = store.createSwarm(`Port the legacy billing parser ${"very ".repeat(30)}carefully`, "/repo");
	const lead = store.join(swarm.id, { handle: "Main", role: "coordinator", sessionId: "m" });
	const w1 = store.join(swarm.id, { handle: "W1", role: "worker", sessionId: "w" });
	const tasks = store.addTasks(swarm.id, lead, Array.from({ length: 12 }, (_, i) => ({ title: `task ${i}` }))).tasks;
	for (const t of tasks.slice(0, 8)) {
		store.claim(swarm.id, w1, t.id);
		store.updateTask(swarm.id, w1, t.id, "done", "ok");
	}
	store.claim(swarm.id, w1, tasks[10].id);
	store.touch(swarm.id, "W1", { state: "idle" });
	const lines = board(store, swarm.id, 24, 80).render(80);
	assert.match(lines[0], /stalled/);
	const firstTask = lines.findIndex(l => /#\d+/.test(l) && l.includes("task "));
	assert.match(lines[firstTask], /task 10/, "the claimed task is listed first");
});

test("board: o opens the selected item in full, long details say more is hidden", () => {
	const { store, swarm, join } = setup();
	const lead = join("Main", "coordinator");
	const spec = Array.from({ length: 60 }, (_, i) => `spec line ${i}`).join("\n");
	store.addTasks(swarm.id, lead, [{ title: "big", spec }]);
	const actions: BoardAction[] = [];
	const view = board(store, swarm.id, 40, 120, a => actions.push(a));
	view.render(120);
	view.handleInput("\x1b[Z");
	view.handleInput("\x1b[Z");
	const lines = view.render(120);
	assert.ok(lines.some(l => /more lines/.test(l)));
	view.handleInput("o");
	assert.equal(actions.length, 1);
	assert.equal(actions[0].type, "open");
	assert.ok(actions[0].type === "open" && actions[0].body.includes("spec line 59"));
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
