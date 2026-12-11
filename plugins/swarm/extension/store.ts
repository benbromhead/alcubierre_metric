/**
 * Swarm board storage: swarms, members, posts (+ per-member deliveries), and a task ledger with leases.
 *
 * One SQLite file is shared by every session, worker thread, and omp process (WAL + busy timeout), so a
 * swarm can span processes. The store runs on bun:sqlite inside omp and on node:sqlite in tests, so it
 * sticks to their common surface: `exec`, and `prepare().run/get/all` with positional parameters that are
 * never `undefined` or booleans.
 */

type Param = string | number | null;

export interface Stmt {
	run(...params: Param[]): { changes: number | bigint; lastInsertRowid: number | bigint };
	get(...params: Param[]): unknown;
	all(...params: Param[]): unknown[];
}

export interface Db {
	exec(sql: string): unknown;
	prepare(sql: string): Stmt;
}

/** A claim lapses this long after its holder's last activity; anyone may then reclaim the task. */
export const LEASE_MS = 15 * 60_000;
/** A member reported as working but silent this long shows as stale. */
export const STALE_MS = 10 * 60_000;

export const POST_KINDS = ["note", "directive", "report", "question", "alert"] as const;
export const TASK_STATUSES = ["open", "claimed", "done", "failed", "blocked", "cancelled"] as const;
export const UPDATE_STATUSES = ["done", "failed", "blocked", "open", "cancelled"] as const;
export type PostKind = (typeof POST_KINDS)[number];
export type TaskStatus = (typeof TASK_STATUSES)[number];

/** Roles that may change any task, not only ones they hold. */
const MANAGERS: Record<string, true> = { coordinator: true, lead: true, operator: true };
const SYSTEM: Sender = { handle: "swarm", role: "system" };

export interface Swarm {
	id: string;
	goal: string;
	cwd: string;
	coordinator: string | null;
	created_at: number;
}

export interface Member {
	swarm: string;
	handle: string;
	role: string;
	model: string | null;
	agent_id: string | null;
	session_id: string | null;
	pid: number | null;
	/** `offline`: no live session (parked or exited); `left`: detached on purpose, never auto-restored. */
	state: "working" | "idle" | "offline" | "left";
	activity: string | null;
	ctx_pct: number | null;
	/** 1 while the member blocks in `swarm_read` waiting for mail. */
	waiting: number;
	/** Highest post id when the member first joined: its inbox starts after it. */
	since: number;
	joined_at: number;
	last_seen: number;
	last_post: number | null;
}

export interface Post {
	id: number;
	swarm: string;
	ts: number;
	sender: string;
	sender_role: string | null;
	sender_model: string | null;
	/** A member handle, `@<role>`, `*` (every member except leads), or `user`. */
	recipient: string;
	kind: PostKind;
	task: number | null;
	body: string;
	/** Session id of the poster, so a session never gets its own mirrored posts back. */
	origin: string | null;
}

export interface Task {
	id: number;
	swarm: string;
	title: string;
	spec: string | null;
	role: string | null;
	assignee: string | null;
	/** JSON array of task ids that must be done first. */
	deps: string;
	priority: number;
	status: TaskStatus;
	claimed_by: string | null;
	lease_until: number | null;
	attempts: number;
	result: string | null;
	created_by: string | null;
	created_at: number;
	updated_at: number;
}

export interface Sender {
	handle: string;
	role: string;
	model?: string | null;
}

export interface JoinInput extends Sender {
	agentId?: string;
	sessionId?: string;
	pid?: number;
}

export interface PostInput {
	to?: string;
	kind?: string;
	task?: number | null;
	body: string;
	origin?: string;
}

export interface TaskInput {
	/** Batch-local name later items can list in `deps`. */
	key?: string;
	title: string;
	spec?: string;
	role?: string;
	assignee?: string;
	/** Task ids, or keys of earlier items in the same batch. */
	deps?: (number | string)[];
	priority?: number;
}

export type Health = "working" | "waiting" | "idle" | "stale" | "offline";

export interface MemberStatus extends Member {
	health: Health;
	task?: Task;
}

export interface SwarmStatus {
	swarm: Swarm;
	members: MemberStatus[];
	tasks: Task[];
	counts: Record<TaskStatus, number>;
	/** Claimed tasks whose lease ran out: claimable by anyone. */
	expired: Task[];
	/** Work remains but no member is working. */
	stalled: boolean;
	posts: number;
}

