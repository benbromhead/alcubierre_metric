// Run: node --test plugins/swarm/test/swarm.test.ts  (node >= 22.18: built-in sqlite + type stripping)
import assert from "node:assert/strict";
import { DatabaseSync } from "node:sqlite";
import { test } from "node:test";
import { LEASE_MS, MAX_ATTEMPTS, STALE_MS, Store } from "../extension/store.ts";
import { type BoardAction, BoardView, FeedView, formatClaim, formatStatus, keyOf } from "../extension/view.ts";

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

test("linked swarms exchange mail between identically named coordinators without changing membership", () => {
	const { store, swarm, join, clock } = setup();
	const main = join("Main", "coordinator");
	const other = store.createSwarm("review", "/other");
	const peer = store.join(other.id, { handle: "Main", role: "coordinator", sessionId: "peer" });
	const third = store.createSwarm("unrelated", "/third");
	store.join(third.id, { handle: "Main", role: "coordinator", sessionId: "third" });
	const question = { to: `swarm:${other.id}`, origin: "sess-Main", kind: "question", body: "Ready?" };
	assert.throws(() => store.post(swarm.id, main, question), /link/);
	store.setLink(swarm.id, other.id, true);
	assert.deepEqual(store.linked(other.id), [store.swarm(swarm.id)]);
	assert.deepEqual(store.linked(swarm.id), [store.swarm(other.id)]);
	const post = store.post(swarm.id, main, question);
	assert.equal(post.sender, `swarm:${swarm.id}/Main`);
	assert.equal(post.sender_model, "p/Main");
	assert.equal(post.recipient, "Main");
	assert.deepEqual(store.recipients(post), [peer]);
	assert.deepEqual(store.inbox(other.id, "Main"), [post]);
	assert.equal(store.member(swarm.id, "Main")?.last_post, clock.t);
	assert.equal(store.member(other.id, "Main")?.last_post, null);
	assert.equal(store.memberBySession("sess-Main")?.swarm, swarm.id);
	assert.deepEqual(store.history(swarm.id), []);
	assert.equal(store.claimDelivery("Main", post.id), true);
	assert.equal(store.unread(other.id, "Main"), 0);
	const reply = store.post(other.id, peer, { to: post.sender, origin: "peer", body: "Yes" });
	assert.deepEqual(store.inbox(swarm.id, "Main"), [reply]);
	assert.deepEqual(store.history(other.id), [post]);
	assert.deepEqual(store.history(third.id), []);
	store.setLink(other.id, swarm.id, false);
	assert.throws(() => store.post(swarm.id, main, question), /link/);
});

test("remote handles never fall back to roles and cross-posts cannot set local policy or tag tasks", () => {
	const { store, swarm, join } = setup();
	const worker = join("W1", "worker");
	const other = store.createSwarm("review", "/other");
	store.join(other.id, { handle: "W1", role: "worker", sessionId: "peer" });
	store.join(other.id, { handle: "Monitor", role: "worker", sessionId: "another" });
	store.join(other.id, { handle: "Lead", role: "lead", sessionId: "lead" });
	store.setLink(swarm.id, other.id, true);
	const send = (suffix: string, extra = {}) =>
		store.post(swarm.id, worker, { to: `swarm:${other.id}${suffix}`, origin: "sess-W1", body: "hi", ...extra });
	for (const suffix of ["", "/", "/worker", "/@monitor", "/missing"]) assert.throws(() => send(suffix), /recipient|address/);
	assert.throws(() => send("/all", { task: 1 }), /task/);
	for (const kind of ["decision", "directive"]) assert.throws(() => send("/all", { kind }), /kind/);
	assert.throws(() => send("/all", { origin: "peer" }), /session/);
	assert.throws(() => join(`swarm:${other.id}/Main`, "worker"), /reserved/);
	assert.deepEqual(store.history(other.id), []);
	const role = send("/@worker");
	const direct = send("/Monitor");
	const all = send("/all");
	assert.deepEqual(store.inbox(other.id, "W1"), [role, all]);
	assert.deepEqual(store.inbox(other.id, "Monitor"), [role, direct, all]);
	assert.deepEqual(store.inbox(other.id, "Lead"), []);
	store.touch(other.id, "Monitor", { state: "left" });
	assert.throws(() => send("/Monitor"), /recipient/);
	store.rebind(swarm.id, worker.handle, { sessionId: "new", agentId: "W1", pid: 2 });
	assert.throws(() => send("/all"), /session/);
	store.close(other.id, OPERATOR);
	assert.deepEqual(store.linked(swarm.id), []);
	assert.throws(() => send("/all", { origin: "new" }), /closed/);
	assert.throws(() => store.setLink(swarm.id, other.id, true), /closed/);
	assert.throws(() => store.setLink(swarm.id, "missing", true), /unknown swarm/);
	assert.throws(() => store.setLink(swarm.id, swarm.id, true), /itself/);
});

