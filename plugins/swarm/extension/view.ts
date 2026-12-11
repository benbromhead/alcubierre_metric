/** Text for the swarm tools and the operator's TUI: the board overlay, the status widget, and key decoding. */
import type { ExtensionTheme } from "@oh-my-pi/pi-coding-agent";
import {
	clockTime,
	depIds,
	type Member,
	type MemberStatus,
	type Post,
	type Store,
	type SwarmStatus,
	TASK_STATUSES,
	type Task,
} from "./store.ts";

export function ago(ms: number): string {
	const s = Math.max(0, Math.round(ms / 1000));
	if (s < 60) return `${s}s`;
	if (s < 3600) return `${Math.floor(s / 60)}m`;
	if (s < 86_400) return `${Math.floor(s / 3600)}h`;
	return `${Math.floor(s / 86_400)}d`;
}

// ponytail: widths count UTF-16 units, so wide (CJK/emoji) text overflows; the host cuts rows at the edge.
export function clip(text: string, width: number): string {
	if (width <= 0) return "";
	return text.length <= width ? text : `${text.slice(0, Math.max(0, width - 1))}…`;
}

function pad(text: string, width: number): string {
	const clipped = clip(text, width);
	return clipped + " ".repeat(Math.max(0, width - clipped.length));
}

const oneLine = (text: string) => text.replace(/\s+/g, " ").trim();

function wrap(text: string, width: number): string[] {
	const out: string[] = [];
	for (const paragraph of text.split("\n")) {
		let rest = paragraph.trimEnd();
		while (rest.length > width) {
			let cut = rest.lastIndexOf(" ", width);
			if (cut <= 0) cut = width;
			out.push(rest.slice(0, cut));
			rest = rest.slice(cut).trimStart();
		}
		out.push(rest);
	}
	return out;
}

export function recipientLabel(recipient: string): string {
	return recipient === "*" ? "all" : recipient;
}

// ---------------------------------------------------------------- tool text

export function formatPost(post: Post): string {
	const who = post.sender_role
		? `${post.sender} (${post.sender_role}${post.sender_model ? `, ${post.sender_model}` : ""})`
		: post.sender;
	const meta = [post.kind === "note" ? "" : post.kind, post.task ? `task #${post.task}` : "", clockTime(post.ts)]
		.filter(Boolean)
		.join(" · ");
	return `#${post.id} ${who} → ${recipientLabel(post.recipient)} · ${meta}\n${post.body}`;
}

export function taskLine(task: Task, now: number, pending: number[]): string {
	const holder = task.claimed_by ? ` ${task.claimed_by}` : task.assignee ? ` →${task.assignee}` : "";
	const bits = [
		task.priority ? `prio ${task.priority}` : "",
		task.role ? `role ${task.role}` : "",
		pending.length ? `waits on ${pending.map(id => `#${id}`).join(",")}` : "",
		task.status === "claimed" && task.lease_until
			? task.lease_until < now
				? "lease expired"
				: `lease ${ago(task.lease_until - now)}`
			: "",
		task.attempts > 1 ? `attempt ${task.attempts}` : "",
	].filter(Boolean);
	return `#${task.id} [${task.status}${holder}] ${task.title}${bits.length ? ` (${bits.join(", ")})` : ""}`;
}

/** What a worker needs after claiming: the spec plus what its dependencies produced. */
export function formatClaim(store: Store, task: Task): string {
	const lines = [`Claimed #${task.id}: ${task.title}`, "", task.spec ?? "(no spec; the title is the assignment)"];
	const deps = depIds(task)
		.map(id => store.task(task.swarm, id))
		.filter(t => t !== undefined);
	if (deps.length) {
		lines.push("", "Dependency results:");
		for (const dep of deps) lines.push(`- #${dep.id} ${dep.title} (${dep.claimed_by ?? "?"}): ${dep.result ?? "(no result)"}`);
	}
	lines.push(
		"",
		"Your activity renews the lease. Finish with swarm_task_update(status: done | failed | blocked | open, note: result).",
	);
	return lines.join("\n");
}

