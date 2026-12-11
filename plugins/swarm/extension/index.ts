/**
 * omp swarm: a shared board (posts + task ledger) for coordinator, worker, and monitor agents that can each
 * run on a different model and provider.
 *
 * - `swarm_*` tools in every session; identity, model, and liveness come from the session, not the model.
 * - A subagent whose definition is named `swarm-*` joins its spawner's swarm on start (role = the suffix).
 * - Posts for in-process members are pushed over omp's IRC bus (wakes idle, revives parked agents); everyone
 *   else pulls with `swarm_read`, and every swarm tool result carries the caller's unread count.
 * - `before_subagent_spawn` spreads `swarm-*` spawns round-robin over their comma-listed models.
 * - Main session in a swarm: status widget, Alt+S / `/swarm` board, and composer input routed to the coordinator.
 */
import { Database } from "bun:sqlite";
import { mkdirSync } from "node:fs";
import * as os from "node:os";
import * as path from "node:path";
import type { ExtensionAPI, ExtensionContext } from "@oh-my-pi/pi-coding-agent";
// ponytail: extensions have no public API to message another agent, so this uses an internal (but exported and
// bundled) omp module; if an omp update renames it, the extension fails to load until this import is updated.
import { AgentLifecycleManager } from "@oh-my-pi/pi-coding-agent/registry/agent-lifecycle";
import { type Member, POST_KINDS, type Post, type Sender, Store, UPDATE_STATUSES } from "./store.ts";
import { type BoardAction, BoardView, formatClaim, formatPost, formatStatus, recipientLabel, taskLine, widgetLines } from "./view.ts";

const OPERATOR: Sender = { handle: "user", role: "operator" };
/** Kinds worth waking an idle role/broadcast recipient for; direct posts always wake. */
const WAKE_KINDS: Record<string, true> = { directive: true, alert: true };
const MAX_WAIT_S = 600;
const ADDRESSED = /^@(\S+)\s+([\s\S]+)$/;

let shared: Store | undefined;
function board(): Store {
	if (!shared) {
		const file = process.env.OMP_SWARM_DB || path.join(os.homedir(), ".omp", "plugin-data", "swarm", "board.db");
		mkdirSync(path.dirname(file), { recursive: true });
		shared = new Store(new Database(file));
	}
	return shared;
}

/** Spawns so far per `swarm-*` agent name, for round-robin model routing (per process/thread). */
const spawned = new Map<string, number>();

