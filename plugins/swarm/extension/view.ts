/** Text for the swarm tools and the operator's TUI: the board overlay, the status widget, and key decoding. */
import type { ExtensionTheme } from "@oh-my-pi/pi-coding-agent";
import {
	clockTime,
	depIds,
	type FeedHead,
	type FeedPost,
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
const clamp = (n: number, min: number, max: number) => Math.max(min, Math.min(max, Math.floor(n)));

function wrap(text: string, width: number, limit?: number): string[] {
	const out: string[] = [];
	for (const paragraph of text.split("\n", limit)) {
		let rest = paragraph.trimEnd();
		while (rest.length > width) {
			let cut = rest.lastIndexOf(" ", width);
			if (cut <= 0) cut = width;
			out.push(rest.slice(0, cut));
			if (out.length === limit) return out;
			rest = rest.slice(cut).trimStart();
		}
		out.push(rest);
		if (out.length === limit) break;
	}
	return out;
}

export function recipientLabel(recipient: string): string {
	return recipient === "*" ? "all" : recipient;
}

function lease(task: Task, now: number): string {
	if (task.status !== "claimed" || task.lease_until === null) return "";
	return task.lease_until < now ? "lease expired" : `lease ${ago(task.lease_until - now)}`;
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
		task.status === "open" && pending.length ? `waits on ${pending.map(id => `#${id}`).join(",")}` : "",
		lease(task, now),
		task.attempts > 1 ? `attempt ${task.attempts}` : "",
	].filter(Boolean);
	return `#${task.id} [${task.status}${holder}] ${task.title}${bits.length ? ` (${bits.join(", ")})` : ""}`;
}

/** What a worker needs to start: the spec, what its dependencies produced, and the swarm's standing decisions. */
export function formatClaim(store: Store, task: Task, held = false): string {
	const lines = [
		held ? `You already hold #${task.id} (one task at a time): ${task.title}` : `Claimed #${task.id}: ${task.title}`,
		"",
		task.spec ?? "(no spec; the title is the assignment)",
	];
	const deps = depIds(task)
		.map(id => store.task(task.swarm, id))
		.filter(t => t !== undefined);
	if (deps.length) {
		lines.push("", "Dependency results:");
		for (const dep of deps) lines.push(`- #${dep.id} ${dep.title} (${dep.claimed_by ?? "?"}): ${dep.result ?? "(no result)"}`);
	}
	const decisions = store.decisions(task.swarm);
	if (decisions.length) {
		lines.push("", "Standing decisions (binding):", ...decisions.map(d => `- ${oneLine(d.body)} (${d.sender})`));
	}
	lines.push(
		"",
		`Your activity renews the lease. Before you end your turn: swarm_task_update(task: ${task.id}, status: done | failed | blocked | open, note: <result or reason>).`,
	);
	return lines.join("\n");
}

function memberLine(m: MemberStatus, now: number): string {
	return [
		`${m.handle} ${m.role}${m.model ? ` ${m.model}` : ""}`,
		m.task ? `${m.health}, holds #${m.task.id} (${lease(m.task, now)})` : m.health,
		m.activity ?? "",
		m.ctx_pct == null ? "" : `ctx ${m.ctx_pct}%`,
		`seen ${ago(now - m.last_seen)} ago`,
		m.last_post ? `posted ${ago(now - m.last_post)} ago` : "",
	]
		.filter(Boolean)
		.join(" · ");
}

const TERMINAL: Record<string, true> = { done: true, failed: true, cancelled: true };
const FINISHED_SHOWN = 10;

