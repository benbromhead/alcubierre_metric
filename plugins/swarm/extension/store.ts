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
/** A task whose lease lapsed under this many holders is blocked for the coordinator instead of handed on. */
export const MAX_ATTEMPTS = 3;

export const POST_KINDS = ["note", "directive", "report", "question", "alert", "decision"] as const;
export const TASK_STATUSES = ["open", "claimed", "done", "failed", "blocked", "cancelled"] as const;
export const UPDATE_STATUSES = ["done", "failed", "blocked", "open", "cancelled"] as const;
export type PostKind = (typeof POST_KINDS)[number];
export type TaskStatus = (typeof TASK_STATUSES)[number];

/** Roles that may change any task, not only ones they hold. */
const MANAGERS: Record<string, true> = { coordinator: true, lead: true, operator: true };
/** Roles that do no task work: never woken for claimable tasks. */
const SUPERVISORS: Record<string, true> = { coordinator: true, lead: true, monitor: true, operator: true };
/** Names posts are addressed to or sent from by the board itself; no member may take them. */
const RESERVED_HANDLES: Record<string, true> = {
	user: true,
	operator: true,
	swarm: true,
	system: true,
	all: true,
	everyone: true,
	coordinator: true,
};
const RESERVED_ROLES: Record<string, true> = { operator: true, system: true };
const SYSTEM: Sender = { handle: "swarm", role: "system" };