function memberLine(m: MemberStatus, now: number): string {
	return [
		`${m.handle} ${m.role}${m.model ? ` ${m.model}` : ""}`,
		`${m.health}${m.task ? ` on #${m.task.id}` : ""}`,
		m.activity ?? "",
		m.ctx_pct == null ? "" : `ctx ${m.ctx_pct}%`,
		`seen ${ago(now - m.last_seen)} ago`,
		m.last_post ? `posted ${ago(now - m.last_post)} ago` : "",
	]
		.filter(Boolean)
		.join(" · ");
}

const TERMINAL: Record<string, true> = { done: true, failed: true, cancelled: true };

export function formatStatus(store: Store, st: SwarmStatus): string {
	const now = store.now();
	const lines = [
		`Swarm ${st.swarm.id} "${st.swarm.goal}" · coordinator ${st.swarm.coordinator ?? "none"} · ${st.posts} posts`,
		`Tasks: ${TASK_STATUSES.map(s => `${st.counts[s]} ${s}`).join(" · ")}`,
	];
	if (st.stalled) lines.push("! stalled: work remains but no member is working");
	for (const t of st.expired) {
		lines.push(`! lease expired: #${t.id} held by ${t.claimed_by}, ${ago(now - (t.lease_until ?? now))} ago; claimable`);
	}
	const stale = st.members.filter(m => m.health === "stale");
	if (stale.length) lines.push(`! stale: ${stale.map(m => `${m.handle} (silent ${ago(now - m.last_seen)})`).join(", ")}`);
	lines.push("", "Members:", ...st.members.map(m => `- ${memberLine(m, now)}`));
	const live = st.tasks.filter(t => !TERMINAL[t.status]);
	const finished = st.tasks.filter(t => TERMINAL[t.status]).slice(-10);
	if (live.length + finished.length) {
		lines.push("", "Tasks:");
		for (const t of [...live, ...finished]) {
			const result = t.result && t.status !== "claimed" ? ` — ${clip(oneLine(t.result), 160)}` : "";
			lines.push(`- ${taskLine(t, now, store.pendingDeps(t))}${result}`);
		}
	}
	return lines.join("\n");
}

/** The status widget under the editor while the main session is attached to a swarm. */
export function widgetLines(theme: ExtensionTheme, st: SwarmStatus, latest: Post | undefined, now: number): string[] {
	const working = st.members.filter(m => m.health === "working").length;
	const head =
		theme.style("accent strong", "⬢ Swarm") +
		theme.style("muted", `(${clip(st.swarm.goal, 48)}) ${st.swarm.id}`) +
		` · ${st.counts.done}/${st.tasks.length} tasks done · ${working}/${st.members.length} working · ${st.posts} posts` +
		(st.stalled ? theme.style("warning", " · stalled") : "") +
		theme.style("dim", " · alt+s board");
	if (!latest) return [head];
	const tail =
		`  ${theme.style("accent", latest.sender)} → ${recipientLabel(latest.recipient)}: ` +
		`${clip(oneLine(latest.body), 160)} ${theme.style("dim", `· ${ago(now - latest.ts)} ago`)}`;
	return [head, tail];
}

// ---------------------------------------------------------------- keys

const CSI_LETTER: Record<string, string> = { A: "up", B: "down", C: "right", D: "left", H: "home", F: "end" };
const CSI_TILDE: Record<string, string> = { "1": "home", "4": "end", "5": "pageup", "6": "pagedown" };
const LEGACY: Record<string, string> = {
	"\x1b": "esc",
	"\r": "enter",
	"\n": "enter",
	"\t": "tab",
	" ": "space",
	"\x1b[Z": "shift+tab",
	"\x1bOH": "home",
	"\x1bOF": "end",
	"\x1bOA": "up",
	"\x1bOB": "down",
};