export function formatStatus(store: Store, st: SwarmStatus): string {
	const now = store.now();
	const lines = [
		`Swarm ${st.swarm.id} "${st.swarm.goal}" · coordinator ${st.swarm.coordinator ?? "none"} · ${st.posts} posts${st.closed ? " · CLOSED" : ""}`,
		`Tasks: ${TASK_STATUSES.map(s => `${st.counts[s]} ${s}`).join(" · ")}`,
	];
	if (st.stalled) lines.push("! stalled: work remains and nobody else is working (members idle, waiting, or gone)");
	for (const t of st.expired) {
		lines.push(`! lease expired: #${t.id} held by ${t.claimed_by}, ${ago(now - (t.lease_until ?? now))} ago; claimable`);
	}
	for (const t of st.stranded) {
		const dead = store.deadDeps(t).map(d => `#${d.id} (${d.status})`);
		lines.push(`! #${t.id} "${t.title}" can never run: it depends on ${dead.join(", ")}`);
	}
	const stale = st.members.filter(m => m.health === "stale");
	if (stale.length) lines.push(`! stale: ${stale.map(m => `${m.handle} (silent ${ago(now - m.last_seen)})`).join(", ")}`);
	lines.push("", "Members:", ...st.members.map(m => `- ${memberLine(m, now)}`));
	const live = st.tasks.filter(t => !TERMINAL[t.status]);
	const finished = st.tasks.filter(t => TERMINAL[t.status]);
	if (st.tasks.length) {
		lines.push("", "Tasks:");
		for (const t of [...live, ...finished.slice(-FINISHED_SHOWN)]) {
			const result = t.result && t.status !== "claimed" ? ` — ${clip(oneLine(t.result), 160)}` : "";
			lines.push(`- ${taskLine(t, now, store.pendingDeps(t))}${result}`);
		}
		if (finished.length > FINISHED_SHOWN) {
			lines.push(`(${finished.length - FINISHED_SHOWN} earlier finished tasks not shown: swarm_read(task: N) for one)`);
		}
	}
	return lines.join("\n");
}

/** The status widget under the editor while the main session is attached to a swarm. */
export function widgetLines(theme: ExtensionTheme, st: SwarmStatus, latest: Post | undefined, now: number): string[] {
	const working = st.members.filter(m => m.health === "working").length;
	const flag = st.closed ? theme.style("muted", " [closed]") : st.stalled ? theme.style("warning", " [stalled]") : "";
	const head =
		theme.style("accent strong", "⬢ Swarm ") +
		theme.style("muted", st.swarm.id) +
		flag +
		` · ${st.counts.done}/${st.tasks.length - st.counts.cancelled} tasks · ${working} working · ${st.posts} posts` +
		theme.style("dim", " · alt+s board · ") +
		theme.style("muted", clip(st.swarm.goal, 60));
	if (!latest) return [head];
	const tail =
		`  ${theme.style("accent", latest.sender)} → ${recipientLabel(latest.recipient)}: ` +
		`${clip(oneLine(latest.body), 140)} ${theme.style("dim", `· ${ago(now - latest.ts)} ago`)}`;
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
const ESC = "\\x1b\\[";
const KITTY_KEY = new RegExp(`^${ESC}(\\d+)(?::\\d*)*(?:;(\\d+)(?::(\\d))?)?u$`);
const CSI_KEY = new RegExp(`^${ESC}(?:(\\d+)(?:;\\d+(?::(\\d))?)?)?([A-DHF~])$`);

/**
 * Decode the raw input a `ctx.ui.custom` rows view receives into a key name, for both legacy sequences
 * and the kitty keyboard protocol (release events dropped). Undefined for anything the board ignores.
 */
export function keyOf(data: string): string | undefined {
	const kitty = KITTY_KEY.exec(data);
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
	const csi = CSI_KEY.exec(data);
	if (csi) {
		if (csi[2] === "3") return undefined;
		return csi[3] === "~" ? CSI_TILDE[csi[1] ?? ""] : CSI_LETTER[csi[3]];
	}
	return LEGACY[data] ?? (data.length === 1 ? data : undefined);
}

// ---------------------------------------------------------------- board

export type BoardAction =
	| { type: "close" }
	| { type: "compose"; to?: string }
	| { type: "stop"; member: Member }
	| { type: "open"; title: string; body: string };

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
const FILTERS = ["all", "alert", "report", "directive", "question", "decision", "user"] as const;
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
	decision: "accent strong",
};
/** Keep line breaks for detail, but never let a post or a goal write terminal commands. */
const terminalText = (text: string) => text.replace(/[^\S\n]/g, " ").replace(/(?!\n)[\p{Cc}\p{Bidi_Control}]/gu, "");

export class FeedView {
	#store: Store;
	#ids: string[];
	#theme: ExtensionTheme;
	#size: () => { rows: number; columns: number };
	#act: (action: BoardAction) => void;
	#posts: FeedPost[] = [];
	#capacity = 0;
	#at = 0;
	#head: FeedHead = { posts: -1, flags: -1 };
	#pausedAt: FeedHead | undefined;
	#expanded = false;
	#interesting = false;
	#new = 0;
	#offset: number | undefined;
	#lastLine = 0;