export interface Swarm {
	id: string;
	goal: string;
	cwd: string;
	coordinator: string | null;
	created_at: number;
	/** Set once the coordinator or operator closed the swarm: no more claims. */
	ended_at: number | null;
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
	/** Posts up to this id are not for this member: set on first join and on a role change. */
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

export interface FeedPost extends Post {
	/** Goal of the receiving swarm. */
	goal: string;
	flag: number | null;
	flagged_by: string | null;
	/** Post id in the timeline, flag id in the interesting feed. */
	cursor: number;
}

export interface FeedHead {
	posts: number;
	flags: number;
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
	interesting?: boolean;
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

export interface TaskUpdate {
	task: Task;
	/** The status report posted to the coordinator (absent when the coordinator made the change). */
	report?: Post;
	/** Wake-ups for workers this unblocked, and alerts about dependents it stranded. */
	notices: Post[];
	/** Open tasks that depended on this one and can no longer run. */
	stranded: Task[];
}

export interface SwarmStatus {
	swarm: Swarm;
	closed: boolean;
	members: MemberStatus[];
	tasks: Task[];
	counts: Record<TaskStatus, number>;
	/** Claimed tasks whose lease ran out: claimable by anyone. */
	expired: Task[];
	/** Open tasks that can never run: a dependency failed or was cancelled. */
	stranded: Task[];
	/** Work remains but nobody (other than the viewer and monitors) is working. */
	stalled: boolean;
	posts: number;
}

const SCHEMA = [
	`CREATE TABLE IF NOT EXISTS swarms (
		id TEXT PRIMARY KEY, goal TEXT NOT NULL, cwd TEXT NOT NULL, coordinator TEXT, created_at INTEGER NOT NULL,
		ended_at INTEGER)`,
	`CREATE TABLE IF NOT EXISTS members (
		swarm TEXT NOT NULL, handle TEXT NOT NULL, role TEXT NOT NULL, model TEXT, agent_id TEXT, session_id TEXT,
		pid INTEGER, state TEXT NOT NULL DEFAULT 'idle', activity TEXT, ctx_pct INTEGER, waiting INTEGER NOT NULL DEFAULT 0,
		since INTEGER NOT NULL DEFAULT 0, joined_at INTEGER NOT NULL, last_seen INTEGER NOT NULL, last_post INTEGER,
		PRIMARY KEY (swarm, handle))`,
	// One operator-approved pair, stored in ascending id order.
	"CREATE TABLE IF NOT EXISTS swarm_links (a TEXT NOT NULL, b TEXT NOT NULL, PRIMARY KEY (a, b))",
	"CREATE INDEX IF NOT EXISTS members_session ON members (session_id)",
	"CREATE INDEX IF NOT EXISTS members_agent ON members (agent_id, pid)",
	`CREATE TABLE IF NOT EXISTS posts (
		id INTEGER PRIMARY KEY AUTOINCREMENT, swarm TEXT NOT NULL, ts INTEGER NOT NULL, sender TEXT NOT NULL,
		sender_role TEXT, sender_model TEXT, recipient TEXT NOT NULL, kind TEXT NOT NULL, task INTEGER,
		body TEXT NOT NULL, origin TEXT)`,
	"CREATE INDEX IF NOT EXISTS posts_swarm ON posts (swarm, id)",
	`CREATE TABLE IF NOT EXISTS post_flags (
		id INTEGER PRIMARY KEY, post INTEGER NOT NULL UNIQUE, swarm TEXT NOT NULL, handle TEXT NOT NULL)`,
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

// Cross-swarm sends live on the receiving board only. Match either endpoint without duplicating the row.
const FEED_SCOPE = `(?1 IS NULL OR p.swarm IN (SELECT value FROM json_each(?1))
	OR (p.sender GLOB 'swarm:*/*' AND substr(p.sender, 7, instr(p.sender, '/') - 7) IN (SELECT value FROM json_each(?1))))`;

export function clockTime(ms: number): string {
	return new Date(ms).toTimeString().slice(0, 5);
}

export function depIds(task: Task): number[] {
	const ids: number[] = JSON.parse(task.deps); // written by addTasks: always a JSON array of task ids
	return ids;
}

const refs = (ids: number[]) => ids.map(id => `#${id}`).join(", ");

export class Store {
	#db: Db;
	#now: () => number;
	#stmts = new Map<string, Stmt>();

	constructor(db: Db, now: () => number = Date.now) {
		this.#db = db;
		this.#now = now;
		// Timeout first: switching a fresh file to WAL needs a lock another process may hold.
		db.exec("PRAGMA busy_timeout = 5000");
		db.exec("PRAGMA journal_mode = WAL");
		for (const sql of SCHEMA) db.exec(sql);
		// Boards created before swarms could be closed.
		const columns = db.prepare("SELECT name FROM pragma_table_info('swarms')").all() as { name: string }[];
		if (!columns.some(c => c.name === "ended_at")) db.exec("ALTER TABLE swarms ADD COLUMN ended_at INTEGER");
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

	// ------------------------------------------------------------ swarms and members

	createSwarm(goal: string, cwd: string): Swarm {
		const id = `s-${crypto.randomUUID().slice(0, 6)}`;
		this.#q("INSERT INTO swarms (id, goal, cwd, created_at) VALUES (?, ?, ?, ?)").run(id, goal, cwd, this.#now());
		return this.#need(id);
	}

	swarm(id: string): Swarm | undefined {
		return (this.#q("SELECT * FROM swarms WHERE id = ?").get(id) as Swarm | null) ?? undefined;
	}

	/** Newest first. */
	swarms(): Swarm[] {
		return this.#q("SELECT * FROM swarms ORDER BY created_at DESC LIMIT 30").all() as Swarm[];
	}

	/** Only the operator command can change links. A link allows posts in both directions. */
	setLink(id: string, other: string, enabled: boolean): void {
		if (id === other) throw new Error("A swarm cannot link to itself.");
		this.#tx(() => {
			const a = this.#need(id);
			const b = this.#need(other);
			if (enabled && (a.ended_at !== null || b.ended_at !== null)) throw new Error("Cannot link a closed swarm.");
			this.#q(
				enabled
					? "INSERT OR IGNORE INTO swarm_links (a, b) VALUES (min(?1, ?2), max(?1, ?2))"
					: "DELETE FROM swarm_links WHERE a = min(?1, ?2) AND b = max(?1, ?2)",
			).run(id, other);
		});
	}

	linked(id: string): Swarm[] {
		return this.#q(
			`SELECT * FROM swarms WHERE ended_at IS NULL AND id IN (
				SELECT b FROM swarm_links WHERE a = ?1 UNION ALL SELECT a FROM swarm_links WHERE b = ?1
			) ORDER BY created_at DESC`,
		).all(id) as Swarm[];
	}