/**
 * Decode the raw input a `ctx.ui.custom` rows view receives into a key name, for both legacy sequences
 * and the kitty keyboard protocol (release events dropped). Undefined for anything the board ignores.
 */
export function keyOf(data: string): string | undefined {
	const kitty = /^\x1b\[(\d+)(?::\d*)*(?:;(\d+)(?::(\d))?)?u$/.exec(data);
	if (kitty) {
		if (kitty[3] === "3") return undefined;
		const cp = Number(kitty[1]);
		const shift = ((Number(kitty[2] ?? "1") - 1) & 1) === 1;
		if (cp === 27) return "esc";
		if (cp === 13) return "enter";
		if (cp === 9) return shift ? "shift+tab" : "tab";
		if (cp === 32) return "space";
		const ch = String.fromCodePoint(cp);
		return shift ? ch.toUpperCase() : ch;
	}
	const csi = /^\x1b\[(?:(\d+)(?:;\d+(?::(\d))?)?)?([A-DHF~])$/.exec(data);
	if (csi) {
		if (csi[2] === "3") return undefined;
		return csi[3] === "~" ? CSI_TILDE[csi[1] ?? ""] : CSI_LETTER[csi[3]];
	}
	return LEGACY[data] ?? (data.length === 1 ? data : undefined);
}

// ---------------------------------------------------------------- board

export type BoardAction = { type: "close" } | { type: "compose"; to?: string } | { type: "stop"; member: Member };

type Seg = [tokens: string | undefined, text: string];

/** Styled row of segments cut to `width` by their plain text. */
function row(theme: ExtensionTheme, width: number, segs: Seg[]): string {
	let room = width;
	let out = "";
	for (const [tokens, text] of segs) {
		if (room <= 0) break;
		const piece = clip(text, room);
		room -= piece.length;
		out += tokens ? theme.style(tokens, piece) : piece;
	}
	return out;
}

const PANES = ["Tasks", "Roster", "Posts"] as const;
const FILTERS = ["all", "alert", "report", "directive", "question", "user"] as const;
const GLYPH: Record<string, Seg> = {
	open: ["muted", "○"],
	claimed: ["accent", "●"],
	done: ["success", "●"],
	failed: ["error", "✕"],
	blocked: ["warning", "◐"],
	cancelled: ["dim", "–"],
	working: ["success", "●"],
	waiting: ["accent", "◌"],
	idle: ["muted", "○"],
	stale: ["warning", "!"],
	offline: ["dim", "✕"],
};
const KIND_TOKENS: Record<string, string> = {
	alert: "error",
	directive: "warning",
	report: "success",
	question: "accent",
};

/**
 * Live, keyboard-driven board for `ctx.ui.custom` (rows object). Re-reads the store on every render, so the
 * caller only has to request renders on a timer. Actions that need dialogs are handed back through `act`.
 */
export class BoardView {
	#store: Store;
	#swarm: string;
	#theme: ExtensionTheme;
	#size: () => { rows: number; columns: number };
	#act: (action: BoardAction) => void;
	#pane = 2;
	#sel = [0, 0, 0];
	#follow = true;
	#detail = true;
	#filter = 0;
	#shown: { tasks: Task[]; members: MemberStatus[]; posts: Post[] } = { tasks: [], members: [], posts: [] };

	constructor(
		store: Store,
		swarmId: string,
		theme: ExtensionTheme,
		size: () => { rows: number; columns: number },
		act: (action: BoardAction) => void,
	) {
		this.#store = store;
		this.#swarm = swarmId;
		this.#theme = theme;
		this.#size = size;
		this.#act = act;
	}

	render(width: number): string[] {
		const t = this.#theme;
		const now = this.#store.now();
		const st = this.#store.status(this.#swarm);
		const filter = FILTERS[this.#filter];
		const posts = this.#store
			.history(this.#swarm, { limit: 500 })
			.filter(p =>
				filter === "all" ? true : filter === "user" ? p.sender === "user" || p.recipient === "user" : p.kind === filter,
			);
		this.#shown = { tasks: st.tasks, members: st.members, posts };
		if (this.#follow) this.#sel[2] = posts.length - 1;
		const lengths = [st.tasks.length, st.members.length, posts.length];
		for (let i = 0; i < 3; i++) this.#sel[i] = Math.max(0, Math.min(this.#sel[i], lengths[i] - 1));

		const height = Math.max(8, this.#size().rows);
		const detail = this.#detail && height >= 20;
		const available = Math.max(3, height - 9 - (detail ? 2 : 0));
		const detailRows = detail ? Math.min(12, Math.max(2, Math.floor(available * 0.3))) : 0;
		const lists = Math.max(3, available - detailRows);
		// Tasks and roster get capped shares, posts the rest; rows posts cannot fill go back to roster, then tasks.
		const want = [st.tasks.length, st.members.length, posts.length].map(n => Math.max(1, n));
		const rows = [Math.min(want[0], Math.max(1, Math.floor(lists * 0.3))), Math.min(want[1], Math.max(1, Math.floor(lists * 0.25)))];
		rows.push(Math.max(1, lists - rows[0] - rows[1]));
		for (const i of [1, 0]) {
			const give = Math.max(0, Math.min(rows[2] - want[2], want[i] - rows[i]));
			rows[i] += give;
			rows[2] -= give;
		}
		const [taskRows, rosterRows, postRows] = rows;

		const rule = t.style("borderMuted", "─".repeat(width));
		const working = st.members.filter(m => m.health === "working").length;
		const out = [
			row(t, width, [
				["accent strong", "Swarm board "],
				[undefined, `"${st.swarm.goal}" `],
				["muted", `${st.swarm.id} · ${st.posts} posts · coordinator ${st.swarm.coordinator ?? "none"} `],
				[this.#follow ? "success" : "muted", `[follow: ${this.#follow ? "on" : "off"}] `],
				["muted", `[filter: ${filter}]`],
				st.stalled ? ["warning", " · stalled: work remains, nobody working"] : [undefined, ""],
			]),
			rule,
			this.#title(width, 0, `${st.counts.done} of ${st.tasks.length} done · ${st.counts.claimed} claimed · ${st.counts.open} open${st.counts.blocked ? ` · ${st.counts.blocked} blocked` : ""}${st.counts.failed ? ` · ${st.counts.failed} failed` : ""}${st.expired.length ? ` · ${st.expired.length} lease expired` : ""}`),
			...this.#list(width, 0, st.tasks, taskRows, task => this.#taskSegs(task, now, width)),
			rule,
			this.#title(width, 1, `${st.members.length} members · ${working} working`),
			...this.#list(width, 1, st.members, rosterRows, m => this.#memberSegs(m, st, now)),
			rule,
			this.#title(width, 2, posts.length === st.posts ? `${st.posts}` : `${posts.length} shown of ${st.posts}`),
			...this.#list(width, 2, posts, postRows, p => this.#postSegs(p)),
		];
		if (detail) {
			const [title, body] = this.#detailText(st, now);
			out.push(rule, row(t, width, [["accent strong", title]]));
			const lines = wrap(body, Math.max(10, width - 2));
			for (let i = 0; i < detailRows; i++) out.push(lines[i] === undefined ? "" : `  ${lines[i]}`);
		}
		out.push(
			rule,
			row(t, width, [
				["dim", "tab pane · ↑↓ select · enter detail · f follow · p filter · m message · x stop run · esc close"],
			]),
		);
		while (out.length < height) out.push("");
		return out.slice(0, height);
	}

	handleInput(data: string): void {
		const key = keyOf(data);
		if (!key) return;
		const pane = this.#pane;
		const count = [this.#shown.tasks.length, this.#shown.members.length, this.#shown.posts.length][pane];
		const move = (to: number) => {
			this.#sel[pane] = Math.max(0, Math.min(count - 1, to));
			if (pane === 2) this.#follow = this.#sel[2] >= count - 1;
		};
		switch (key) {
			case "tab":
				this.#pane = (pane + 1) % 3;
				break;
			case "shift+tab":
				this.#pane = (pane + 2) % 3;
				break;
			case "up":
			case "k":
				move(this.#sel[pane] - 1);
				break;
			case "down":
			case "j":
				move(this.#sel[pane] + 1);
				break;
			case "pageup":
				move(this.#sel[pane] - 10);
				break;
			case "pagedown":
				move(this.#sel[pane] + 10);
				break;
			case "home":
			case "g":
				move(0);
				break;
			case "end":
			case "G":
				move(count - 1);
				break;
			case "enter":
			case "space":
				this.#detail = !this.#detail;
				break;
			case "f":
				this.#follow = !this.#follow;
				break;
			case "p":
				this.#filter = (this.#filter + 1) % FILTERS.length;
				this.#follow = true;
				break;
			case "m":
				this.#act({ type: "compose", to: this.#composeTarget() });
				break;
			case "x": {
				const member = pane === 1 ? this.#shown.members[this.#sel[1]] : undefined;
				if (member) this.#act({ type: "stop", member });
				break;
			}
			case "esc":
			case "q":
				this.#act({ type: "close" });
				break;
		}
	}

	#composeTarget(): string | undefined {
		if (this.#pane === 1) return this.#shown.members[this.#sel[1]]?.handle;
		const post = this.#pane === 2 ? this.#shown.posts[this.#sel[2]] : undefined;
		return post && post.sender !== "user" && post.sender !== "swarm" ? post.sender : undefined;
	}

	#title(width: number, pane: number, text: string): string {
		const focused = pane === this.#pane;
		return row(this.#theme, width, [
			[focused ? "accent strong" : "strong", PANES[pane]],
			["muted", ` · ${text}`],
		]);
	}

	#list<T>(width: number, pane: number, items: T[], height: number, segs: (item: T) => Seg[]): string[] {
		const sel = this.#sel[pane];
		const start = Math.min(Math.max(0, sel - Math.floor(height / 2)), Math.max(0, items.length - height));
		const out: string[] = [];
		for (let i = 0; i < height; i++) {
			const index = start + i;
			const item = items[index];
			if (item === undefined) {
				out.push(i === 0 && items.length === 0 ? this.#theme.style("dim", "  (none)") : "");
			} else if (index === sel && pane === this.#pane) {
				out.push(this.#theme.style("inverse", pad(`> ${segs(item).map(s => s[1]).join("")}`, width)));
			} else {
				out.push(row(this.#theme, width, [[undefined, index === sel ? "› " : "  "], ...segs(item)]));
			}
		}
		return out;
	}

	#taskSegs(task: Task, now: number, width: number): Seg[] {
		const [tokens, glyph] = GLYPH[task.status];
		const pending = this.#store.pendingDeps(task);
		const holder = task.claimed_by ?? (task.assignee ? `→${task.assignee}` : "");
		const extra =
			task.status === "claimed"
				? task.lease_until && task.lease_until < now
					? "lease expired"
					: `lease ${ago((task.lease_until ?? now) - now)}`
				: pending.length
					? `waits on ${pending.map(id => `#${id}`).join(",")}`
					: oneLine(task.result ?? "");
		return [
			[tokens, `${glyph} `],
			["muted", pad(`#${task.id}`, 6)],
			[undefined, `${pad(task.title, Math.max(16, Math.floor(width * 0.4)))} `],
			[tokens, pad(task.status, 10)],
			["accent", pad(holder, 16)],
			["dim", extra],
		];
	}

	#memberSegs(m: MemberStatus, st: SwarmStatus, now: number): Seg[] {
		const [tokens, glyph] = GLYPH[m.health];
		const info = [
			m.activity ?? "",
			m.ctx_pct == null ? "" : `ctx ${m.ctx_pct}%`,
			m.last_post ? `posted ${ago(now - m.last_post)} ago` : "",
			`seen ${ago(now - m.last_seen)} ago`,
		].filter(Boolean);
		return [
			[tokens, `${glyph} `],
			["accent", pad(`${m.handle}${st.swarm.coordinator === m.handle ? " ★" : ""}`, 18)],
			["muted", pad(m.role, 12)],
			[undefined, pad(m.model ?? "", 30)],
			[tokens, pad(m.health, 9)],
			[undefined, pad(m.task ? `#${m.task.id}` : "", 6)],
			["dim", info.join(" · ")],
		];
	}

	#postSegs(post: Post): Seg[] {
		return [
			["muted", pad(`#${post.id}`, 6)],
			["dim", `${clockTime(post.ts)} `],
			["accent", pad(post.sender, 16)],
			["muted", pad(`→ ${recipientLabel(post.recipient)}`, 16)],
			[KIND_TOKENS[post.kind], post.kind === "note" ? "" : `[${post.kind}] `],
			[undefined, oneLine(post.body)],
		];
	}

	#detailText(st: SwarmStatus, now: number): [title: string, body: string] {
		if (this.#pane === 2) {
			const post = this.#shown.posts[this.#sel[2]];
			if (!post) return ["Message", "(no posts)"];
			const from = post.sender_role ? `${post.sender} (${post.sender_role}${post.sender_model ? `, ${post.sender_model}` : ""})` : post.sender;
			const meta = [post.kind, post.task ? `task #${post.task}` : "", new Date(post.ts).toLocaleString()].filter(Boolean);
			return [`Message · #${post.id} ${from} → ${recipientLabel(post.recipient)} · ${meta.join(" · ")}`, post.body];
		}
		if (this.#pane === 0) {
			const task = this.#shown.tasks[this.#sel[0]];
			if (!task) return ["Task", "(no tasks)"];
			const deps = depIds(task);
			const meta = [
				task.status,
				task.claimed_by ? `by ${task.claimed_by}` : "",
				task.assignee ? `assigned ${task.assignee}` : "",
				task.role ? `role ${task.role}` : "",
				`attempts ${task.attempts}`,
				task.priority ? `prio ${task.priority}` : "",
				deps.length ? `deps ${deps.map(id => `#${id}`).join(",")}` : "",
			].filter(Boolean);
			const body = `${task.spec ?? "(no spec)"}${task.result ? `\n\nResult:\n${task.result}` : ""}`;
			return [`Task #${task.id} · ${task.title} · ${meta.join(" · ")}`, body];
		}
		const m = this.#shown.members[this.#sel[1]];
		if (!m) return ["Member", "(no members)"];
		const body = [
			`state ${m.state} (${m.health}) · seen ${ago(now - m.last_seen)} ago · joined ${clockTime(m.joined_at)}`,
			`activity ${m.activity ?? "-"} · context ${m.ctx_pct == null ? "-" : `${m.ctx_pct}%`} · task ${m.task ? `#${m.task.id} ${m.task.title}` : "-"}`,
			`agent ${m.agent_id ?? "-"} · pid ${m.pid ?? "-"} · session ${m.session_id ?? "-"}`,
			"",
			`Transcript: Alt+A (Agent Hub) or read history://${m.agent_id ?? m.handle}. m: message it · x: stop its current run.`,
		].join("\n");
		return [`Member ${m.handle} · ${m.role}${st.swarm.coordinator === m.handle ? " ★ coordinator" : ""} · ${m.model ?? "model ?"}`, body];
	}
}