	constructor(
		store: Store,
		ids: string[],
		theme: ExtensionTheme,
		size: () => { rows: number; columns: number },
		act: (action: BoardAction) => void,
	) {
		this.#store = store;
		this.#ids = ids;
		this.#theme = theme;
		this.#size = size;
		this.#act = act;
	}

	#pageSize(): number {
		// Two content rows per compact post, with one blank row between neighbors.
		return Math.max(1, Math.floor((this.#size().rows - 2) / 3));
	}

	#live(): void {
		this.#pausedAt = undefined;
		this.#new = 0;
		this.#offset = undefined;
		this.#capacity = 0;
	}

	#move(delta: number): void {
		this.#pausedAt ??= this.#head;
		const next = this.#at + delta;
		if (next < 0 || next >= this.#posts.length) {
			const older = next < 0;
			const edge = this.#posts.at(older ? 0 : -1);
			if (!edge) return;
			const page = this.#store.feed(this.#ids, this.#pageSize(), {
				cursor: edge.cursor, newer: !older, interesting: this.#interesting, head: this.#pausedAt,
			});
			if (page.length) {
				const index = older ? page.length + next : next - this.#posts.length;
				this.#posts = page;
				this.#at = clamp(index, 0, page.length - 1);
				return;
			}
		}
		this.#at = clamp(next, 0, this.#posts.length - 1);
	}

	handleInput(data: string): void {
		const key = keyOf(data);
		if (key === "q" || (key === "esc" && this.#offset === undefined)) return this.#act({ type: "close" });
		if (key === "enter" || key === "o" || key === "esc") {
			if (this.#offset !== undefined) this.#offset = undefined;
			else if (this.#posts.length) {
				this.#pausedAt ??= this.#head;
				this.#offset = 0;
			}
			return;
		}
		if (key === "e" && this.#offset === undefined) {
			this.#expanded = !this.#expanded;
			return;
		}
		if (key === "i") {
			this.#interesting = !this.#interesting;
			this.#live();
			return;
		}
		if (key === "space" || key === "f") {
			if (this.#pausedAt !== undefined) this.#live();
			else this.#pausedAt = this.#head;
			return;
		}
		const step = this.#offset === undefined ? this.#pageSize() : Math.max(1, this.#size().rows - 3);
		let delta: number;
		switch (key) {
			case "up": case "k": delta = -1; break;
			case "down": case "j": delta = 1; break;
			case "pageup": delta = -step; break;
			case "pagedown": delta = step; break;
			case "g": case "home":
				if (this.#offset !== undefined) this.#offset = 0;
				else {
					this.#pausedAt ??= this.#head;
					this.#posts = this.#store.feed(this.#ids, step, {
						newer: true, interesting: this.#interesting, head: this.#pausedAt,
					});
					this.#at = 0;
				}
				return;
			case "G": case "end":
				if (this.#offset !== undefined) this.#offset = this.#lastLine;
				else this.#live();
				return;
			default: return;
		}
		if (this.#offset !== undefined) this.#offset = clamp(this.#offset + delta, 0, this.#lastLine);
		else this.#move(delta);
	}

	render(width: number): string[] {
		const t = this.#theme;
		const height = this.#size().rows;
		const pageSize = this.#pageSize();
		const head = this.#store.feedHead();
		const live = this.#pausedAt === undefined;
		const changed = head.flags !== this.#head.flags || (!this.#interesting && head.posts !== this.#head.posts);
		if (live && (changed || this.#capacity !== pageSize)) {
			this.#capacity = pageSize;
			this.#posts = this.#store.feed(this.#ids, pageSize, { interesting: this.#interesting, head });
			this.#at = Math.max(0, this.#posts.length - 1);
		} else if (this.#pausedAt && changed) {
			const since = this.#interesting ? this.#pausedAt.flags : this.#pausedAt.posts;
			this.#new = this.#store.feedCount(this.#ids, since, this.#interesting);
		}
		this.#head = head;
		const out = [
			row(t, width, [
				["accent strong", this.#interesting ? "★ Interesting  " : "Swarm feed  "],
				live ? ["success", "LIVE"] : ["warning", `PAUSED · ${this.#new} new`],
				["accent", this.#expanded ? "  Expanded" : ""],
				["muted", `  ${this.#ids.join(" · ") || "All swarms"}`],
			]),
			t.style("borderMuted", "─".repeat(width)),
		];
		const post = this.#posts[this.#at];
		if (!post) {
			const waiting = this.#interesting ? "  No flagged messages yet. Press i for all messages." : "  Waiting for the first message…";
			out.push(t.style("muted", clip(waiting, width)));
		} else if (this.#offset !== undefined) {
			const flag = post.flagged_by ? `★ Flagged by ${post.flagged_by}\n` : "";
			const text = `${flag}${post.swarm} · ${post.goal}\n${formatPost(post)}`;
			const lines = wrap(terminalText(text), Math.max(1, width));
			const room = Math.max(1, height - 3);
			this.#lastLine = Math.max(0, lines.length - room);
			this.#offset = Math.min(this.#offset, this.#lastLine);
			out.push(...lines.slice(this.#offset, this.#offset + room));
		} else {
			// Pack whole messages around the selection. A long preview must never push it below the footer.
			const room = Math.max(2, height - 3);
			const previews: string[][] = [];
			let used = 0;
			let start = this.#at;
			for (let i = this.#at; i >= 0; i--) {
				const lines = this.#preview(this.#posts[i], width, room);
				if (used + lines.length + 1 > room) break;
				previews[i] = lines;
				start = i;
				used += lines.length + 2;
			}
			for (let i = start; i < this.#posts.length; i++) {
				const p = this.#posts[i];
				const lines = previews[i] ?? this.#preview(p, width, room);
				if (out.length + lines.length + (i === start ? 1 : 2) > height - 1) break;
				if (i !== start) out.push("");
				const remote = p.sender.startsWith("swarm:");
				const sender = remote ? p.sender.slice(6) : `${p.swarm}/${p.sender}`;
				const recipient = (remote ? `${p.swarm}/` : "") + recipientLabel(p.recipient);
				const selected = i === this.#at;
				out.push(row(t, width, [
					["accent", selected ? "› " : "  "],
					["warning", p.flag ? "★ " : ""],
					["dim", `${clockTime(p.ts)}  `],
					[selected ? "accent strong" : "strong", oneLine(terminalText(sender))],
					["muted", ` → ${oneLine(terminalText(recipient))}  `],
					[KIND_TOKENS[p.kind] ?? "muted", p.kind],
					["dim", `${p.task ? ` · task #${p.task}` : ""} · ${oneLine(terminalText(p.goal))}`],
				]));
				for (const line of lines) {
					out.push(row(t, width, [["accent", selected ? "│ " : "  "], [undefined, line]]));
				}
			}
		}
		const help = this.#offset !== undefined
			? "↑↓ scroll · enter back · f live · q close"
			: width >= 78
				? `↑↓ select · enter read · e ${this.#expanded ? "compact" : "expand"} · i ${this.#interesting ? "all" : "interesting"} · space ${live ? "pause" : "live"} · esc close`
				: `↑↓ enter · e ${this.#expanded ? "compact" : "expand"} · i ${this.#interesting ? "all" : "★"} · f live · q`;
		while (out.length < height - 1) out.push("");
		out.length = Math.max(0, height - 1);
		out.push(t.style("muted", clip(help, width)));
		return out;
	}

	#preview(post: FeedPost, width: number, room: number): string[] {
		const body = terminalText(post.body).trim();
		if (!this.#expanded && !post.flag) return [oneLine(body)];
		const columns = Math.max(1, width - 2);
		const limit = Math.min(6, room - 1);
		const lines = wrap(body, columns, limit + 1);
		if (lines.length > limit) {
			lines.length = limit;
			lines[limit - 1] = `${lines[limit - 1].slice(0, columns - 1)}…`;
		}
		return lines;
	}
}

/** Live work first, finished work last. */
const TASK_ORDER: Record<string, number> = { claimed: 0, blocked: 1, open: 2, failed: 3, done: 4, cancelled: 5 };
const HEALTH_ORDER: Record<string, number> = { working: 0, stale: 1, waiting: 2, idle: 3, offline: 4 };

interface Shown {
	tasks: Task[];
	members: MemberStatus[];
	posts: Post[];
}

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
	/** Identity of each pane's selected row, so the selection follows it when the lists reorder. */
	#keys: (string | number | undefined)[] = [undefined, undefined, undefined];
	#follow = true;
	#detail = true;
	#filter = 0;
	#shown: Shown = { tasks: [], members: [], posts: [] };
	#status: SwarmStatus | undefined;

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

	#lists(): (Task | MemberStatus | Post)[][] {
		return [this.#shown.tasks, this.#shown.members, this.#shown.posts];
	}

	#keyAt(pane: number, index: number): string | number | undefined {
		const item = this.#lists()[pane][index];
		if (!item) return undefined;
		return "handle" in item ? item.handle : item.id;
	}

	render(width: number): string[] {
		const t = this.#theme;
		const now = this.#store.now();
		const st = this.#store.status(this.#swarm);
		this.#status = st;
		const filter = FILTERS[this.#filter];
		this.#shown = {
			tasks: [...st.tasks].sort((a, b) => TASK_ORDER[a.status] - TASK_ORDER[b.status] || a.id - b.id),
			members: [...st.members].sort((a, b) => HEALTH_ORDER[a.health] - HEALTH_ORDER[b.health]),
			posts: this.#store
				.history(this.#swarm, { limit: 500 })
				.filter(p =>
					filter === "all" ? true : filter === "user" ? p.sender_role === "operator" || p.recipient === "user" : p.kind === filter,
				),
		};
		const lists = this.#lists();
		for (let pane = 0; pane < 3; pane++) {
			const key = this.#keys[pane];
			const at = key === undefined ? -1 : lists[pane].findIndex((_item, i) => this.#keyAt(pane, i) === key);
			if (at >= 0) this.#sel[pane] = at;
			this.#sel[pane] = clamp(this.#sel[pane], 0, Math.max(0, lists[pane].length - 1));
		}
		if (this.#follow) this.#sel[2] = Math.max(0, this.#shown.posts.length - 1);

		const height = Math.max(6, this.#size().rows);
		const rules = height >= 16;
		const detail = this.#detail && height >= 20;
		const room = height - 5 - (rules ? 4 : 0) - (detail ? 2 : 0);
		const detailRows = detail ? clamp(room * 0.3, 2, 12) : 0;
		const listRows = Math.max(3, room - detailRows);
		// Tasks and roster get capped shares, posts the rest; rows posts cannot fill go back to roster, then tasks.
		const want = lists.map(list => Math.max(1, list.length));
		const rows = [Math.min(want[0], clamp(listRows * 0.3, 1, listRows)), Math.min(want[1], clamp(listRows * 0.25, 1, listRows))];
		rows.push(Math.max(1, listRows - rows[0] - rows[1]));
		for (const i of [1, 0]) {
			const give = Math.max(0, Math.min(rows[2] - want[2], want[i] - rows[i]));
			rows[i] += give;
			rows[2] -= give;
		}

		const rule = t.style("borderMuted", "─".repeat(width));
		const working = st.members.filter(m => m.health === "working").length;
		const offline = st.members.filter(m => m.health === "offline").length;
		const c = st.counts;
		const out = [
			row(t, width, [
				["accent strong", "Swarm board "],
				st.closed ? ["muted", "[closed] "] : st.stalled ? ["warning", "[stalled: nobody working] "] : [undefined, ""],
				[this.#follow ? "success" : "muted", `[follow ${this.#follow ? "on" : "off"}] `],
				["muted", `[filter ${filter}] `],
				[undefined, `"${st.swarm.goal}" `],
				["muted", `${st.swarm.id} · ${st.posts} posts · coordinator ${st.swarm.coordinator ?? "none"}`],
			]),
		];
		const section = (pane: number, summary: string, segs: (item: never) => Seg[]) => {
			if (rules) out.push(rule);
			out.push(this.#title(width, pane, rows[pane], summary), ...this.#list(width, pane, rows[pane], segs));
		};
		section(
			0,
			`${c.done} of ${st.tasks.length - c.cancelled} done · ${c.claimed} claimed · ${c.open} open` +
				(c.blocked ? ` · ${c.blocked} blocked` : "") +
				(c.failed ? ` · ${c.failed} failed` : "") +
				(st.expired.length ? ` · ${st.expired.length} lease expired` : "") +
				(st.stranded.length ? ` · ${st.stranded.length} can never run` : ""),
			(task: Task) => this.#taskSegs(task, now, width),
		);
		section(
			1,
			`${st.members.length} members · ${working} working${offline ? ` · ${offline} offline` : ""}`,
			(m: MemberStatus) => this.#memberSegs(m, st, now, width),
		);
		section(
			2,
			this.#shown.posts.length === st.posts ? `${st.posts}` : `${this.#shown.posts.length} shown of ${st.posts}`,
			(p: Post) => this.#postSegs(p, width),
		);
		if (detail) {
			const item = this.#item(now);
			out.push(rule, row(t, width, [["accent strong", item.title]]));
			const lines = wrap(item.body, Math.max(10, width - 2));
			const hidden = lines.length - detailRows;
			for (let i = 0; i < detailRows; i++) {
				if (hidden > 0 && i === detailRows - 1) {
					out.push(row(t, width, [["dim", `  … ${hidden + 1} more lines · o opens it in full`]]));
				} else {
					out.push(lines[i] === undefined ? "" : clip(`  ${lines[i]}`, width));
				}
			}
		}
		const footer =
			width >= 100
				? "tab pane · ↑↓ select · enter detail · o open in full · f follow · p filter · m message · x stop run · esc close"
				: "tab ↑↓ enter o f p m x · esc close";
		const body = out.slice(0, height - 1 - (rules ? 1 : 0));
		while (body.length < height - 1 - (rules ? 1 : 0)) body.push("");
		if (rules) body.push(rule);
		body.push(row(t, width, [["dim", footer]]));
		return body;
	}

	handleInput(data: string): void {
		const key = keyOf(data);
		if (!key) return;
		const pane = this.#pane;
		const count = this.#lists()[pane].length;
		const move = (to: number) => {
			this.#sel[pane] = clamp(to, 0, Math.max(0, count - 1));
			this.#keys[pane] = this.#keyAt(pane, this.#sel[pane]);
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
				this.#keys[2] = undefined;
				this.#follow = true;
				break;
			case "o":
				if (count > 0) this.#act({ type: "open", ...this.#item(this.#store.now()) });
				break;
			case "m": {
				const sender = pane === 2 ? this.#shown.posts[this.#sel[2]]?.sender : undefined;
				this.#act({ type: "compose", to: sender?.startsWith("swarm:") ? sender : this.#subject()?.handle });
				break;
			}
			case "x": {
				const member = this.#subject();
				if (member) this.#act({ type: "stop", member });
				break;
			}
			case "esc":
			case "q":
				this.#act({ type: "close" });
				break;
		}
	}

	/** The member the selection is about: the roster row, a task's holder, or a post's sender. */
	#subject(): MemberStatus | undefined {
		const { tasks, members, posts } = this.#shown;
		const handle =
			this.#pane === 1
				? members[this.#sel[1]]?.handle
				: this.#pane === 0
					? tasks[this.#sel[0]]?.claimed_by
					: posts[this.#sel[2]]?.sender;
		return members.find(m => m.handle === handle);
	}

	#title(width: number, pane: number, rows: number, summary: string): string {
		const count = this.#lists()[pane].length;
		return row(this.#theme, width, [
			[pane === this.#pane ? "accent strong" : "strong", PANES[pane]],
			["muted", ` · ${summary}`],
			["dim", count > rows ? ` · row ${this.#sel[pane] + 1}/${count}` : ""],
		]);
	}

	#list(width: number, pane: number, height: number, segs: (item: never) => Seg[]): string[] {
		const items = this.#lists()[pane];
		const sel = this.#sel[pane];
		const start = clamp(sel - Math.floor(height / 2), 0, Math.max(0, items.length - height));
		const out: string[] = [];
		for (let i = 0; i < height; i++) {
			const index = start + i;
			const item = items[index];
			if (item === undefined) {
				out.push(i === 0 && items.length === 0 ? this.#theme.style("dim", clip("  (none)", width)) : "");
				continue;
			}
			const cells = segs(item as never);
			if (index === sel && pane === this.#pane) {
				out.push(this.#theme.style("inverse", pad(`> ${cells.map(s => s[1]).join("")}`, width)));
			} else {
				out.push(row(this.#theme, width, [[undefined, index === sel ? "› " : "  "], ...cells]));
			}
		}
		return out;
	}

	#taskSegs(task: Task, now: number, width: number): Seg[] {
		const [tokens, glyph] = GLYPH[task.status];
		const pending = this.#store.pendingDeps(task);
		const holder = task.claimed_by ?? (task.assignee ? `→${task.assignee}` : "");
		const extra =
			lease(task, now) ||
			(task.status === "open" && this.#store.deadDeps(task).length
				? "can never run (dependency failed or cancelled)"
				: task.status === "open" && pending.length
					? `waits on ${pending.map(id => `#${id}`).join(",")}`
					: oneLine(task.result ?? ""));
		return [
			[tokens, `${glyph} `],
			["muted", pad(`#${task.id}`, 5)],
			[undefined, `${pad(task.title, clamp(width * 0.38, 12, 80))} `],
			[tokens, pad(task.status, 10)],
			["accent", pad(holder, clamp(width * 0.12, 8, 18))],
			["dim", extra],
		];
	}

	#memberSegs(m: MemberStatus, st: SwarmStatus, now: number, width: number): Seg[] {
		const [tokens, glyph] = GLYPH[m.health];
		const info = [
			m.activity ?? "",
			m.ctx_pct == null ? "" : `ctx ${m.ctx_pct}%`,
			m.last_post ? `posted ${ago(now - m.last_post)} ago` : "",
			`seen ${ago(now - m.last_seen)} ago`,
		].filter(Boolean);
		return [
			[tokens, `${glyph} `],
			["accent", pad(`${m.handle}${st.swarm.coordinator === m.handle ? " ★" : ""}`, clamp(width * 0.16, 10, 22))],
			["muted", pad(m.role, clamp(width * 0.09, 6, 12))],
			[tokens, pad(m.health, 9)],
			[undefined, pad(m.task ? `#${m.task.id}` : "", 5)],
			[undefined, pad(m.model ?? "", clamp(width * 0.2, 8, 32))],
			["dim", ` ${info.join(" · ")}`],
		];
	}

	#postSegs(post: Post, width: number): Seg[] {
		const name = clamp(width * 0.13, 8, 18);
		return [
			["muted", pad(`#${post.id}`, 6)],
			["dim", `${clockTime(post.ts)} `],
			["accent", pad(post.sender, name)],
			["muted", pad(`→ ${recipientLabel(post.recipient)}`, name)],
			[KIND_TOKENS[post.kind], post.kind === "note" ? "" : `[${post.kind}] `],
			[undefined, oneLine(post.body)],
		];
	}

	/** Title and full text of the selected row of the focused pane. */
	#item(now: number): { title: string; body: string } {
		const { tasks, members, posts } = this.#shown;
		if (this.#pane === 2) {
			const post = posts[this.#sel[2]];
			if (!post) return { title: "Message", body: "(no posts)" };
			const from = post.sender_role
				? `${post.sender} (${post.sender_role}${post.sender_model ? `, ${post.sender_model}` : ""})`
				: post.sender;
			const meta = [post.kind, post.task ? `task #${post.task}` : "", new Date(post.ts).toLocaleString()].filter(Boolean);
			return {
				title: `Message · #${post.id} ${from} → ${recipientLabel(post.recipient)} · ${meta.join(" · ")}`,
				body: post.body,
			};
		}
		if (this.#pane === 0) {
			const task = tasks[this.#sel[0]];
			if (!task) return { title: "Task", body: "(no tasks)" };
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
			return {
				title: `Task #${task.id} · ${task.title} · ${meta.join(" · ")}`,
				body: `${task.result ? `Result:\n${task.result}\n\n` : ""}Spec:\n${task.spec ?? "(none; the title is the assignment)"}`,
			};
		}
		const m = members[this.#sel[1]];
		if (!m) return { title: "Member", body: "(no members)" };
		const coordinator = this.#status?.swarm.coordinator === m.handle;
		return {
			title: `Member ${m.handle} · ${m.role}${coordinator ? " ★ coordinator" : ""} · ${m.model ?? "model ?"}`,
			body: [
				`state ${m.state} (${m.health}) · seen ${ago(now - m.last_seen)} ago · joined ${clockTime(m.joined_at)}`,
				`activity ${m.activity ?? "-"} · context ${m.ctx_pct == null ? "-" : `${m.ctx_pct}%`} · task ${m.task ? `#${m.task.id} ${m.task.title}` : "-"}`,
				`agent ${m.agent_id ?? "-"} · pid ${m.pid ?? "-"} · session ${m.session_id ?? "-"}`,
				"",
				`Transcript: Alt+A (Agent Hub), or ask an agent to read history://${m.agent_id ?? m.handle}. m: message it · x: stop its current run.`,
			].join("\n"),
		};
	}
}