test("board replies use the remote sender address and cannot stop a local namesake", () => {
	const { store, swarm, join } = setup();
	const main = join("Main", "coordinator");
	const other = store.createSwarm("review", "/other");
	store.join(other.id, { handle: "Main", role: "coordinator", sessionId: "peer" });
	store.setLink(swarm.id, other.id, true);
	const post = store.post(swarm.id, main, { to: `swarm:${other.id}`, origin: "sess-Main", body: "Ready?" });
	const actions: BoardAction[] = [];
	const view = board(store, other.id, 24, 100, a => actions.push(a));
	assert.match(view.render(100).join("\n"), new RegExp(`swarm:${swarm.id}/Main`));
	view.handleInput("x");
	view.handleInput("m");
	assert.deepEqual(actions, [{ type: "compose", to: post.sender }]);
	const reply = store.post(other.id, OPERATOR, { to: post.sender, kind: "directive", body: "Wait", origin: "peer" });
	assert.equal(reply.sender, `swarm:${other.id}/user`);
	assert.deepEqual(store.inbox(swarm.id, "Main"), [reply]);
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

test("feed includes both ends of a conversation once, pages by post id and never reads mail", () => {
	const { store, swarm, join } = setup();
	const a = swarm.id;
	const main = join("Main", "coordinator");
	const b = store.createSwarm("Beta", "/repo").id;
	const c = store.createSwarm("Gamma", "/repo").id;
	const peer = store.join(b, { handle: "Main", role: "coordinator", sessionId: "peer" });
	store.setLink(a, b, true);
	const local = store.post(a, main, { body: "start" });
	const sent = store.post(a, main, { to: `swarm:${b}`, origin: "sess-Main", body: "ready?" });
	const noise = store.post(c, OPERATOR, { body: "unrelated" });
	const reply = store.post(b, peer, { to: sent.sender, origin: "peer", body: "yes" });
	const other = store.post(b, peer, { body: "internal" });
	store.setLink(a, b, false);
	assert.deepEqual(store.feed([], 10).map(p => p.id), [local.id, sent.id, noise.id, reply.id, other.id]);
	assert.deepEqual(store.feed([a, b], 10).map(p => p.id), [local.id, sent.id, reply.id, other.id]);
	assert.deepEqual(store.feed([a], 2).map(p => p.id), [sent.id, reply.id]);
	assert.deepEqual(store.feed([a], 2, { cursor: sent.id }).map(p => p.id), [local.id]);
	assert.deepEqual(store.feed([a], 2, { cursor: local.id, newer: true }).map(p => p.id), [sent.id, reply.id]);
	assert.equal(store.feedCount([a], local.id), 2);
	assert.equal(store.unread(a, "Main"), 1);
	assert.equal(store.unread(b, "Main"), 1);
});

test("workers can highlight local posts and their own outbound messages, once, without delivering mail", () => {
	const { store, swarm, join } = setup();
	const a = swarm.id;
	const w = join("Worker", "worker");
	const sibling = join("Other", "worker");
	const b = store.createSwarm("Beta", "/repo").id;
	store.join(b, { handle: "Main", role: "coordinator", sessionId: "peer" });
	store.setLink(a, b, true);
	const origin = "sess-Worker";
	const first = store.post(a, w, { body: "breakthrough", origin, interesting: true });
	const sent = store.post(a, w, { body: "result", origin, to: `swarm:${b}` });
	const second = store.post(a, w, { body: "worth sharing", origin, to: `swarm:${b}`, interesting: true });
	const hidden = store.post(b, OPERATOR, { body: "private" });
	const before = store.feedHead();
	assert.throws(() => store.flag(a, sibling.handle, "sess-Other", sent.id), /not available/);
	assert.throws(() => store.flag(a, w.handle, origin, hidden.id), /not available/);
	assert.throws(() => store.flag(a, w.handle, origin, 99999), /not available/);
	assert.throws(() => store.flag(a, w.handle, "stale", sent.id), /session/);
	assert.throws(() => store.post(a, w, { body: "bad", interesting: true, origin: "stale" }), /session/);
	assert.equal(store.flag(a, w.handle, origin, sent.id), true);
	assert.equal(store.flag(b, "Main", "peer", sent.id), false);
	assert.equal(store.feedHead().posts, before.posts);
	assert.equal(store.feedCount([a, b], before.flags, true), 1);
	const flags = store.feed([a, b], 10, { interesting: true });
	assert.deepEqual(flags.map(p => p.id), [first.id, second.id, sent.id]);
	assert.deepEqual(store.feed([b], 10, { interesting: true }).map(p => p.id), [second.id, sent.id]);
	assert.deepEqual(store.feed([a], 10, { interesting: true, head: before }).map(p => p.id), [first.id, second.id]);
	assert.equal(store.feed([a], 10, { head: before })[1].flag, null);
	assert.equal(store.unread(b, "Main"), 3);
	store.rebind(a, w.handle, { sessionId: "new", agentId: "Worker", pid: 2 });
	assert.throws(() => store.flag(a, w.handle, "new", sent.id), /not available/);
	store.touch(a, w.handle, { state: "left" });
	assert.throws(() => store.flag(a, w.handle, "new", first.id), /session/);
});

test("feed separates messages, expands previews and surfaces old posts marked while watching", () => {
	const { store, swarm, join } = setup();
	const worker = join("Worker", "worker");
	const first = store.post(swarm.id, worker, { body: "Old result\nUnexpected link\nThird line" });
	const second = store.post(swarm.id, worker, { body: "Latest\nMore detail" });
	const view = new FeedView(store, [swarm.id], plainTheme as never, () => ({ rows: 16, columns: 100 }), () => {});
	const screen = () => view.render(100).join("\n");
	assert.match(screen(), /Old result Unexpected link Third line\n\n.*Worker/);
	view.handleInput("e");
	assert.match(screen(), /Old result\n +Unexpected link\n +Third line\n\n/);
	assert.match(screen(), /Latest\n.*More detail/);
	view.handleInput("e");
	store.flag(swarm.id, worker.handle, "sess-Worker", first.id);
	assert.match(screen(), /★.*Worker.*\n.*Old result\n +Unexpected link/);
	view.handleInput("i");
	assert.match(screen(), /Interesting/);
	assert.doesNotMatch(screen(), /Latest/);
	view.handleInput(" ");
	store.flag(swarm.id, worker.handle, "sess-Worker", second.id);
	assert.match(screen(), /1 new/);
	view.handleInput("j");
	assert.doesNotMatch(screen(), /Latest/);
	view.handleInput("f");
	assert.match(screen(), /Latest/);
	view.handleInput("\r");
	assert.match(screen(), /Flagged by .*Worker/);
	view.handleInput("\x1b");
	view.handleInput("i");
	assert.match(screen(), /LIVE/);
});

test("paused history keeps its flags and post boundary across pages, including Home", () => {
	const { store, swarm, join } = setup();
	const worker = join("Worker", "worker");
	const posts = Array.from({ length: 8 }, (_, i) => store.post(swarm.id, worker, { body: `event ${i}\nsecond line` }));
	const view = new FeedView(store, [], plainTheme as never, () => ({ rows: 9, columns: 70 }), () => {});
	const screen = () => view.render(70).join("\n");
	view.handleInput("e");
	assert.match(screen(), /event 7/);
	view.handleInput(" ");
	store.flag(swarm.id, worker.handle, "sess-Worker", posts[0].id);
	store.post(swarm.id, worker, { body: "future" });
	view.handleInput("g");
	assert.match(screen(), /event 0/);
	assert.doesNotMatch(screen(), /★.*Worker/);
	for (let i = 0; i < 10; i++) view.handleInput("j");
	assert.match(screen(), /event 7/);
	assert.doesNotMatch(screen(), /future/);
	view.handleInput("f");
	assert.match(screen(), /future/);
	view.handleInput("i");
	assert.match(screen(), /★.*\n.*event 0/);
});

test("feed follows new posts, holds the paused selection through bursts and scrolls safe full text", () => {
	const { store, swarm, join } = setup();
	const main = join("Main", "coordinator");
	const b = store.createSwarm("Beta", "/repo").id;
	const c = store.createSwarm("Gamma", "/repo").id;
	store.join(b, { handle: "Peer", role: "coordinator", sessionId: "peer" });
	store.setLink(swarm.id, b, true);
	let rows = 14;
	const actions: BoardAction[] = [];
	const view = new FeedView(store, [swarm.id], plainTheme as never, () => ({ rows, columns: 90 }), a => actions.push(a));
	const screen = () => view.render(90).join("\n");
	assert.match(screen(), /Waiting/);
	store.post(swarm.id, main, { body: "first\x1b[2J\n" + "long text\n".repeat(30) + "last line" });
	assert.doesNotMatch(screen(), /\x1b/);
	store.post(swarm.id, main, { body: "second" });
	assert.match(screen(), /second/);
	view.handleInput("k");
	view.handleInput("\r");
	for (let i = 0; i < 40; i++) store.post(swarm.id, main, { to: `swarm:${b}`, origin: "sess-Main", body: `message ${i}` });
	store.post(c, OPERATOR, { body: "not watched" });
	assert.match(screen(), /40 new/);
	assert.match(screen(), /first/);
	assert.doesNotMatch(screen(), /\x1b|not watched|message 39/);
	view.handleInput("G");
	assert.match(screen(), /last line/);
	view.handleInput("\x1b");
	view.handleInput("G");
	assert.match(screen(), /LIVE/);
	assert.match(screen(), /message 39/);
	assert.match(screen(), new RegExp(`${swarm.id}/Main → ${b}/Peer`));
	view.handleInput(" ");
	assert.match(screen(), /PAUSED · 0 new/);
	for (let i = 0; i < 41; i++) view.handleInput("k");
	view.handleInput("\r");
	assert.match(screen(), /first/);
	view.handleInput("\x1b");
	for (let i = 0; i < 41; i++) view.handleInput("j");
	assert.match(screen(), /message 39/);
	for (const width of [36, 80, 156]) {
		rows = width === 36 ? 8 : 25;
		const lines = view.render(width);
		assert.equal(lines.length, rows);
		assert.ok(lines.every(line => line.length <= width));
	}
	view.handleInput("q");
	assert.deepEqual(actions, [{ type: "close" }]);
});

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