export default function swarm(pi: ExtensionAPI): void {
	const z = pi.zod;
	/** This session's membership; the row is re-read on use so role handovers apply. */
	let mine: { swarm: string; handle: string } | undefined;
	let briefed = false;
	let lastActivity = 0;
	let widgetTimer: Timer | undefined;

	const me = (): Member | undefined => (mine ? board().member(mine.swarm, mine.handle) : undefined);
	const sender = (m: Member): Sender => ({ handle: m.handle, role: m.role, model: m.model });
	const modelOf = (ctx: ExtensionContext) => (ctx.model ? `${ctx.model.provider}/${ctx.model.id}` : undefined);

	function need(): Member {
		const m = me();
		if (!m) throw new Error("Not in a swarm: call swarm_join (swarm id to join, or goal to start one).");
		return m;
	}

	function join(ctx: ExtensionContext, swarmId: string, role: string, handle?: string): Member {
		const m = board().join(swarmId, {
			handle: handle ?? ctx.agent.id,
			role,
			model: modelOf(ctx),
			agentId: ctx.agent.id,
			sessionId: ctx.sessionManager.getSessionId(),
			pid: process.pid,
		});
		mine = { swarm: m.swarm, handle: m.handle };
		// Joining from a tool call happens mid-turn, after agent_start already fired.
		if (!ctx.isIdle()) board().touch(m.swarm, m.handle, { state: "working" });
		if (ctx.agent.kind === "main") showWidget(ctx);
		return m;
	}

	function briefing(m: Member): string {
		const s = board();
		const swarm = s.swarm(m.swarm);
		const recent = s
			.history(m.swarm, { limit: 40 })
			.filter(p => p.recipient === "*" || p.recipient === `@${m.role}` || p.recipient === m.handle)
			.slice(-5);
		return [
			`You are \`${m.handle}\` (role: ${m.role}) in swarm ${m.swarm}: "${swarm?.goal}". Coordinator: ${swarm?.coordinator ?? "none yet"}.`,
			"Coordinate only through the swarm_* tools (skill://swarm). Posts addressed to you arrive as [swarm] messages; swarm_post without `to` reaches the coordinator.",
			...(recent.length ? ["", "Recent posts for you:", ...recent.map(formatPost)] : []),
		].join("\n");
	}

	/**
	 * Hand a post to in-process recipients as an omp peer (IRC) message: injected into a running session, a wake
	 * turn for an idle one, a revival for a parked one. Everyone else pulls it with `swarm_read`.
	 */
	async function push(ctx: ExtensionContext, post: Post): Promise<void> {
		const s = board();
		for (const m of s.recipients(post)) {
			const wake = post.recipient === m.handle || WAKE_KINDS[post.kind] === true;
			if (!wake || m.pid !== process.pid || !m.agent_id || m.agent_id === ctx.agent.id || m.waiting) continue;
			try {
				const session = await AgentLifecycleManager.global().ensureLive(m.agent_id);
				await session.deliverIrcMessage({
					id: crypto.randomUUID(),
					from: ctx.agent.id,
					to: m.agent_id,
					body: `[swarm ${post.swarm}] ${formatPost(post)}`,
					ts: Date.now(),
				});
				s.markDelivered(m.handle, [post.id]);
			} catch {
				// Released, killed mid-shutdown, or the worker-thread proxy failed: the post stays unread for swarm_read.
			}
		}
	}

	/** Post as the operator. A post addressed to this very session is returned undelivered for the caller to prompt. */
	async function operatorPost(ctx: ExtensionContext, swarmId: string, to: string | undefined, body: string): Promise<Post> {
		const post = board().post(swarmId, OPERATOR, { to, body, kind: "directive", origin: ctx.sessionManager.getSessionId() });
		if (post.recipient !== mine?.handle) await push(ctx, post);
		return post;
	}

	/** Run a tool body; append the caller's unread count so mail that was not pushed still surfaces. */
	async function respond(run: () => string | Promise<string>) {
		try {
			const text = await run();
			const m = me();
			const unread = m ? board().unread(m.swarm, m.handle) : 0;
			const tail = unread ? `\n\n(${unread} unread board post${unread === 1 ? "" : "s"}: swarm_read)` : "";
			return { content: [{ type: "text" as const, text: text + tail }] };
		} catch (error) {
			return { content: [{ type: "text" as const, text: error instanceof Error ? error.message : String(error) }], isError: true };
		}
	}

	function showWidget(ctx: ExtensionContext): void {
		if (ctx.mode !== "tui" || widgetTimer) return;
		let shown = "";
		let notified = Number.POSITIVE_INFINITY;
		const tick = () => {
			const m = me();
			if (!m) {
				ctx.ui.setWidget("swarm", undefined);
				if (widgetTimer) ctx.clearTimer(widgetTimer);
				widgetTimer = undefined;
				return;
			}
			const s = board();
			const recent = s.history(m.swarm, { limit: 20 });
			if (notified === Number.POSITIVE_INFINITY) notified = recent.at(-1)?.id ?? 0;
			for (const p of recent) {
				if (p.id > notified && p.recipient === "user") ctx.ui.notify(`swarm · ${p.sender} → you: ${p.body}`, "info");
			}
			notified = Math.max(notified, recent.at(-1)?.id ?? 0);
			const lines = widgetLines(ctx.ui.theme, s.status(m.swarm), recent.at(-1), s.now());
			const next = lines.join("\n");
			if (next !== shown) {
				shown = next;
				ctx.ui.setWidget("swarm", lines, { placement: "belowEditor" });
			}
		};
		tick();
		widgetTimer = ctx.setInterval(tick, 2000);
	}

	async function openBoard(ctx: ExtensionContext, swarmId: string): Promise<void> {
		const s = board();
		if (ctx.mode !== "tui") {
			pi.sendMessage({ customType: "swarm", content: formatStatus(s, s.status(swarmId)), display: true, excludeFromContext: true });
			return;
		}
		for (;;) {
			const action = await ctx.ui.custom<BoardAction>(
				(ui, theme, _keys, done) => {
					const view = new BoardView(s, swarmId, theme, () => ui.size(), done);
					const timer = ctx.setInterval(() => ui.requestRender(), 1000);
					return {
						render: (width: number) => view.render(width),
						handleInput: (data: string) => view.handleInput(data),
						dispose: () => ctx.clearTimer(timer),
					};
				},
				{ overlay: true, fullscreen: true },
			);
			if (action.type === "close") return;
			if (action.type === "compose") {
				const to = action.to ?? s.swarm(swarmId)?.coordinator ?? "all";
				const body = (await ctx.ui.input(`Message to ${to}`, "sent to the board as the operator"))?.trim();
				if (!body) continue;
				try {
					const post = await operatorPost(ctx, swarmId, to, body);
					if (post.recipient === mine?.handle) await pi.sendUserMessage(body);
				} catch (error) {
					ctx.ui.notify(error instanceof Error ? error.message : String(error), "error");
				}
			} else {
				const m = action.member;
				if (!m.agent_id || m.pid !== process.pid) {
					ctx.ui.notify(`${m.handle} runs in another omp process (pid ${m.pid ?? "?"}); stop it there.`, "warning");
				} else if (await ctx.ui.confirm(`Stop ${m.handle}?`, "Cancels its current run; the agent stays resumable.")) {
					ctx.ui.notify(
						ctx.cancelAsyncJob(m.agent_id)
							? `Stopped ${m.handle}'s run.`
							: `${m.handle} has no running job owned by this session (idle, or spawned by another agent: use Alt+A).`,
						"info",
					);
				}
			}
		}
	}

	// ------------------------------------------------------------ membership and liveness

	const restore = (ctx: ExtensionContext) => {
		const s = board();
		const restored = s.memberBySession(ctx.sessionManager.getSessionId());
		mine = restored && { swarm: restored.swarm, handle: restored.handle };
		briefed = restored !== undefined;
		if (restored) {
			s.touch(restored.swarm, restored.handle, { state: "idle" });
		} else if (ctx.agent.kind === "sub" && ctx.agent.name.startsWith("swarm-") && ctx.agent.parentId) {
			const parent = s.memberByAgent(ctx.agent.parentId, process.pid);
			if (parent) join(ctx, parent.swarm, ctx.agent.name.slice("swarm-".length));
		}
		if (mine && ctx.agent.kind === "main") showWidget(ctx);
	};
	pi.on("session_start", (_event, ctx) => restore(ctx));
	pi.on("session_switch", (_event, ctx) => restore(ctx));

	pi.on("before_agent_start", (event, ctx) => {
		const m = me();
		if (!m || briefed || event.reason !== "prompt" || ctx.agent.kind !== "sub") return;
		briefed = true;
		return { message: { customType: "swarm", content: briefing(m), display: true } };
	});

	pi.on("agent_start", (_event, ctx) => {
		if (mine) board().touch(mine.swarm, mine.handle, { state: "working", model: modelOf(ctx) });
	});
	pi.on("agent_end", (_event, ctx) => {
		if (mine) board().touch(mine.swarm, mine.handle, { state: "idle", ctxPct: ctx.getContextUsage()?.percent });
	});
	pi.on("tool_execution_start", (event, ctx) => {
		const now = Date.now();
		if (!mine || now - lastActivity < 5000) return;
		lastActivity = now;
		board().touch(mine.swarm, mine.handle, {
			state: "working",
			activity: event.intent ? `${event.toolName}: ${event.intent}` : event.toolName,
			ctxPct: ctx.getContextUsage()?.percent,
		});
	});
	pi.on("session_shutdown", () => {
		const m = me();
		if (m && m.state !== "left") board().touch(m.swarm, m.handle, { state: "offline" });
	});

	// ------------------------------------------------------------ model routing

	pi.on("before_subagent_spawn", event => {
		if (!event.agent.startsWith("swarm-") || event.patterns.length < 2) return;
		const n = spawned.get(event.agent) ?? 0;
		spawned.set(event.agent, n + 1);
		const k = n % event.patterns.length;
		return {
			model: [...event.patterns.slice(k), ...event.patterns.slice(0, k)],
			note: `swarm round-robin ${k + 1}/${event.patterns.length}`,
		};
	});

	// ------------------------------------------------------------ operator input: swarm mode

	pi.on("input", async (event, ctx) => {
		const m = me();
		if (!m || ctx.agent.kind !== "main" || event.source !== "interactive") return;
		const text = event.text.trim();
		if (!text || /^[/!$]/.test(text)) return;
		const addressed = ADDRESSED.exec(text);
		if (addressed?.[1].toLowerCase() === "main") return { text: addressed[2] };
		try {
			const post = await operatorPost(ctx, m.swarm, addressed?.[1], addressed?.[2] ?? text);
			// This session is the coordinator (or was addressed): the prompt proceeds; the board keeps a copy.
			if (post.recipient === m.handle) return addressed ? { text: addressed[2] } : undefined;
			pi.sendMessage({
				customType: "swarm",
				content: `→ ${recipientLabel(post.recipient)} (board #${post.id}): ${post.body}`,
				display: true,
				excludeFromContext: true,
			});
		} catch (error) {
			ctx.ui.notify(error instanceof Error ? error.message : String(error), "error");
			ctx.ui.setEditorText(event.text);
		}
		return { handled: true };
	});

	// ------------------------------------------------------------ operator commands

	pi.registerShortcut("alt+s", {
		description: "Open the swarm board",
		handler: async ctx => {
			if (mine) await openBoard(ctx, mine.swarm);
			else ctx.ui.notify("No swarm attached: /swarm start <goal> or /swarm attach <id> (/swarm list).", "info");
		},
	});

	const SUBCOMMANDS = ["board", "start", "attach", "post", "status", "list", "detach"];
	pi.registerCommand("swarm", {
		description: "Swarm board: /swarm [board | start <goal> | attach <id> | post [@to] <text> | status | list | detach]",
		getArgumentCompletions: prefix =>
			SUBCOMMANDS.filter(c => c.startsWith(prefix)).map(c => ({ value: `${c} `, label: c })),
		handler: async (args, ctx) => {
			const s = board();
			const trimmed = args.trim();
			const sub = trimmed.split(/\s+/, 1)[0] || "board";
			const arg = trimmed.slice(sub.length).trim();
			const show = (content: string) => pi.sendMessage({ customType: "swarm", content, display: true, excludeFromContext: true });
			const m = me();
			switch (sub) {
				case "start": {
					if (!arg) return ctx.ui.notify("Usage: /swarm start <goal>", "warning");
					const created = s.createSwarm(arg, ctx.cwd);
					join(ctx, created.id, "coordinator");
					await pi.sendUserMessage(
						`You are the coordinator of swarm ${created.id}. Goal: ${arg}\n\nFollow skill://swarm: break the goal into board tasks, spawn swarm-worker agents (and a swarm-monitor for long runs), keep the board current, and report to me when the goal is met or you need a decision.`,
					);
					return;
				}
				case "attach": {
					if (!s.swarm(arg)) return ctx.ui.notify(`Unknown swarm "${arg}" (/swarm list).`, "warning");
					join(ctx, arg, "lead");
					return openBoard(ctx, arg);
				}
				case "list": {
					const rows = s
						.swarms(ctx.cwd)
						.map(w => `${w.id} · ${new Date(w.created_at).toLocaleString()} · coordinator ${w.coordinator ?? "-"} · ${s.postCount(w.id)} posts · "${w.goal}"`);
					return show(rows.length ? rows.join("\n") : "No swarms for this project yet: /swarm start <goal>.");
				}
				case "board":
				case "status":
				case "post":
				case "detach": {
					if (!m) return ctx.ui.notify("No swarm attached: /swarm start <goal> or /swarm attach <id> (/swarm list).", "info");
					if (sub === "board") return openBoard(ctx, m.swarm);
					if (sub === "status") return show(formatStatus(s, s.status(m.swarm)));
					if (sub === "detach") {
						s.touch(m.swarm, m.handle, { state: "left" });
						mine = undefined;
						return ctx.ui.notify(`Detached from ${m.swarm}; its agents keep running. /swarm attach ${m.swarm} to return.`, "info");
					}
					if (!arg) return ctx.ui.notify("Usage: /swarm post [@to] <text>", "warning");
					const addressed = ADDRESSED.exec(arg);
					try {
						const post = await operatorPost(ctx, m.swarm, addressed?.[1], addressed?.[2] ?? arg);
						if (post.recipient === m.handle) await pi.sendUserMessage(post.body);
						else ctx.ui.notify(`Posted #${post.id} → ${recipientLabel(post.recipient)}`, "info");
					} catch (error) {
						ctx.ui.notify(error instanceof Error ? error.message : String(error), "error");
					}
					return;
				}
				default:
					return ctx.ui.notify(`Unknown subcommand "${sub}". ${SUBCOMMANDS.join(" | ")}`, "warning");
			}
		},
	});

	// ------------------------------------------------------------ agent tools

	pi.registerTool({
		name: "swarm_join",
		label: "Swarm join",
		description:
			"Start a swarm (pass `goal`; you become its coordinator) or join one by id (`swarm`; role defaults to worker). swarm-* subagents of a member join automatically, so they rarely need this.",
		approval: "read",
		parameters: z.object({
			swarm: z.string().describe("Id of the swarm to join, e.g. s-1a2b3c").optional(),
			goal: z.string().describe("Goal of a new swarm (omit `swarm`)").optional(),
			role: z.string().describe("coordinator | worker | monitor | lead, or another role name").optional(),
			handle: z.string().describe("Your board name; defaults to your agent id").optional(),
		}),
		execute: (_id, params, _signal, _update, ctx) =>
			respond(() => {
				if (!params.swarm && !params.goal) throw new Error("Pass `swarm` (id) to join, or `goal` to start a swarm.");
				const swarmId = params.swarm ?? board().createSwarm(params.goal!, ctx.cwd).id;
				const m = join(ctx, swarmId, params.role ?? (params.swarm ? "worker" : "coordinator"), params.handle);
				briefed = true;
				return `${briefing(m)}\n\n${formatStatus(board(), board().status(swarmId))}`;
			}),
	});

	pi.registerTool({
		name: "swarm_post",
		label: "Swarm post",
		description:
			"Post to the swarm board. `to`: a member handle, @role (e.g. @worker), all, coordinator, or user (the human operator); omitted = the coordinator (the coordinator's own posts default to all). Direct posts, directives, and alerts wake in-process recipients.",
		approval: "read",
		parameters: z.object({
			body: z.string().describe("Message text"),
			to: z.string().describe("Recipient: handle | @role | all | coordinator | user").optional(),
			kind: z.enum(POST_KINDS).describe("note (default) | directive | report | question | alert").optional(),
			task: z.number().int().describe("Task id this post is about").optional(),
		}),
		execute: (_id, params, _signal, _update, ctx) =>
			respond(async () => {
				const m = need();
				const post = board().post(m.swarm, sender(m), { ...params, origin: ctx.sessionManager.getSessionId() });
				await push(ctx, post);
				return `Posted #${post.id} → ${recipientLabel(post.recipient)}.`;
			}),
	});

	pi.registerTool({
		name: "swarm_read",
		label: "Swarm read",
		description:
			"Read your unread board posts (marks them read). `wait` blocks up to that many seconds for new mail (max 600; monitors and idle members). `all` or `task` shows recent board history instead.",
		approval: "read",
		parameters: z.object({
			wait: z.number().int().min(0).describe("Seconds to wait for new mail when the inbox is empty").optional(),
			all: z.boolean().describe("Recent posts of the whole board (no read marking)").optional(),
			task: z.number().int().describe("Posts about one task").optional(),
			limit: z.number().int().min(1).describe("Max posts (default 20; history 30)").optional(),
		}),
		execute: (_id, params, signal) =>
			respond(async () => {
				const m = need();
				const s = board();
				if (params.all || params.task !== undefined) {
					const posts = s.history(m.swarm, { limit: params.limit ?? 30, task: params.task });
					return posts.length ? posts.map(formatPost).join("\n\n") : "No posts.";
				}
				let posts = s.inbox(m.swarm, m.handle, params.limit ?? 20);
				const wait = Math.min(params.wait ?? 0, MAX_WAIT_S);
				if (!posts.length && wait > 0) {
					s.touch(m.swarm, m.handle, { waiting: true });
					try {
						for (let waited = 1; !posts.length && waited <= wait && !signal?.aborted; waited++) {
							await Bun.sleep(1000);
							if (waited % 30 === 0) s.touch(m.swarm, m.handle, { waiting: true });
							posts = s.inbox(m.swarm, m.handle, params.limit ?? 20);
						}
					} finally {
						s.touch(m.swarm, m.handle, { waiting: false });
					}
				}
				s.markDelivered(m.handle, posts.map(p => p.id));
				if (posts.length) return posts.map(formatPost).join("\n\n");
				return wait ? `No mail within ${wait}s.` : "Inbox empty.";
			}),
	});

	pi.registerTool({
		name: "swarm_status",
		label: "Swarm status",
		description:
			"Swarm overview: members (role, model, health: working/waiting/idle/stale/offline, current task, activity, context use), task ledger, and flags for stalls, stale members, and expired leases.",
		approval: "read",
		parameters: z.object({}),
		execute: () =>
			respond(() => {
				const s = board();
				return formatStatus(s, s.status(need().swarm));
			}),
	});

	pi.registerTool({
		name: "swarm_tasks_add",
		label: "Swarm add tasks",
		description:
			"Add tasks to the board's ledger. `deps` lists task ids or `key`s of earlier items in the same call; a task is claimable once its deps are done. `assignee` pins it to one handle, `role` to one role.",
		approval: "read",
		parameters: z.object({
			tasks: z.array(
				z.object({
					title: z.string().describe("Short imperative title"),
					spec: z.string().describe("Self-contained assignment: files, constraints, acceptance").optional(),
					key: z.string().describe("Batch-local name for deps").optional(),
					deps: z.array(z.union([z.number(), z.string()])).describe("Task ids or earlier keys").optional(),
					role: z.string().describe("Only this role may claim").optional(),
					assignee: z.string().describe("Only this handle may claim").optional(),
					priority: z.number().int().describe("Higher is claimed first (default 0)").optional(),
				}),
			),
		}),
		execute: (_id, params) =>
			respond(() => {
				const m = need();
				const s = board();
				const tasks = s.addTasks(m.swarm, sender(m), params.tasks);
				return `Added ${tasks.length} task(s):\n${tasks.map(t => taskLine(t, s.now(), s.pendingDeps(t))).join("\n")}`;
			}),
	});

	pi.registerTool({
		name: "swarm_claim",
		label: "Swarm claim",
		description:
			"Claim task `task`, or the best claimable task (highest priority, deps done, role/assignee matching). Returns its spec and its dependencies' results. Your activity keeps the lease alive; a lapsed lease lets others reclaim it.",
		approval: "read",
		parameters: z.object({
			task: z.number().int().describe("Task id; omit for the next claimable task").optional(),
		}),
		execute: (_id, params, _signal, _update, ctx) =>
			respond(async () => {
				const m = need();
				const s = board();
				const result = s.claim(m.swarm, sender(m), params.task);
				if (result.reclaimed) await push(ctx, result.reclaimed);
				return result.task ? formatClaim(s, result.task) : `Nothing claimed: ${result.reason}`;
			}),
	});

	pi.registerTool({
		name: "swarm_task_update",
		label: "Swarm task update",
		description:
			"Finish or hand back a task you hold: done | failed | blocked | open (release) | cancelled, with `note` as the result or reason. The coordinator is notified. Coordinators may update any task.",
		approval: "read",
		parameters: z.object({
			task: z.number().int().describe("Task id"),
			status: z.enum(UPDATE_STATUSES).describe("done | failed | blocked | open | cancelled"),
			note: z.string().describe("Result summary, or why it failed / is blocked").optional(),
		}),
		execute: (_id, params, _signal, _update, ctx) =>
			respond(async () => {
				const m = need();
				const { task, report } = board().updateTask(m.swarm, sender(m), params.task, params.status, params.note);
				if (report) await push(ctx, report);
				return `#${task.id} is now ${task.status}.${report ? ` Reported to ${recipientLabel(report.recipient)}.` : ""}`;
			}),
	});
}