const SCHEMA = [
	`CREATE TABLE IF NOT EXISTS swarms (
		id TEXT PRIMARY KEY, goal TEXT NOT NULL, cwd TEXT NOT NULL, coordinator TEXT, created_at INTEGER NOT NULL)`,
	`CREATE TABLE IF NOT EXISTS members (
		swarm TEXT NOT NULL, handle TEXT NOT NULL, role TEXT NOT NULL, model TEXT, agent_id TEXT, session_id TEXT,
		pid INTEGER, state TEXT NOT NULL DEFAULT 'idle', activity TEXT, ctx_pct INTEGER, waiting INTEGER NOT NULL DEFAULT 0,
		since INTEGER NOT NULL DEFAULT 0, joined_at INTEGER NOT NULL, last_seen INTEGER NOT NULL, last_post INTEGER,
		PRIMARY KEY (swarm, handle))`,
	"CREATE INDEX IF NOT EXISTS members_session ON members (session_id)",
	"CREATE INDEX IF NOT EXISTS members_agent ON members (agent_id, pid)",
	`CREATE TABLE IF NOT EXISTS posts (
		id INTEGER PRIMARY KEY AUTOINCREMENT, swarm TEXT NOT NULL, ts INTEGER NOT NULL, sender TEXT NOT NULL,
		sender_role TEXT, sender_model TEXT, recipient TEXT NOT NULL, kind TEXT NOT NULL, task INTEGER,
		body TEXT NOT NULL, origin TEXT)`,
	"CREATE INDEX IF NOT EXISTS posts_swarm ON posts (swarm, id)",
	`CREATE TABLE IF NOT EXISTS deliveries (
		post INTEGER NOT NULL, handle TEXT NOT NULL, PRIMARY KEY (post, handle))`,
	`CREATE TABLE IF NOT EXISTS tasks (
		id INTEGER PRIMARY KEY AUTOINCREMENT, swarm TEXT NOT NULL, title TEXT NOT NULL, spec TEXT, role TEXT,
		assignee TEXT, deps TEXT NOT NULL DEFAULT '[]', priority INTEGER NOT NULL DEFAULT 0,
		status TEXT NOT NULL DEFAULT 'open', claimed_by TEXT, lease_until INTEGER, attempts INTEGER NOT NULL DEFAULT 0,
		result TEXT, created_by TEXT, created_at INTEGER NOT NULL, updated_at INTEGER NOT NULL)`,
	"CREATE INDEX IF NOT EXISTS tasks_swarm ON tasks (swarm, status)",
];

/** Posts a member should receive and has not had delivered (`?1` swarm, `?2` handle). */
const INBOX_WHERE = `FROM posts p JOIN members m ON m.swarm = p.swarm AND m.handle = ?2
	WHERE p.swarm = ?1 AND p.id > m.since AND p.sender != m.handle
	AND (p.recipient = m.handle OR p.recipient = '@' || m.role OR (p.recipient = '*' AND m.role != 'lead'))
	AND NOT EXISTS (SELECT 1 FROM deliveries d WHERE d.post = p.id AND d.handle = m.handle)
	AND (p.origin IS NULL OR m.session_id IS NULL OR p.origin != m.session_id)`;

export function clockTime(ms: number): string {
	return new Date(ms).toTimeString().slice(0, 5);
}

export function depIds(task: Task): number[] {
	const ids: number[] = JSON.parse(task.deps); // written by addTasks: always a JSON array of task ids
	return ids;
}

export class Store {
	#db: Db;
	#now: () => number;
	#stmts = new Map<string, Stmt>();

	constructor(db: Db, now: () => number = Date.now) {
		this.#db = db;
		this.#now = now;
		db.exec("PRAGMA journal_mode = WAL");
		db.exec("PRAGMA busy_timeout = 5000");
		for (const sql of SCHEMA) db.exec(sql);
	}

	now(): number {
		return this.#now();
	}