	/**
	 * Join (or rejoin, same session) a swarm. A handle held by another session gets a `-2`, `-3`… suffix.
	 * Joining as coordinator hands coordination over: the previous coordinator becomes `lead`. The current
	 * coordinator stays coordinator whatever role it rejoins with; only a takeover changes that.
	 */
	join(swarmId: string, input: JoinInput): Member {
		const base = input.handle.trim();
		if (!base || RESERVED_HANDLES[base.toLowerCase()] || /^@?swarm:/i.test(base)) {
			throw new Error(`handle "${base}" is reserved by the board`);
		}
		const asked = input.role.trim().replace(/^@/, "").toLowerCase();
		if (!/^[a-z][a-z0-9_-]*$/.test(asked) || RESERVED_ROLES[asked]) {
			throw new Error(`role "${input.role}" is not allowed: use a lowercase word such as worker, verifier, monitor`);
		}
		return this.#tx(() => {
			const swarm = this.#need(swarmId);
			let handle = base;
			let existing = this.member(swarmId, handle);
			for (let n = 2; existing && existing.session_id !== (input.sessionId ?? null); n++) {
				handle = `${base}-${n}`;
				existing = this.member(swarmId, handle);
			}
			const role = existing && swarm.coordinator === handle ? "coordinator" : asked;
			const now = this.#now();
			const head = this.#scalar("SELECT coalesce(max(id), 0) AS n FROM posts WHERE swarm = ?", swarmId);
			this.#q(
				`INSERT INTO members (swarm, handle, role, model, agent_id, session_id, pid, since, joined_at, last_seen)
				VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?9)
				ON CONFLICT (swarm, handle) DO UPDATE SET
					since = CASE WHEN role != excluded.role THEN excluded.since ELSE since END,
					role = excluded.role, model = coalesce(excluded.model, model), agent_id = excluded.agent_id,
					pid = excluded.pid, state = 'idle', waiting = 0, last_seen = excluded.last_seen`,
			).run(
				swarmId,
				handle,
				role,
				input.model ?? null,
				input.agentId ?? null,
				input.sessionId ?? null,
				input.pid ?? null,
				head,
				now,
			);
			if (role === "coordinator" && swarm.coordinator !== handle) {
				if (swarm.coordinator) {
					this.#q(
						"UPDATE members SET role = 'lead', since = ? WHERE swarm = ? AND handle = ? AND role = 'coordinator'",
					).run(head, swarmId, swarm.coordinator);
				}
				this.#q("UPDATE swarms SET coordinator = ? WHERE id = ?").run(handle, swarmId);
			}
			const joined = this.member(swarmId, handle);
			if (!joined) throw new Error(`join of ${handle} to ${swarmId} was not stored`);
			return joined;
		});
	}

	/** Point a membership at the session, process and agent that now runs it (resume, fork, restart). */
	rebind(swarmId: string, handle: string, to: { sessionId: string; agentId: string; pid: number; model?: string }): void {
		this.#q(
			`UPDATE members SET session_id = ?, agent_id = ?, pid = ?, model = coalesce(?, model), state = 'idle',
			waiting = 0, last_seen = ? WHERE swarm = ? AND handle = ?`,
		).run(to.sessionId, to.agentId, to.pid, to.model ?? null, this.#now(), swarmId, handle);
	}

	member(swarmId: string, handle: string): Member | undefined {
		return (this.#q("SELECT * FROM members WHERE swarm = ? AND handle = ?").get(swarmId, handle) as Member | null) ?? undefined;
	}

	members(swarmId: string): Member[] {
		return this.#q("SELECT * FROM members WHERE swarm = ? ORDER BY joined_at, rowid").all(swarmId) as Member[];
	}

	/** The membership a session used last (a session can have joined several swarms). */
	memberBySession(sessionId: string): Member | undefined {
		const row = this.#q(
			"SELECT * FROM members WHERE session_id = ? AND state != 'left' ORDER BY last_seen DESC, rowid DESC LIMIT 1",
		).get(sessionId);
		return (row as Member | null) ?? undefined;
	}

	/**
	 * The live membership of an in-process agent (by registry id), e.g. a spawner whose children auto-join.
	 * ponytail: (agent id, pid) is not unique across an omp restart that reuses the pid after a crash; callers
	 * mark memberships offline on shutdown and session switches, which covers every orderly path.
	 */
	memberByAgent(agentId: string, pid: number): Member | undefined {
		const row = this.#q(
			"SELECT * FROM members WHERE agent_id = ? AND pid = ? AND state NOT IN ('offline', 'left') ORDER BY last_seen DESC, rowid DESC LIMIT 1",
		).get(agentId, pid);
		return (row as Member | null) ?? undefined;
	}

	/**
	 * Record liveness and activity. Activity renews the member's task leases; going `offline` or `left` ends
	 * them at once so others can pick the work up. A state change also clears a stuck `waiting` flag.
	 */
	touch(
		swarmId: string,
		handle: string,
		patch: { state?: Member["state"]; activity?: string; ctxPct?: number; waiting?: boolean; model?: string } = {},
	): void {
		const now = this.#now();
		this.#q(
			`UPDATE members SET last_seen = ?1, state = coalesce(?2, state), activity = coalesce(?3, activity),
			ctx_pct = coalesce(?4, ctx_pct), waiting = coalesce(?5, CASE WHEN ?2 IS NULL THEN waiting ELSE 0 END),
			model = coalesce(?6, model) WHERE swarm = ?7 AND handle = ?8`,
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
		const gone = patch.state === "offline" || patch.state === "left";
		this.#q("UPDATE tasks SET lease_until = ? WHERE swarm = ? AND claimed_by = ? AND status = 'claimed'").run(
			gone ? now - 1 : now + LEASE_MS,
			swarmId,
			handle,
		);
	}

	// ------------------------------------------------------------ posts

	/**
	 * The stored recipient for `to` (`*`, `user`, a handle, or `@role`), or undefined when it names nothing.
	 * `@name` prefers a role, a bare name prefers a handle; exact handles beat case-insensitive ones.
	 */
	resolveRecipient(swarmId: string, to: string): string | undefined {
		const text = to.trim();
		const raw = text.replace(/^@/, "");
		const lower = raw.toLowerCase();
		if (!raw) return undefined;
		if (lower === "*" || lower === "all" || lower === "everyone") return "*";
		if (lower === "user" || lower === "operator") return "user";
		if (lower === "coordinator") return this.swarm(swarmId)?.coordinator ?? undefined;
		const members = this.members(swarmId);
		const roles = new Set(members.map(m => m.role));
		const role = [lower, lower.replace(/s$/, "")].find(r => roles.has(r));
		const handle = (members.find(m => m.handle === raw) ?? members.find(m => m.handle.toLowerCase() === lower))?.handle;
		const [first, second] = text.startsWith("@") ? [role && `@${role}`, handle] : [handle, role && `@${role}`];
		return first ?? second;
	}

	#insertPost(
		swarmId: string,
		from: Sender,
		recipient: string,
		kind: PostKind,
		task: number | null,
		body: string,
		origin: string | null,
		source = swarmId,
	): Post {
		const now = this.#now();
		const sender = source === swarmId ? from.handle : `swarm:${source}/${from.handle}`;
		const { lastInsertRowid } = this.#q(
			`INSERT INTO posts (swarm, ts, sender, sender_role, sender_model, recipient, kind, task, body, origin)
			VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
		).run(swarmId, now, sender, from.role, from.model ?? null, recipient, kind, task, body, origin);
		this.#q("UPDATE members SET last_post = ? WHERE swarm = ? AND handle = ?").run(now, source, from.handle);
		return this.#q("SELECT * FROM posts WHERE id = ?").get(Number(lastInsertRowid)) as Post;
	}

	#author(swarm: string, handle: string, session: string | undefined): Member {
		const member = this.member(swarm, handle);
		if (!member || member.state === "left" || member.session_id !== session) {
			throw new Error("This session no longer owns the sending membership.");
		}
		return member;
	}

	#markInteresting(swarm: string, handle: string, post: number): boolean {
		const result = this.#q("INSERT OR IGNORE INTO post_flags (post, swarm, handle) VALUES (?, ?, ?)").run(post, swarm, handle);
		return Number(result.changes) > 0;
	}

	/** A member can flag local history or a post they sent to another board, never a sibling's outbound post. */
	flag(swarm: string, handle: string, session: string, post: number): boolean {
		return this.#tx(() => {
			this.#author(swarm, handle, session);
			const visible = this.#q(
				"SELECT 1 FROM posts WHERE id = ? AND (swarm = ? OR (sender = ? AND origin = ?))",
			).get(post, swarm, `swarm:${swarm}/${handle}`, session);
			if (!visible) throw new Error(`Post #${post} is not available in this swarm.`);
			return this.#markInteresting(swarm, handle, post);
		});
	}

	/** Resolve and write under the same lock as unlink, close, handover and session rebind. */
	#crossPost(source: string, from: Sender, input: PostInput, kind: PostKind, address: string): Post {
		const match = /^swarm:([^/\s]+)(?:\/(\S+))?$/i.exec(address);
		if (!match) throw new Error("Expected address swarm:<id> or swarm:<id>/<recipient>.");
		const [, target, to = "coordinator"] = match;
		const link = this.#q("SELECT 1 FROM swarm_links WHERE a = min(?1, ?2) AND b = max(?1, ?2)").get(source, target);
		if (!link) throw new Error(`No link to ${target}. Ask the operator to run /swarm link ${target}.`);
		const dest = this.#need(target);
		if (this.#need(source).ended_at !== null || dest.ended_at !== null) throw new Error("Cannot message across closed swarms.");
		if (input.task != null) throw new Error("A cross-swarm post cannot tag a task.");
		const operator = from.handle === "user" && from.role === "operator";
		if (kind === "decision" || (kind === "directive" && !operator)) {
			throw new Error(`Post kind "${kind}" is local to your swarm.`);
		}
		const author = operator ? from : this.#author(source, from.handle, input.origin);
		if (this.member(source, address) || this.member(target, `swarm:${source}/${author.handle}`)) {
			throw new Error("Cross-swarm address conflicts with a legacy member handle.");
		}
		// A typo in a direct address must never expand to a role or a broadcast.
		let recipient: string | undefined;
		if (to === "all") recipient = "*";
		else if (to === "user") recipient = "user";
		else if (to.startsWith("@")) {
			const role = to.slice(1).toLowerCase();
			if (this.#q("SELECT 1 FROM members WHERE swarm = ? AND role = ? AND state != 'left' LIMIT 1").get(target, role)) {
				recipient = `@${role}`;
			}
		} else {
			const handle = to === "coordinator" ? dest.coordinator : to;
			const member = handle && this.member(target, handle);
			if (member && member.state !== "left") recipient = member.handle;
		}
		if (!recipient) throw new Error(`Unknown or detached recipient "${to}" in ${target}.`);
		return this.#insertPost(target, author, recipient, kind, null, input.body, input.origin ?? null, source);
	}

	/** Post to the board. No `to`: the coordinator (or everyone, when the coordinator posts). */
	post(swarmId: string, from: Sender, input: PostInput): Post {
		const kind = (input.kind ?? "note") as PostKind;
		if (!POST_KINDS.includes(kind)) throw new Error(`kind must be one of: ${POST_KINDS.join(", ")}`);
		if (!input.body.trim()) throw new Error("body is empty");
		const address = input.to?.trim().replace(/^@/, "");
		const remote = address && /^swarm:/i.test(address);
		if (!remote && !input.interesting) return this.#localPost(swarmId, from, input, kind);
		return this.#tx(() => {
			const post = remote
				? this.#crossPost(swarmId, from, input, kind, address)
				: this.#localPost(swarmId, this.#author(swarmId, from.handle, input.origin), input, kind);
			if (input.interesting) this.#markInteresting(swarmId, from.handle, post.id);
			return post;
		});
	}

	#localPost(swarmId: string, from: Sender, input: PostInput, kind: PostKind): Post {
		const swarm = this.#need(swarmId);
		let recipient: string | undefined;
		if (input.to?.trim()) {
			recipient = this.resolveRecipient(swarmId, input.to);
			if (!recipient) {
				const members = this.members(swarmId);
				throw new Error(
					`unknown recipient "${input.to}"; members: ${members.map(m => m.handle).join(", ") || "none"}; ` +
						`roles: ${[...new Set(members.map(m => `@${m.role}`))].join(", ") || "none"}; or all, coordinator, user`,
				);
			}
		} else {
			recipient = from.handle === swarm.coordinator ? "*" : (swarm.coordinator ?? "*");
		}
		return this.#insertPost(swarmId, from, recipient, kind, input.task ?? null, input.body, input.origin ?? null);
	}

	/** Members a post is addressed to: never its sender, never members who left. */
	recipients(post: Post): Member[] {
		return this.members(post.swarm).filter(
			m =>
				m.handle !== post.sender &&
				m.state !== "left" &&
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

	/** Take a post for delivery to `handle`; false when it was already delivered or taken (push vs. pull). */
	claimDelivery(handle: string, postId: number): boolean {
		return Number(this.#q("INSERT OR IGNORE INTO deliveries (post, handle) VALUES (?, ?)").run(postId, handle).changes) > 0;
	}

	/** Put a post back in the inbox after a delivery that was claimed but failed. */
	releaseDelivery(handle: string, postId: number): void {
		this.#q("DELETE FROM deliveries WHERE post = ? AND handle = ?").run(postId, handle);
	}

	markDelivered(handle: string, ids: number[]): void {
		if (ids.length === 0) return;
		this.#tx(() => {
			for (const id of ids) this.claimDelivery(handle, id);
		});
	}

	/** Flags arrive independently of posts. Freeze both sequences together when the operator pauses. */
	feedHead(): FeedHead {
		return this.#q(
			`SELECT coalesce((SELECT max(id) FROM posts), 0) AS posts,
				coalesce((SELECT max(id) FROM post_flags), 0) AS flags`,
		).get() as FeedHead;
	}

	/** A page in reading order. An empty scope watches the whole database. */
	feed(
		ids: string[],
		limit: number,
		{ cursor, newer, interesting, head }: { cursor?: number; newer?: boolean; interesting?: boolean; head?: FeedHead } = {},
	): FeedPost[] {
		const key = interesting ? "f.id" : "p.id";
		const rows = this.#q(
			`SELECT p.*, s.goal, f.id AS flag, f.swarm || '/' || f.handle AS flagged_by, ${key} AS cursor
			FROM posts p JOIN swarms s ON s.id = p.swarm
			${interesting ? "JOIN" : "LEFT JOIN"} post_flags f ON f.post = p.id AND f.id <= ?4
			WHERE ${FEED_SCOPE} AND p.id <= ?5 AND ${key} ${newer ? ">" : "<"} ?2
			ORDER BY ${key} ${newer ? "ASC" : "DESC"} LIMIT ?3`,
		).all(
			ids.length ? JSON.stringify(ids) : null,
			cursor ?? (newer ? 0 : Number.MAX_SAFE_INTEGER),
			limit,
			head?.flags ?? Number.MAX_SAFE_INTEGER,
			head?.posts ?? Number.MAX_SAFE_INTEGER,
		) as FeedPost[];
		return newer ? rows : rows.reverse();
	}

	feedCount(ids: string[], since: number, interesting = false): number {
		const source = interesting ? "post_flags f JOIN posts p ON p.id = f.post" : "posts p";
		return this.#scalar(
			`SELECT count(*) AS n FROM ${source} WHERE ${FEED_SCOPE} AND ${interesting ? "f" : "p"}.id > ?2`,
			ids.length ? JSON.stringify(ids) : null,
			since,
		);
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

	/** The swarm's standing decisions (interfaces, conventions), oldest first. */
	decisions(swarmId: string, limit = 20): Post[] {
		const rows = this.#q("SELECT * FROM posts WHERE swarm = ? AND kind = 'decision' ORDER BY id DESC LIMIT ?").all(
			swarmId,
			limit,
		);
		return (rows as Post[]).reverse();
	}

	postCount(swarmId: string): number {
		return this.#scalar("SELECT count(*) AS n FROM posts WHERE swarm = ?", swarmId);
	}

	// ------------------------------------------------------------ tasks

	task(swarmId: string, id: number): Task | undefined {
		return (this.#q("SELECT * FROM tasks WHERE swarm = ? AND id = ?").get(swarmId, id) as Task | null) ?? undefined;
	}

	tasks(swarmId: string): Task[] {
		return this.#q("SELECT * FROM tasks WHERE swarm = ? ORDER BY id").all(swarmId) as Task[];
	}

	/** Add tasks; `notices` are wake-ups for idle workers that can start one right away. */
	addTasks(swarmId: string, from: Sender, items: TaskInput[]): { tasks: Task[]; notices: Post[] } {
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
				// Pins are compared with member roles and handles: store them the way those are written.
				const role = item.role?.trim().replace(/^@/, "").toLowerCase() || null;
				const assignee = item.assignee?.trim().replace(/^@/, "") || null;
				const { lastInsertRowid } = this.#q(
					`INSERT INTO tasks (swarm, title, spec, role, assignee, deps, priority, created_by, created_at, updated_at)
					VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
				).run(
					swarmId,
					item.title.trim(),
					item.spec ?? null,
					role,
					assignee,
					JSON.stringify(deps),
					item.priority ?? 0,
					from.handle,
					now,
					now,
				);
				const id = Number(lastInsertRowid);
				if (item.key) keys.set(item.key, id);
				const task = this.task(swarmId, id);
				if (task) created.push(task);
			}
			return { tasks: created, notices: this.#nudge(swarmId) };
		});
	}

	/** Dependencies not done yet (including ones that never will be). */
	pendingDeps(task: Task): number[] {
		return depIds(task).filter(id => this.task(task.swarm, id)?.status !== "done");
	}

	/** Dependencies that ended without being done, so the task can never run as planned. */
	deadDeps(task: Task): Task[] {
		return depIds(task)
			.map(id => this.task(task.swarm, id))
			.filter(dep => dep !== undefined)
			.filter(dep => dep.status === "failed" || dep.status === "cancelled");
	}

	/** Why `me` cannot take `task` right now; undefined when it can. */
	#blocked(task: Task, me: Sender, now: number): string | undefined {
		if (task.status === "claimed" && (task.lease_until ?? 0) >= now) {
			return `is claimed by ${task.claimed_by} until ${clockTime(task.lease_until ?? now)}`;
		}
		if (task.status !== "open" && task.status !== "claimed") return `is ${task.status}`;
		if (task.assignee && task.assignee.toLowerCase() !== me.handle.toLowerCase()) return `is assigned to ${task.assignee}`;
		// Unpinned tasks are implementation work: a verifier or monitor asking for "the next task" must not get one.
		const role = task.role ?? (task.assignee ? me.role : "worker");
		if (role !== me.role && role !== `${me.role}s`) return `is for role ${role}`;
		const dead = this.deadDeps(task);
		if (dead.length) return `depends on ${dead.map(d => `#${d.id} (${d.status})`).join(", ")} and can never run as planned`;
		const pending = this.pendingDeps(task);
		if (pending.length) return `is waiting on ${refs(pending)}`;
		return undefined;
	}

	/**
	 * Offer each open task to one member that could start it now and holds no task. Each task is announced
	 * once per time it becomes open. Members whose turn ended come first (they need the wake); members still
	 * mid-turn or waiting in `swarm_read` are told too, because a turn that already saw "nothing claimable" would
	 * otherwise end without ever hearing of the task; parked members come last (the post revives them).
	 */
	#nudge(swarmId: string, except?: string): Post[] {
		const now = this.#now();
		const tasks = this.tasks(swarmId);
		const holding = new Set(tasks.filter(t => t.status === "claimed").map(t => t.claimed_by));
		const order: Record<Member["state"], number> = { idle: 0, working: 1, offline: 2, left: 3 };
		const free = this.members(swarmId)
			.filter(m => m.state !== "left" && !SUPERVISORS[m.role] && !holding.has(m.handle) && m.handle !== except)
			.sort((a, b) => order[a.state] - order[b.state]);
		const notices: Post[] = [];
		for (const task of tasks.filter(t => t.status === "open").sort((a, b) => b.priority - a.priority || a.id - b.id)) {
			const announced = this.#scalar(
				"SELECT count(*) AS n FROM posts WHERE swarm = ? AND task = ? AND sender = 'swarm' AND kind = 'directive' AND ts >= ?",
				swarmId,
				task.id,
				task.updated_at,
			);
			if (announced) continue;
			const at = free.findIndex(m => this.#blocked(task, m, now) === undefined);
			if (at < 0) continue;
			const [member] = free.splice(at, 1);
			notices.push(
				this.#insertPost(
					swarmId,
					SYSTEM,
					member.handle,
					"directive",
					task.id,
					`#${task.id} "${task.title}" is ready and you are free: swarm_claim(task: ${task.id}).`,
					null,
				),
			);
		}
		return notices;
	}

	/** A board-generated alert to the coordinator (or everyone, while there is none). */
	alert(swarmId: string, body: string): Post {
		return this.#insertPost(swarmId, SYSTEM, this.#need(swarmId).coordinator ?? "*", "alert", null, body, null);
	}

	/**
	 * Claim task `id`, or the best claimable one (priority, then age). A member holds one claim at a time:
	 * while it holds one, `claim()` returns that task. Taking over someone else's lapsed lease alerts the
	 * coordinator; after {@link MAX_ATTEMPTS} lapses the task is blocked for the coordinator instead.
	 */
	claim(swarmId: string, me: Sender, id?: number): { task?: Task; held?: boolean; notices: Post[]; reason?: string } {
		const swarm = this.#need(swarmId);
		return this.#tx(() => {
			const now = this.#now();
			const notices: Post[] = [];
			if (swarm.ended_at) return { notices, reason: "the swarm is closed: finish your turn" };
			const all = this.tasks(swarmId);
			const mine = all.find(t => t.status === "claimed" && t.claimed_by === me.handle && (id === undefined || t.id === id));
			if (mine) {
				this.#q("UPDATE tasks SET lease_until = ? WHERE id = ?").run(now + LEASE_MS, mine.id);
				return { task: this.task(swarmId, mine.id), held: true, notices };
			}
			const wanted = id === undefined ? undefined : all.find(t => t.id === id);
			if (id !== undefined && !wanted) return { notices, reason: `#${id} is not a task in this swarm` };
			const candidates = wanted
				? [wanted]
				: all
						.filter(t => t.status === "open" || t.status === "claimed")
						.sort((a, b) => b.priority - a.priority || a.id - b.id);
			const coordinator = swarm.coordinator ?? "*";
			let reason: string | undefined;
			for (const task of candidates) {
				reason = this.#blocked(task, me, now);
				if (reason) continue;
				const takeover = task.status === "claimed";
				if (takeover && task.attempts >= MAX_ATTEMPTS) {
					reason = `was blocked: its lease lapsed ${task.attempts} times`;
					this.#q(
						"UPDATE tasks SET status = 'blocked', lease_until = NULL, result = ?, updated_at = ? WHERE id = ?",
					).run(`Lease lapsed ${task.attempts} times (last holder ${task.claimed_by}).`, now, task.id);
					notices.push(
						this.#insertPost(
							swarmId,
							SYSTEM,
							coordinator,
							"alert",
							task.id,
							`#${task.id} "${task.title}" is blocked: ${task.attempts} holders in a row went silent (last: ${task.claimed_by}). Split it, respecify it, or reopen it.`,
							null,
						),
					);
					continue;
				}
				this.#q(
					`UPDATE tasks SET status = 'claimed', claimed_by = ?, lease_until = ?, attempts = attempts + 1,
					result = NULL, updated_at = ? WHERE id = ?`,
				).run(me.handle, now + LEASE_MS, now, task.id);
				if (takeover) {
					notices.push(
						this.#insertPost(
							swarmId,
							SYSTEM,
							coordinator,
							"alert",
							task.id,
							`Lease on #${task.id} "${task.title}" held by ${task.claimed_by} expired; reclaimed by ${me.handle} (attempt ${task.attempts + 1}).`,
							null,
						),
					);
				}
				return { task: this.task(swarmId, task.id), notices };
			}
			if (wanted) return { notices, reason: `#${wanted.id} ${reason}` };
			const counts = this.#counts(this.tasks(swarmId));
			const waiting = all.filter(t => t.status === "open").map(t => `#${t.id} ${this.#blocked(t, me, now)}`);
			return {
				notices,
				reason:
					`${counts.open} open, ${counts.claimed} claimed, ${counts.blocked} blocked, ${counts.done} done, ${counts.failed} failed` +
					(waiting.length ? `. Not for you yet: ${waiting.slice(0, 6).join("; ")}` : ""),
			};
		});
	}

	/**
	 * Move a task to `status` (`open` releases it). The claimant may do this while it holds the claim; a
	 * coordinator, lead or operator always may. Anyone but the coordinator also reports to the coordinator.
	 * `notices` wake idle workers for tasks this unblocked and warn about dependents it stranded.
	 */
	updateTask(
		swarmId: string,
		actor: Sender,
		id: number,
		status: string,
		note?: string,
	): TaskUpdate {
		if (!(UPDATE_STATUSES as readonly string[]).includes(status)) {
			throw new Error(`status must be one of: ${UPDATE_STATUSES.join(", ")}`);
		}
		const swarm = this.#need(swarmId);
		return this.#tx(() => {
			const task = this.task(swarmId, id);
			if (!task) throw new Error(`#${id} is not a task in this swarm`);
			const role = this.member(swarmId, actor.handle)?.role ?? actor.role;
			if (MANAGERS[role] !== true && !(task.status === "claimed" && task.claimed_by === actor.handle)) {
				throw new Error(
					task.status === "claimed"
						? `#${id} is claimed by ${task.claimed_by}; only its claimant or the coordinator can change it`
						: `#${id} is ${task.status} and not claimed by you; only the coordinator can change it now`,
				);
			}
			this.#q(
				`UPDATE tasks SET status = ?1, result = coalesce(?2, result), lease_until = NULL,
				claimed_by = CASE WHEN ?1 = 'open' THEN NULL ELSE claimed_by END, updated_at = ?3 WHERE id = ?4`,
			).run(status, note ?? null, this.#now(), id);
			const coordinator = swarm.coordinator ?? "*";
			const byCoordinator = swarm.coordinator === actor.handle;
			const report = byCoordinator
				? undefined
				: this.#insertPost(
						swarmId,
						actor,
						coordinator,
						"report",
						id,
						`[${status}] #${id} ${task.title}${note ? `\n${note}` : ""}`,
						null,
					);
			const stranded =
				status === "failed" || status === "cancelled"
					? this.tasks(swarmId).filter(t => t.status === "open" && depIds(t).includes(id))
					: [];
			const notices = this.#nudge(swarmId, actor.handle);
			if (stranded.length && !byCoordinator) {
				notices.push(
					this.#insertPost(
						swarmId,
						SYSTEM,
						coordinator,
						"alert",
						id,
						`#${id} "${task.title}" is ${status}, so ${refs(stranded.map(t => t.id))} can never run as planned. Reopen #${id}, or cancel and re-add the dependents.`,
						null,
					),
				);
			}
			const updated = this.task(swarmId, id);
			if (!updated) throw new Error(`#${id} disappeared during the update`);
			return { task: updated, report, notices, stranded };
		});
	}

	/** End the swarm: no more claims, and everyone is told to wrap up. Managers only. */
	close(swarmId: string, actor: Sender, summary?: string): Post {
		this.#need(swarmId);
		const role = this.member(swarmId, actor.handle)?.role ?? actor.role;
		if (MANAGERS[role] !== true) throw new Error("only the coordinator, a lead, or the operator can close the swarm");
		return this.#tx(() => {
			this.#q("UPDATE swarms SET ended_at = coalesce(ended_at, ?) WHERE id = ?").run(this.#now(), swarmId);
			return this.#insertPost(
				swarmId,
				SYSTEM,
				"*",
				"directive",
				null,
				`Swarm closed by ${actor.handle}${summary ? `: ${summary}` : "."}\nDo not claim more tasks. Report or release anything you hold, then end your turn.`,
				null,
			);
		});
	}

	#counts(tasks: Task[]): Record<TaskStatus, number> {
		const counts = Object.fromEntries(TASK_STATUSES.map(s => [s, 0])) as Record<TaskStatus, number>;
		for (const task of tasks) counts[task.status]++;
		return counts;
	}

	/** `viewer`: the member asking, whose own turn must not count as the swarm making progress. */
	status(swarmId: string, viewer?: string): SwarmStatus {
		const swarm = this.#need(swarmId);
		const now = this.#now();
		const tasks = this.tasks(swarmId);
		const counts = this.#counts(tasks);
		const members = this.members(swarmId).map(m => ({
			...m,
			health: health(m, now),
			task: tasks.find(t => t.status === "claimed" && t.claimed_by === m.handle),
		}));
		const closed = swarm.ended_at !== null;
		const progressing = members.some(m => m.health === "working" && m.handle !== viewer && m.role !== "monitor");
		return {
			swarm,
			closed,
			members,
			tasks,
			counts,
			expired: tasks.filter(t => t.status === "claimed" && (t.lease_until ?? 0) < now),
			stranded: tasks.filter(t => t.status === "open" && this.deadDeps(t).length > 0),
			stalled: !closed && counts.open + counts.claimed + counts.blocked > 0 && !progressing,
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