	#q(sql: string): Stmt {
		let stmt = this.#stmts.get(sql);
		if (!stmt) {
			stmt = this.#db.prepare(sql);
			this.#stmts.set(sql, stmt);
		}
		return stmt;
	}

	/** Number from a one-row aggregate query that selects it `AS n`. */
	#scalar(sql: string, ...params: Param[]): number {
		const row = this.#q(sql).get(...params) as { n: number }; // our own aggregate SQL: always one row with `n`
		return row.n;
	}

	/** Write transaction taken up front, so a claim cannot race another process between read and write. */
	#tx<T>(fn: () => T): T {
		this.#db.exec("BEGIN IMMEDIATE");
		try {
			const result = fn();
			this.#db.exec("COMMIT");
			return result;
		} catch (error) {
			this.#db.exec("ROLLBACK");
			throw error;
		}
	}

	#need(id: string): Swarm {
		const swarm = this.swarm(id);
		if (!swarm) throw new Error(`unknown swarm "${id}"`);
		return swarm;
	}

	createSwarm(goal: string, cwd: string): Swarm {
		const id = `s-${crypto.randomUUID().slice(0, 6)}`;
		this.#q("INSERT INTO swarms (id, goal, cwd, created_at) VALUES (?, ?, ?, ?)").run(id, goal, cwd, this.#now());
		return this.#need(id);
	}

	swarm(id: string): Swarm | undefined {
		return (this.#q("SELECT * FROM swarms WHERE id = ?").get(id) as Swarm | null) ?? undefined;
	}

	/** Newest first; `cwd` limits to one project. */
	swarms(cwd?: string): Swarm[] {
		return this.#q("SELECT * FROM swarms WHERE ?1 IS NULL OR cwd = ?1 ORDER BY created_at DESC LIMIT 20").all(
			cwd ?? null,
		) as Swarm[];
	}

	/**
	 * Join (or rejoin, same session) a swarm. A handle held by another session gets a `-2`, `-3`… suffix.
	 * Joining as coordinator hands coordination over: the previous coordinator becomes `lead`.
	 */
	join(swarmId: string, input: JoinInput): Member {
		const swarm = this.#need(swarmId);
		let handle = input.handle;
		for (let n = 2; ; n++) {
			const taken = this.member(swarmId, handle);
			if (!taken || taken.session_id === (input.sessionId ?? null)) break;
			handle = `${input.handle}-${n}`;
		}
		const now = this.#now();
		const since = this.#scalar("SELECT coalesce(max(id), 0) AS n FROM posts WHERE swarm = ?", swarmId);
		this.#q(
			`INSERT INTO members (swarm, handle, role, model, agent_id, session_id, pid, since, joined_at, last_seen)
			VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
			ON CONFLICT (swarm, handle) DO UPDATE SET role = excluded.role, model = coalesce(excluded.model, model),
				agent_id = excluded.agent_id, pid = excluded.pid, state = 'idle', last_seen = excluded.last_seen`,
		).run(
			swarmId,
			handle,
			input.role,
			input.model ?? null,
			input.agentId ?? null,
			input.sessionId ?? null,
			input.pid ?? null,
			since,
			now,
			now,
		);
		if (input.role === "coordinator" && swarm.coordinator !== handle) {
			if (swarm.coordinator) {
				this.#q("UPDATE members SET role = 'lead' WHERE swarm = ? AND handle = ? AND role = 'coordinator'").run(
					swarmId,
					swarm.coordinator,
				);
			}
			this.#q("UPDATE swarms SET coordinator = ? WHERE id = ?").run(handle, swarmId);
		}
		return this.member(swarmId, handle)!;
	}

	member(swarmId: string, handle: string): Member | undefined {
		return (this.#q("SELECT * FROM members WHERE swarm = ? AND handle = ?").get(swarmId, handle) as Member | null) ?? undefined;
	}

	members(swarmId: string): Member[] {
		return this.#q("SELECT * FROM members WHERE swarm = ? ORDER BY joined_at, rowid").all(swarmId) as Member[];
	}

	memberBySession(sessionId: string): Member | undefined {
		const row = this.#q(
			"SELECT * FROM members WHERE session_id = ? AND state != 'left' ORDER BY joined_at DESC, rowid DESC LIMIT 1",
		).get(
			sessionId,
		);
		return (row as Member | null) ?? undefined;
	}

	/** The live membership of an in-process agent (by registry id), e.g. a spawner whose children auto-join. */
	memberByAgent(agentId: string, pid: number): Member | undefined {
		const row = this.#q(
			"SELECT * FROM members WHERE agent_id = ? AND pid = ? AND state NOT IN ('offline', 'left') ORDER BY joined_at DESC, rowid DESC LIMIT 1",
		).get(agentId, pid);
		return (row as Member | null) ?? undefined;
	}

	/** Record liveness and activity; any activity also renews the member's task leases. */
	touch(
		swarmId: string,
		handle: string,
		patch: { state?: Member["state"]; activity?: string; ctxPct?: number; waiting?: boolean; model?: string } = {},
	): void {
		const now = this.#now();
		this.#q(
			`UPDATE members SET last_seen = ?, state = coalesce(?, state), activity = coalesce(?, activity),
			ctx_pct = coalesce(?, ctx_pct), waiting = coalesce(?, waiting), model = coalesce(?, model)
			WHERE swarm = ? AND handle = ?`,
		).run(
			now,
			patch.state ?? null,
			patch.activity ?? null,
			patch.ctxPct === undefined ? null : Math.round(patch.ctxPct),
			patch.waiting === undefined ? null : Number(patch.waiting),
			patch.model ?? null,
			swarmId,
			handle,
		);
		if (patch.state === undefined || patch.state === "working" || patch.state === "idle") {
			this.#q("UPDATE tasks SET lease_until = ? WHERE swarm = ? AND claimed_by = ? AND status = 'claimed'").run(
				now + LEASE_MS,
				swarmId,
				handle,
			);
		}
	}

	#recipient(swarm: Swarm, from: Sender, to: string | undefined): string {
		const raw = to?.trim().replace(/^@/, "") ?? "";
		if (!raw) return from.role === "coordinator" ? "*" : (swarm.coordinator ?? "*");
		const lower = raw.toLowerCase();
		if (lower === "*" || lower === "all") return "*";
		if (lower === "coordinator" && swarm.coordinator) return swarm.coordinator;
		if (lower === "user" || lower === "operator") return "user";
		const members = this.members(swarm.id);
		const byHandle = members.find(m => m.handle.toLowerCase() === lower);
		if (byHandle) return byHandle.handle;
		const roles = new Set(members.map(m => m.role));
		const role = [lower, lower.replace(/s$/, "")].find(r => roles.has(r));
		if (role) return `@${role}`;
		throw new Error(
			`unknown recipient "${to}"; members: ${members.map(m => m.handle).join(", ") || "none"}; ` +
				`roles: ${[...roles].map(r => `@${r}`).join(", ") || "none"}; or "all", "coordinator", "user"`,
		);
	}

	#insertPost(
		swarmId: string,
		from: Sender,
		recipient: string,
		kind: PostKind,
		task: number | null,
		body: string,
		origin: string | null,
	): Post {
		const now = this.#now();
		const { lastInsertRowid } = this.#q(
			`INSERT INTO posts (swarm, ts, sender, sender_role, sender_model, recipient, kind, task, body, origin)
			VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
		).run(swarmId, now, from.handle, from.role, from.model ?? null, recipient, kind, task, body, origin);
		this.#q("UPDATE members SET last_post = ? WHERE swarm = ? AND handle = ?").run(now, swarmId, from.handle);
		return this.#q("SELECT * FROM posts WHERE id = ?").get(Number(lastInsertRowid)) as Post;
	}

	/** Post to the board. No `to`: the coordinator (or everyone, when the coordinator posts). */
	post(swarmId: string, from: Sender, input: PostInput): Post {
		const swarm = this.#need(swarmId);
		const kind = (input.kind ?? "note") as PostKind;
		if (!POST_KINDS.includes(kind)) throw new Error(`kind must be one of: ${POST_KINDS.join(", ")}`);
		if (!input.body.trim()) throw new Error("body is empty");
		const recipient = this.#recipient(swarm, from, input.to);
		return this.#insertPost(swarmId, from, recipient, kind, input.task ?? null, input.body, input.origin ?? null);
	}

	/** Members a post is addressed to (never its sender). */
	recipients(post: Post): Member[] {
		return this.members(post.swarm).filter(
			m =>
				m.handle !== post.sender &&
				(post.recipient === m.handle ||
					post.recipient === `@${m.role}` ||
					(post.recipient === "*" && m.role !== "lead")),
		);
	}

	inbox(swarmId: string, handle: string, limit = 50): Post[] {
		return this.#q(`SELECT p.* ${INBOX_WHERE} ORDER BY p.id LIMIT ?3`).all(swarmId, handle, limit) as Post[];
	}

	unread(swarmId: string, handle: string): number {
		return this.#scalar(`SELECT count(*) AS n ${INBOX_WHERE}`, swarmId, handle);
	}

	markDelivered(handle: string, ids: number[]): void {
		const stmt = this.#q("INSERT OR IGNORE INTO deliveries (post, handle) VALUES (?, ?)");
		for (const id of ids) stmt.run(id, handle);
	}

	/** Recent posts, oldest first. */
	history(swarmId: string, options: { limit?: number; task?: number } = {}): Post[] {
		const limit = options.limit ?? 50;
		const rows =
			options.task === undefined
				? this.#q("SELECT * FROM posts WHERE swarm = ? ORDER BY id DESC LIMIT ?").all(swarmId, limit)
				: this.#q("SELECT * FROM posts WHERE swarm = ? AND task = ? ORDER BY id DESC LIMIT ?").all(
						swarmId,
						options.task,
						limit,
					);
		return (rows as Post[]).reverse();
	}

	postCount(swarmId: string): number {
		return this.#scalar("SELECT count(*) AS n FROM posts WHERE swarm = ?", swarmId);
	}

	task(swarmId: string, id: number): Task | undefined {
		return (this.#q("SELECT * FROM tasks WHERE swarm = ? AND id = ?").get(swarmId, id) as Task | null) ?? undefined;
	}

	tasks(swarmId: string): Task[] {
		return this.#q("SELECT * FROM tasks WHERE swarm = ? ORDER BY id").all(swarmId) as Task[];
	}

	addTasks(swarmId: string, from: Sender, items: TaskInput[]): Task[] {
		this.#need(swarmId);
		return this.#tx(() => {
			const keys = new Map<string, number>();
			const created: Task[] = [];
			const now = this.#now();
			for (const item of items) {
				if (!item.title?.trim()) throw new Error("every task needs a title");
				const deps = (item.deps ?? []).map(dep => {
					if (typeof dep === "number" || /^#?\d+$/.test(dep)) {
						const id = Number(String(dep).replace("#", ""));
						if (!this.task(swarmId, id)) throw new Error(`dependency #${id} is not a task in this swarm`);
						return id;
					}
					const id = keys.get(dep);
					if (id === undefined) throw new Error(`dependency "${dep}" must be a task id or the key of an earlier item`);
					return id;
				});
				const { lastInsertRowid } = this.#q(
					`INSERT INTO tasks (swarm, title, spec, role, assignee, deps, priority, created_by, created_at, updated_at)
					VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
				).run(
					swarmId,
					item.title.trim(),
					item.spec ?? null,
					item.role ?? null,
					item.assignee ?? null,
					JSON.stringify(deps),
					item.priority ?? 0,
					from.handle,
					now,
					now,
				);
				const id = Number(lastInsertRowid);
				if (item.key) keys.set(item.key, id);
				created.push(this.task(swarmId, id)!);
			}
			return created;
		});
	}

	pendingDeps(task: Task): number[] {
		return depIds(task).filter(id => this.task(task.swarm, id)?.status !== "done");
	}

	#blocked(task: Task, me: Sender, now: number): string | undefined {
		if (task.status === "claimed" && (task.lease_until ?? 0) >= now) {
			return task.claimed_by === me.handle
				? "is already yours"
				: `is claimed by ${task.claimed_by} until ${clockTime(task.lease_until!)}`;
		}
		if (task.status !== "open" && task.status !== "claimed") return `is ${task.status}`;
		if (task.assignee && task.assignee !== me.handle) return `is assigned to ${task.assignee}`;
		if (task.role && task.role !== me.role) return `is reserved for role ${task.role}`;
		const pending = this.pendingDeps(task);
		if (pending.length) return `is waiting on ${pending.map(id => `#${id}`).join(", ")}`;
		return undefined;
	}

	/**
	 * Claim task `id`, or the best claimable one (priority, then age). Taking over an expired lease posts an
	 * alert to the coordinator. Returns `reason` when nothing could be claimed.
	 */
	claim(swarmId: string, me: Sender, id?: number): { task?: Task; reclaimed?: Post; reason?: string } {
		const swarm = this.#need(swarmId);
		return this.#tx(() => {
			const now = this.#now();
			const candidates =
				id === undefined
					? (this.#q("SELECT * FROM tasks WHERE swarm = ? AND status IN ('open', 'claimed') ORDER BY priority DESC, id").all(
							swarmId,
						) as Task[])
					: [this.task(swarmId, id)].filter(t => t !== undefined);
			if (id !== undefined && candidates.length === 0) return { reason: `#${id} is not a task in this swarm` };
			let reason: string | undefined;
			for (const task of candidates) {
				reason = this.#blocked(task, me, now);
				if (reason === "is already yours" && id !== undefined) return { task };
				if (reason) continue;
				this.#q(
					"UPDATE tasks SET status = 'claimed', claimed_by = ?, lease_until = ?, attempts = attempts + 1, updated_at = ? WHERE id = ?",
				).run(me.handle, now + LEASE_MS, now, task.id);
				const reclaimed =
					task.status === "claimed"
						? this.#insertPost(
								swarmId,
								SYSTEM,
								swarm.coordinator ?? "*",
								"alert",
								task.id,
								`Lease on #${task.id} "${task.title}" held by ${task.claimed_by} expired; reclaimed by ${me.handle} (attempt ${task.attempts + 1}).`,
								null,
							)
						: undefined;
				return { task: this.task(swarmId, task.id), reclaimed };
			}
			if (id !== undefined) return { reason: `#${id} ${reason}` };
			const counts = this.#counts(this.tasks(swarmId));
			return {
				reason: `nothing claimable: ${counts.open} open (waiting on deps, role, or assignee), ${counts.claimed} claimed, ${counts.blocked} blocked, ${counts.done} done`,
			};
		});
	}

	/**
	 * Move a task to `status` (`open` releases it). Only its claimant or a coordinator/lead/operator may.
	 * Anyone but the coordinator also reports the change to the coordinator.
	 */
	updateTask(swarmId: string, actor: Sender, id: number, status: string, note?: string): { task: Task; report?: Post } {
		if (!(UPDATE_STATUSES as readonly string[]).includes(status)) {
			throw new Error(`status must be one of: ${UPDATE_STATUSES.join(", ")}`);
		}
		const swarm = this.#need(swarmId);
		return this.#tx(() => {
			const task = this.task(swarmId, id);
			if (!task) throw new Error(`#${id} is not a task in this swarm`);
			const role = this.member(swarmId, actor.handle)?.role ?? actor.role;
			if (task.claimed_by !== actor.handle && MANAGERS[role] !== true) {
				throw new Error(
					`#${id} is ${task.claimed_by ? `claimed by ${task.claimed_by}` : "not claimed by you"}; only its claimant or the coordinator can change it`,
				);
			}
			this.#q(
				`UPDATE tasks SET status = ?1, result = coalesce(?2, result), lease_until = NULL,
				claimed_by = CASE WHEN ?1 = 'open' THEN NULL ELSE claimed_by END, updated_at = ?3 WHERE id = ?4`,
			).run(status, note ?? null, this.#now(), id);
			const report =
				swarm.coordinator === actor.handle
					? undefined
					: this.#insertPost(
							swarmId,
							actor,
							swarm.coordinator ?? "*",
							"report",
							id,
							`[${status}] #${id} ${task.title}${note ? `\n${note}` : ""}`,
							null,
						);
			return { task: this.task(swarmId, id)!, report };
		});
	}

	#counts(tasks: Task[]): Record<TaskStatus, number> {
		const counts = Object.fromEntries(TASK_STATUSES.map(s => [s, 0])) as Record<TaskStatus, number>;
		for (const task of tasks) counts[task.status]++;
		return counts;
	}

	status(swarmId: string): SwarmStatus {
		const swarm = this.#need(swarmId);
		const now = this.#now();
		const tasks = this.tasks(swarmId);
		const counts = this.#counts(tasks);
		const members = this.members(swarmId).map(m => ({
			...m,
			health: health(m, now),
			task: tasks.find(t => t.status === "claimed" && t.claimed_by === m.handle),
		}));
		return {
			swarm,
			members,
			tasks,
			counts,
			expired: tasks.filter(t => t.status === "claimed" && (t.lease_until ?? 0) < now),
			stalled: counts.open + counts.claimed + counts.blocked > 0 && !members.some(m => m.health === "working"),
			posts: this.postCount(swarmId),
		};
	}
}

function health(m: Member, now: number): Health {
	if (m.state === "offline" || m.state === "left") return "offline";
	if (m.state === "working" && now - m.last_seen > STALE_MS) return "stale";
	if (m.waiting) return "waiting";
	return m.state === "working" ? "working" : "idle";
}
