/**
 * omp swarm: a shared board (posts + task ledger) for coordinator, worker, verifier, and monitor agents that
 * can each run on a different model and provider.
 *
 * - `swarm_*` tools in every session; identity, model, and liveness come from the session, not the model.
 * - A subagent whose definition is named `swarm-*` joins its spawner's swarm on start (role = the suffix).
 * - Posts for members in this omp process are pushed into their sessions as omp peer messages (wakes idle,
 *   revives parked agents); everyone else pulls with `swarm_read`, and every swarm tool result carries the
 *   caller's unread count.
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
import { type Member, POST_KINDS, type Post, type Sender, Store, type Swarm, type TaskUpdate, UPDATE_STATUSES } from "./store.ts";
import { type BoardAction, BoardView, FeedView, formatClaim, formatPost, formatStatus, recipientLabel, taskLine, widgetLines } from "./view.ts";

const OPERATOR: Sender = { handle: "user", role: "operator" };
/** Kinds worth waking an idle role/broadcast recipient for; direct posts always wake. */
const WAKE_KINDS: Record<string, true> = { directive: true, alert: true };
const MAX_WAIT_S = 600;
const HEARTBEAT_MS = 60_000;
const STALL_CHECK_MS = 30_000;
/** How long a swarm may sit stalled before the board alerts its coordinator. */
const STALL_GRACE_MS = 90_000;
/** Worker context use (percent) from which it should hand over to a fresh worker instead of claiming again. */
const CONTEXT_HANDOVER_PCT = 50;
const ADDRESSED = /^@(\S+)\s+([\s\S]+)$/;
const NO_SWARM = "No swarm attached: /swarm start <goal> or /swarm attach <id> (/swarm list).";

interface Delivery {
	handle: string;
	outcome: "injected" | "woken" | "queued";
	/** Why a post was only queued (the member reads it with `swarm_read`). */
	why?: string;
}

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

const errorText = (error: unknown) => (error instanceof Error ? error.message : String(error));

/** Resolves after `ms`, or at once when `signal` aborts. */
function sleep(ms: number, signal: AbortSignal | undefined): Promise<void> {
	const { promise, resolve } = Promise.withResolvers<void>();
	const done = () => {
		clearTimeout(timer);
		signal?.removeEventListener("abort", done);
		resolve();
	};
	const timer = setTimeout(done, ms);
	signal?.addEventListener("abort", done, { once: true });
	return promise;
}

function postTarget(source: string, post: Post): string {
	const prefix = post.swarm === source ? "" : `swarm:${post.swarm}/`;
	return prefix + recipientLabel(post.recipient);
}

function describe(deliveries: Delivery[]): string {
	if (deliveries.length === 0) return "";
	return deliveries
		.map(d => (d.outcome === "queued" ? `${d.handle} queued${d.why ? ` (${d.why})` : ""}` : `${d.handle} ${d.outcome}`))
		.join(", ");
}

export default function swarm(pi: ExtensionAPI): void {
	const z = pi.zod;
	/** This session's membership; the row is re-read on use so role handovers apply. */
	let mine: { swarm: string; handle: string } | undefined;
	let briefed = false;
	let lastActivity = 0;
	let widgetTimer: Timer | undefined;
	let heartbeat: Timer | undefined;
	let watchdog: Timer | undefined;

	const me = (): Member | undefined => (mine ? board().member(mine.swarm, mine.handle) : undefined);
	const sender = (m: Member): Sender => ({ handle: m.handle, role: m.role, model: m.model });
	const modelOf = (ctx: ExtensionContext) => (ctx.model ? `${ctx.model.provider}/${ctx.model.id}` : undefined);
	const identity = (ctx: ExtensionContext) => ({
		agentId: ctx.agent.id,
		sessionId: ctx.sessionManager.getSessionId(),
		pid: process.pid,
		model: modelOf(ctx),
	});

	function need(): Member {
		const m = me();
		if (!m) throw new Error("Not in a swarm: call swarm_join (swarm id to join, or goal to start one).");
		return m;
	}

	function join(ctx: ExtensionContext, swarmId: string, role: string): Member {
		const previous = me();
		const m = board().join(swarmId, { handle: ctx.agent.id, role, ...identity(ctx) });
		if (previous && previous.swarm !== m.swarm) board().touch(previous.swarm, previous.handle, { state: "left" });
		mine = { swarm: m.swarm, handle: m.handle };
		// Joining from a tool call happens mid-turn, after agent_start already fired.
		if (!ctx.isIdle()) board().touch(m.swarm, m.handle, { state: "working" });
		if (ctx.agent.kind === "main") attachMain(ctx);
		return m;
	}

	/**
	 * The role this session may take in `swarm`. Coordination changes hands only to a `swarm-coordinator`
	 * agent, back to the session that already holds it, or to the operator's main session when the coordinator
	 * is gone: a worker cannot promote itself.
	 */
	function allowedRole(ctx: ExtensionContext, swarm: Swarm, asked: string | undefined): string {
		const own = ctx.agent.name.startsWith("swarm-") ? ctx.agent.name.slice("swarm-".length) : undefined;
		const role = (asked ?? own ?? "worker").trim().replace(/^@/, "").toLowerCase();
		if (role === "lead") {
			if (ctx.agent.kind !== "main") throw new Error("Only the operator's main session can be a lead.");
			return role;
		}
		if (role !== "coordinator" || own === "coordinator") return role;
		const current = swarm.coordinator ? board().member(swarm.id, swarm.coordinator) : undefined;
		const vacant = !current || current.state === "offline" || current.state === "left";
		const isMe = current?.session_id === ctx.sessionManager.getSessionId();
		if (isMe || (ctx.agent.kind === "main" && vacant)) return role;
		throw new Error(
			`Swarm ${swarm.id} is coordinated by ${swarm.coordinator}. Join as a worker; only a swarm-coordinator agent, or the main session once the coordinator is gone, can take over.`,
		);
	}

	function briefing(m: Member): string {
		const s = board();
		const swarm = s.swarm(m.swarm);
		const decisions = s.decisions(m.swarm);
		const recent = s
			.history(m.swarm, { limit: 40 })
			.filter(p => p.kind !== "decision" && (p.recipient === "*" || p.recipient === `@${m.role}` || p.recipient === m.handle))
			.slice(-5);
		return [
			`You are \`${m.handle}\` (role: ${m.role}) in swarm ${m.swarm}: "${swarm?.goal}". Coordinator: ${swarm?.coordinator ?? "none yet"}.`,
			"Coordinate only through the swarm_* tools (skill://swarm). Posts addressed to you arrive as [swarm] messages; swarm_post without `to` reaches the coordinator.",
			...(decisions.length ? ["", "Standing decisions (binding):", ...decisions.map(d => `- ${d.body} (${d.sender})`)] : []),
			...(recent.length ? ["", "Recent posts for you:", ...recent.map(formatPost)] : []),
		].join("\n");
	}

	/**
	 * Hand a post to its recipients in this omp process as omp peer (IRC) messages: injected into a running
	 * session, a wake turn for an idle one, a revival for a parked one. Urgent posts (direct, directive, alert)
	 * always go out; others only reach members that are mid-turn. Everything else waits for `swarm_read`.
	 */
	async function push(ctx: ExtensionContext, post: Post): Promise<Delivery[]> {
		const s = board();
		const here = ctx.sessionManager.getSessionId();
		const out: Delivery[] = [];
		for (const m of s.recipients(post)) {
			if (m.session_id === here) continue;
			const urgent = post.recipient === m.handle || WAKE_KINDS[post.kind] === true;
			const why =
				m.pid !== process.pid || !m.agent_id
					? m.state === "offline"
						? "is offline; it reads the board if it comes back"
						: `runs in another omp process (pid ${m.pid ?? "?"}); it reads the board on its next swarm call`
					: m.waiting
						? "is reading its inbox"
						: !urgent && m.state !== "working"
							? "not urgent; read on its next turn"
							: undefined;
			if (why !== undefined) {
				out.push({ handle: m.handle, outcome: "queued", why });
				continue;
			}
			// Claimed before delivery so a concurrent swarm_read cannot hand the same post over twice.
			if (!m.agent_id || !s.claimDelivery(m.handle, post.id)) continue;
			try {
				const session = await AgentLifecycleManager.global().ensureLive(m.agent_id);
				if (session.sessionManager.getSessionId() !== m.session_id) {
					throw new Error(`agent id ${m.agent_id} now belongs to another session`);
				}
				const outcome = await session.deliverIrcMessage({
					id: crypto.randomUUID(),
					from: ctx.agent.id,
					to: m.agent_id,
					body: `[swarm ${post.swarm}] ${formatPost(post)}`,
					ts: Date.now(),
					// Remote replies belong on the board, not in an automatic relay of the recipient's closing message.
					...(post.recipient === m.handle && !post.sender.startsWith("swarm:") ? {} : { broadcast: true }),
				});
				out.push({ handle: m.handle, outcome });
			} catch (error) {
				s.releaseDelivery(m.handle, post.id);
				out.push({ handle: m.handle, outcome: "queued", why: errorText(error) });
			}
		}
		return out;
	}

	async function pushAll(ctx: ExtensionContext, posts: (Post | undefined)[]): Promise<Delivery[]> {
		const out: Delivery[] = [];
		for (const post of posts) if (post) out.push(...(await push(ctx, post)));
		return out;
	}

	/** Post as the operator. A post addressed to this very session is not pushed: the caller prompts it. */
	async function operatorPost(ctx: ExtensionContext, swarmId: string, to: string | undefined, body: string) {
		const post = board().post(swarmId, OPERATOR, { to, body, kind: "directive", origin: ctx.sessionManager.getSessionId() });
		const self = post.swarm === mine?.swarm && post.recipient === mine.handle;
		return { post, self, label: postTarget(swarmId, post), deliveries: self ? [] : await push(ctx, post) };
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
			return { content: [{ type: "text" as const, text: errorText(error) }], isError: true };
		}
	}

	function showWidget(ctx: ExtensionContext): void {
		if (ctx.mode !== "tui" || widgetTimer) return;
		let shown = "";
		let notified = Number.POSITIVE_INFINITY;
		const tick = () => {
			const m = me();
			if (!m || m.state === "left") {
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

	/**
	 * Alert the coordinator when the swarm sits stalled: staffed, work left, nobody working. Runs in main
	 * sessions, whose timers keep ticking when every agent is idle, and reports each stalled state once.
	 */
	function watchStalls(ctx: ExtensionContext): void {
		if (watchdog) return;
		let since: number | undefined;
		let reported = "";
		watchdog = ctx.setInterval(() => {
			const m = me();
			if (!m || m.state === "left") {
				if (watchdog) ctx.clearTimer(watchdog);
				watchdog = undefined;
				return;
			}
			const s = board();
			const st = s.status(m.swarm);
			const staffed = st.members.some(x => x.role !== "coordinator" && x.role !== "lead" && x.role !== "monitor");
			if (!st.stalled || !staffed) {
				since = undefined;
				return;
			}
			since ??= Date.now();
			const state = st.tasks.map(t => `${t.id}:${t.status}:${t.claimed_by ?? ""}`).join(",");
			if (Date.now() - since < STALL_GRACE_MS || state === reported) return;
			reported = state;
			const c = st.counts;
			const post = s.alert(
				m.swarm,
				`Stalled: work remains (${c.open} open, ${c.claimed} claimed, ${c.blocked} blocked) and no member has been working for ${Math.round((Date.now() - since) / 1000)}s. Check swarm_status, then wake or re-staff workers, reopen or re-add tasks, or swarm_close.`,
			);
			// push() skips this session; when it is the coordinator, wake its own agent instead.
			if (post.recipient === m.handle && s.claimDelivery(m.handle, post.id)) {
				pi.sendMessage(
					{ customType: "swarm", content: `[swarm ${post.swarm}] ${formatPost(post)}`, display: true },
					{ triggerTurn: true },
				);
			}
			void push(ctx, post);
		}, STALL_CHECK_MS);
	}

	function attachMain(ctx: ExtensionContext): void {
		showWidget(ctx);
		watchStalls(ctx);
	}

	async function stopMember(ctx: ExtensionContext, m: Member): Promise<void> {
		if (!m.agent_id || m.pid !== process.pid) {
			ctx.ui.notify(`${m.handle} runs in another omp process (pid ${m.pid ?? "?"}); stop it there.`, "warning");
			return;
		}
		if (m.state !== "working") {
			ctx.ui.notify(`${m.handle} is ${m.state}: there is no run to stop.`, "info");
			return;
		}
		if (!(await ctx.ui.confirm(`Stop ${m.handle}?`, "Cancels its current run; the agent stays resumable."))) return;
		try {
			// Its first run is a task job of this session; later (woken) turns are not, so abort the session itself.
			if (!ctx.cancelAsyncJob(m.agent_id)) {
				const session = await AgentLifecycleManager.global().ensureLive(m.agent_id);
				if (session.sessionManager.getSessionId() !== m.session_id) throw new Error("its agent id now belongs to another session");
				await session.abort({ reason: "stopped from the swarm board" });
			}
			ctx.ui.notify(`Stopped ${m.handle}'s run.`, "info");
		} catch (error) {
			ctx.ui.notify(`Could not stop ${m.handle}: ${errorText(error)}. Use Alt+A (Agent Hub).`, "error");
		}
	}

	function overlay(ctx: ExtensionContext, target: string | string[]) {
		return ctx.ui.custom<BoardAction>(
			(ui, theme, _keys, done) => {
				const view = Array.isArray(target)
					? new FeedView(board(), target, theme, () => ui.size(), done)
					: new BoardView(board(), target, theme, () => ui.size(), done);
				const timer = ctx.setInterval(() => ui.requestRender(), 1000);
				return {
					render: (width: number) => view.render(width),
					handleInput: (data: string) => view.handleInput(data),
					dispose: () => ctx.clearTimer(timer),
				};
			},
			{ overlay: true, fullscreen: true },
		);
	}

	async function openBoard(ctx: ExtensionContext, swarmId: string): Promise<void> {
		const s = board();
		if (ctx.mode !== "tui") {
			pi.sendMessage({ customType: "swarm", content: formatStatus(s, s.status(swarmId)), display: true, excludeFromContext: true });
			return;
		}
		for (;;) {
			const action = await overlay(ctx, swarmId);
			if (action.type === "close") return;
			if (action.type === "open") {
				await ctx.ui.editor(action.title, action.body);
			} else if (action.type === "stop") {
				await stopMember(ctx, action.member);
			} else {
				const to = action.to ?? s.swarm(swarmId)?.coordinator ?? "all";
				const body = (await ctx.ui.input(`Message to ${to}`, "sent to the board as the operator"))?.trim();
				if (!body) continue;
				try {
					const { post, self, label, deliveries } = await operatorPost(ctx, swarmId, to, body);
					if (self) await pi.sendUserMessage(body);
					else ctx.ui.notify(`Posted #${post.id} → ${label}: ${describe(deliveries) || "on the board"}`, "info");
				} catch (error) {
					ctx.ui.notify(errorText(error), "error");
				}
			}
		}
	}

	// ------------------------------------------------------------ membership and liveness

	/**
	 * Bind this session to its membership. `carry`: the conversation continues under a new session id (fork,
	 * branch), so the membership moves with it; otherwise a membership the session left behind goes offline,
	 * which stops posts and auto-joins from reaching whatever session now has the same agent id.
	 */
	const restore = (ctx: ExtensionContext, carry = false) => {
		const s = board();
		const here = identity(ctx);
		const previous = me();
		let current = s.memberBySession(here.sessionId);
		if (previous && previous.state !== "left" && previous.session_id !== here.sessionId && !current) {
			if (carry) current = previous;
			else s.touch(previous.swarm, previous.handle, { state: "offline" });
		}
		if (current) {
			s.rebind(current.swarm, current.handle, here);
			mine = { swarm: current.swarm, handle: current.handle };
			briefed = true;
		} else {
			mine = undefined;
			briefed = false;
			if (ctx.agent.kind === "sub" && ctx.agent.name.startsWith("swarm-") && ctx.agent.parentId) {
				const parent = s.memberByAgent(ctx.agent.parentId, process.pid);
				const swarm = parent && s.swarm(parent.swarm);
				if (swarm && !swarm.ended_at) join(ctx, swarm.id, allowedRole(ctx, swarm, undefined));
			}
		}
		if (mine && ctx.agent.kind === "main") attachMain(ctx);
	};
	pi.on("session_start", (_event, ctx) => restore(ctx));
	pi.on("session_switch", (event, ctx) => restore(ctx, event.reason === "fork"));
	pi.on("session_branch", (_event, ctx) => restore(ctx, true));

	pi.on("before_agent_start", (event, ctx) => {
		const m = me();
		if (!m || briefed || event.reason !== "prompt" || ctx.agent.kind !== "sub") return;
		briefed = true;
		return { message: { customType: "swarm", content: briefing(m), display: true } };
	});

	pi.on("agent_start", (_event, ctx) => {
		if (!mine) return;
		board().touch(mine.swarm, mine.handle, { state: "working", model: modelOf(ctx) });
		// One long tool call (a build, a test run) must not look like silence: keep the lease alive while the turn runs.
		heartbeat ??= ctx.setInterval(() => {
			if (mine) board().touch(mine.swarm, mine.handle);
		}, HEARTBEAT_MS);
	});
	pi.on("agent_end", (_event, ctx) => {
		if (heartbeat) ctx.clearTimer(heartbeat);
		heartbeat = undefined;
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
		const s = board();
		const addressed = ADDRESSED.exec(text);
		if (addressed?.[1].toLowerCase() === "main") return { text: addressed[2] };
		// Never let a failed remote address fall through to a local prompt. Ordinary file mentions stay local.
		const remote = /^@swarm:/i.test(text);
		if (remote && (!addressed || event.images?.length)) {
			ctx.ui.notify("Use @swarm:<id> <text> without images. Nothing was sent.", "warning");
			ctx.ui.setEditorText(event.text);
			return { handled: true };
		}
		const local = !remote && addressed && s.resolveRecipient(m.swarm, `@${addressed[1]}`);
		const to = addressed && (remote || local) ? `@${addressed[1]}` : undefined;
		const body = to && addressed ? addressed[2] : text;
		if (event.images?.length && (local || s.swarm(m.swarm)?.coordinator) !== m.handle) {
			ctx.ui.notify("Images cannot be posted to the swarm board: this message went to the main agent only.", "warning");
			return;
		}
		try {
			const { post, self, label, deliveries } = await operatorPost(ctx, m.swarm, to, body);
			// This session is the recipient: the prompt proceeds, and the board keeps a copy.
			if (self) return to ? { text: body } : undefined;
			pi.sendMessage({
				customType: "swarm",
				content: `→ ${label} (board #${post.id}; ${describe(deliveries) || "on the board"}): ${post.body}`,
				display: true,
				// A coordinating main agent must know what the operator told its workers behind its back.
				excludeFromContext: m.role !== "coordinator",
			});
		} catch (error) {
			ctx.ui.notify(errorText(error), "error");
			ctx.ui.setEditorText(event.text);
		}
		return { handled: true };
	});

	// ------------------------------------------------------------ operator commands

	pi.registerShortcut("alt+s", {
		description: "Open the swarm board",
		handler: async ctx => {
			if (mine) await openBoard(ctx, mine.swarm);
			else ctx.ui.notify(NO_SWARM, "info");
		},
	});

	const SUBCOMMANDS = ["board", "feed", "start", "plan", "attach", "post", "status", "list", "link", "unlink", "close", "detach"];
	pi.registerCommand("swarm", {
		description:
			"Swarm board: /swarm [board | feed [all|here|linked|<ids>] | start <goal> | plan <goal> | attach <id> | post [@to] <text> | status | list | link <id> | unlink <id> | close [summary] | detach]",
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
				case "feed": {
					if (ctx.mode !== "tui" || ctx.agent.kind !== "main") {
						return ctx.ui.notify("The live feed requires an interactive main session.", "warning");
					}
					let ids: string[] = [];
					if (arg === "here" || arg === "linked") {
						if (!m) return ctx.ui.notify("Not attached. Use /swarm feed or /swarm feed <id>.", "warning");
						ids.push(m.swarm);
						if (arg === "linked") ids.push(...s.linked(m.swarm).map(peer => peer.id));
					} else if (arg && arg !== "all") {
						ids = [...new Set(arg.split(/\s+/))];
						const unknown = ids.find(id => !s.swarm(id));
						if (unknown) return ctx.ui.notify(`Unknown swarm "${unknown}" (/swarm list).`, "warning");
					}
					await overlay(ctx, ids);
					return;
				}
				case "start":
				case "plan": {
					if (!arg) return ctx.ui.notify(`Usage: /swarm ${sub} <goal>`, "warning");
					const created = s.createSwarm(arg, ctx.cwd);
					join(ctx, created.id, "coordinator");
					const next =
						sub === "plan"
							? 'Plan only: add the tasks with swarm_tasks_add (specs, deps, file ownership), then post the plan to me with swarm_post(to: "user", kind: "question") and stop. Spawn no agents until I approve.'
							: "Break the goal into board tasks, spawn swarm-worker agents (plus a swarm-verifier and, for long runs, a swarm-monitor), keep the board current, and close the swarm with swarm_close when the goal is met or you need a decision from me.";
					await pi.sendUserMessage(`You are the coordinator of swarm ${created.id}. Goal: ${arg}\n\nFollow skill://swarm. ${next}`);
					return;
				}
				case "attach": {
					const swarm = s.swarm(arg);
					if (!swarm) return ctx.ui.notify(`Unknown swarm "${arg}" (/swarm list).`, "warning");
					// Our own swarm, or a live one whose coordinator is gone: coordinate it. Otherwise watch and steer as lead.
					let role = "lead";
					try {
						if (!swarm.ended_at) role = allowedRole(ctx, swarm, "coordinator");
					} catch {
						// someone else coordinates
					}
					const joined = join(ctx, swarm.id, role);
					ctx.ui.notify(
						joined.role === "coordinator"
							? `Attached to ${swarm.id} as its coordinator: what you type goes to this session's agent.`
							: `Attached to ${swarm.id} as lead: what you type goes to its coordinator ${swarm.coordinator}.`,
						"info",
					);
					return openBoard(ctx, swarm.id);
				}
				case "list": {
					const rows = s.swarms().map(w =>
						[
							w.id,
							new Date(w.created_at).toLocaleString(),
							w.ended_at ? "closed" : "open",
							`coordinator ${w.coordinator ?? "-"}`,
							`${s.postCount(w.id)} posts`,
							`"${w.goal}"`,
							w.cwd === ctx.cwd ? "" : w.cwd,
						]
							.filter(Boolean)
							.join(" · "),
					);
					return show(rows.length ? rows.join("\n") : "No swarms yet: /swarm start <goal>.");
				}
				case "board":
				case "status":
				case "post":
				case "link":
				case "unlink":
				case "close":
				case "detach": {
					if (!m) return ctx.ui.notify(NO_SWARM, "info");
					if (sub === "board") return openBoard(ctx, m.swarm);
					if (sub === "status") return show(formatStatus(s, s.status(m.swarm)));
					if (sub === "detach") {
						s.touch(m.swarm, m.handle, { state: "left" });
						mine = undefined;
						return ctx.ui.notify(
							`Detached from ${m.swarm}: its posts no longer reach this session and its agents keep running. /swarm attach ${m.swarm} to return.`,
							"info",
						);
					}
					try {
						if (sub === "link" || sub === "unlink") {
							if (!arg) return ctx.ui.notify(`Usage: /swarm ${sub} <id> (/swarm list)`, "warning");
							s.setLink(m.swarm, arg, sub === "link");
							return ctx.ui.notify(
								sub === "link"
									? `Linked ${m.swarm} and ${arg} for two-way messaging. Send with @swarm:${arg} <text>.`
									: `Unlinked ${m.swarm} and ${arg}.`,
								"info",
							);
						}
						if (sub === "close") {
							const deliveries = await push(ctx, s.close(m.swarm, OPERATOR, arg || undefined));
							return ctx.ui.notify(`Closed ${m.swarm}. Told: ${describe(deliveries) || "nobody live"}.`, "info");
						}
						if (!arg) return ctx.ui.notify("Usage: /swarm post [@to] <text>", "warning");
						const addressed = ADDRESSED.exec(arg);
						if (!addressed && /^@swarm:/i.test(arg)) return ctx.ui.notify("Usage: /swarm post @swarm:<id> <text>", "warning");
						const { post, self, label, deliveries } = await operatorPost(ctx, m.swarm, addressed?.[1], addressed?.[2] ?? arg);
						if (self) await pi.sendUserMessage(post.body);
						else ctx.ui.notify(`Posted #${post.id} → ${label}: ${describe(deliveries) || "on the board"}`, "info");
					} catch (error) {
						ctx.ui.notify(errorText(error), "error");
					}
					return;
				}
				default:
					return ctx.ui.notify(`Unknown subcommand "${sub}". ${SUBCOMMANDS.join(" | ")}`, "warning");
			}
		},
	});

	// ------------------------------------------------------------ agent tools
	// All are approval tier "read", like omp's own agent messaging (`write agent://<id>`): they change the
	// coordination board, never the workspace, and a swarm cannot run if every post needs a confirmation.

	pi.registerTool({
		name: "swarm_join",
		label: "Swarm join",
		description:
			"Join a swarm by id (`swarm`; role defaults to worker), or start one (`goal`; main session or swarm-coordinator agent only; you become its coordinator). swarm-* subagents of a member join automatically, so they rarely need this.",
		approval: "read",
		parameters: z.object({
			swarm: z.string().describe("Id of the swarm to join, e.g. s-1a2b3c").optional(),
			goal: z.string().describe("Goal of a new swarm (omit `swarm`)").optional(),
			role: z.string().describe("worker (default) | verifier | monitor, or another lowercase role name").optional(),
		}),
		execute: (_id, params, _signal, _update, ctx) =>
			respond(() => {
				const s = board();
				let swarm: Swarm | undefined;
				let role = "coordinator";
				if (params.swarm) {
					swarm = s.swarm(params.swarm);
					if (!swarm) throw new Error(`Unknown swarm "${params.swarm}".`);
					role = allowedRole(ctx, swarm, params.role);
				} else if (params.goal?.trim()) {
					if (ctx.agent.kind !== "main" && ctx.agent.name !== "swarm-coordinator") {
						throw new Error("Only the main session or a swarm-coordinator agent starts a swarm. Ask your coordinator, or join one with `swarm`.");
					}
					swarm = s.createSwarm(params.goal.trim(), ctx.cwd);
				} else {
					throw new Error("Pass `swarm` (id) to join, or `goal` to start a swarm.");
				}
				const m = join(ctx, swarm.id, role);
				briefed = true;
				return `${briefing(m)}\n\n${formatStatus(s, s.status(swarm.id, m.handle))}`;
			}),
	});

	pi.registerTool({
		name: "swarm_post",
		label: "Swarm post",
		description:
			"Post to the swarm board. Omit `to` for the coordinator (coordinator defaults to all). Use swarm:<id> for a linked coordinator; swarm_status(list: true) lists links. Direct posts, directives and alerts wake recipients. Local decisions are standing rules shown with every claim.",
		approval: "read",
		parameters: z.object({
			body: z.string().describe("Message text"),
			interesting: z.boolean().describe("Highlight a noteworthy finding in the operator's live feed without extra notifications").optional(),
			to: z.string().describe("Local handle | @role | all | coordinator | user. Linked swarm: swarm:<id> (coordinator) or swarm:<id>/<recipient>. Copy a remote sender to reply. No remote task, directive or decision.").optional(),
			kind: z.enum(POST_KINDS).describe("note (default) | directive | report | question | alert | decision").optional(),
			task: z.number().int().describe("Task id this post is about").optional(),
		}),
		execute: (_id, params, _signal, _update, ctx) =>
			respond(async () => {
				const m = need();
				const post = board().post(m.swarm, sender(m), { ...params, origin: ctx.sessionManager.getSessionId() });
				const deliveries = describe(await push(ctx, post));
				return `Posted #${post.id} → ${postTarget(m.swarm, post)}.${deliveries ? ` ${deliveries}.` : ""}`;
			}),
	});

	pi.registerTool({
		name: "swarm_flag",
		label: "Swarm flag",
		description:
			"Highlight an existing post in the operator's Interesting feed. Use for significant findings or turning points, not routine progress. Does not repost or notify anyone.",
		approval: "read",
		parameters: z.object({
			post: z.number().int().min(1).describe("Post id from swarm_read or swarm_post, not a task id"),
		}),
		execute: (_id, params, _signal, _update, ctx) =>
			respond(() => {
				const m = need();
				const added = board().flag(m.swarm, m.handle, ctx.sessionManager.getSessionId(), params.post);
				return `Post #${params.post} ${added ? "flagged" : "already flagged"} as interesting.`;
			}),
	});

	pi.registerTool({
		name: "swarm_read",
		label: "Swarm read",
		description:
			"Read your unread board posts (marks them read). `wait` blocks up to that many seconds for new mail (max 600): use it to wait for an answer while keeping your task, or as a monitor. `all` or `task` shows recent board history instead.",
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
				const limit = params.limit ?? 20;
				const wait = Math.min(params.wait ?? 0, MAX_WAIT_S);
				let posts = s.inbox(m.swarm, m.handle, limit);
				if (!posts.length && wait > 0) {
					s.touch(m.swarm, m.handle, { waiting: true });
					try {
						for (let waited = 1; !posts.length && waited <= wait && !signal?.aborted; waited++) {
							await sleep(1000, signal);
							if (waited % 30 === 0) s.touch(m.swarm, m.handle, { waiting: true });
							posts = s.inbox(m.swarm, m.handle, limit);
						}
					} finally {
						s.touch(m.swarm, m.handle, { waiting: false });
					}
				}
				// A cancelled call's result is dropped: nothing it saw may count as read.
				if (signal?.aborted) throw new Error("swarm_read was cancelled; no posts were marked read.");
				posts = posts.filter(p => s.claimDelivery(m.handle, p.id));
				if (posts.length) return posts.map(formatPost).join("\n\n");
				return wait ? `No mail within ${wait}s.` : "Inbox empty.";
			}),
	});

	pi.registerTool({
		name: "swarm_status",
		label: "Swarm status",
		description:
			"Swarm overview: members (role, model, health: working/waiting/idle/stale/offline, task held, activity, context use), task ledger, and `!` flags for a stall (work left, nobody else working), stale members, expired leases, and tasks that can never run.",
		approval: "read",
		parameters: z.object({
			list: z.boolean().describe("List open swarms linked for messaging instead of local status").optional(),
		}),
		execute: (_id, params) =>
			respond(() => {
				const m = need();
				if (params.list) {
					const peers = board().linked(m.swarm);
					return peers.map(p => `swarm:${p.id} · ${p.goal}`).join("\n") || "No open linked swarms. The operator can /swarm link <id>.";
				}
				return formatStatus(board(), board().status(m.swarm, m.handle));
			}),
	});

	pi.registerTool({
		name: "swarm_tasks_add",
		label: "Swarm add tasks",
		description:
			"Add tasks to the board's ledger. `deps` lists task ids or `key`s of earlier items in the same call; a task is claimable once its deps are done. `assignee` pins it to one handle, `role` to one role (e.g. verifier). Idle workers are woken for tasks they can start, now and whenever a dependency finishes: no directive needed.",
		approval: "read",
		parameters: z.object({
			tasks: z.array(
				z.object({
					title: z.string().describe("Short imperative title"),
					spec: z.string().describe("Self-contained assignment: goal, files it owns, files it must not touch, acceptance check").optional(),
					key: z.string().describe("Batch-local name for deps").optional(),
					deps: z.array(z.union([z.number(), z.string()])).describe("Task ids or earlier keys").optional(),
					role: z.string().describe("Role that may claim it (default worker), e.g. verifier").optional(),
					assignee: z.string().describe("Only this handle may claim").optional(),
					priority: z.number().int().describe("Higher is claimed first (default 0)").optional(),
				}),
			),
		}),
		execute: (_id, params, _signal, _update, ctx) =>
			respond(async () => {
				const m = need();
				const s = board();
				const { tasks, notices } = s.addTasks(m.swarm, sender(m), params.tasks);
				const woke = describe(await pushAll(ctx, notices));
				return `Added ${tasks.length} task(s):\n${tasks.map(t => taskLine(t, s.now(), s.pendingDeps(t))).join("\n")}${woke ? `\nOffered to idle workers: ${woke}.` : ""}`;
			}),
	});

	pi.registerTool({
		name: "swarm_claim",
		label: "Swarm claim",
		description:
			"Claim task `task`, or the best task you can start (highest priority, deps done, role/assignee matching). Returns its spec, its dependencies' results, and the swarm's standing decisions. You hold one task at a time; your activity keeps the lease alive, and a lapsed lease lets others reclaim it. When nothing is claimable, end your turn: the board wakes you when a task is ready.",
		approval: "read",
		parameters: z.object({
			task: z.number().int().describe("Task id; omit for the next claimable task").optional(),
		}),
		execute: (_id, params, _signal, _update, ctx) =>
			respond(async () => {
				const m = need();
				const s = board();
				const result = s.claim(m.swarm, sender(m), params.task);
				await pushAll(ctx, result.notices);
				if (result.task) return formatClaim(s, result.task, result.held);
				return `Nothing claimed: ${result.reason}.\nIf tasks are only waiting on dependencies, end your turn: the board wakes you when one is ready for you.`;
			}),
	});

	pi.registerTool({
		name: "swarm_task_update",
		label: "Swarm task update",
		description:
			"Finish or hand back the task you hold: done | failed | blocked | open (release for someone else) | cancelled, with `note` as the result or reason. The coordinator is told, and workers are woken for tasks this unblocks. Coordinators may update any task (`open` reopens a failed or blocked one).",
		approval: "read",
		parameters: z.object({
			task: z.number().int().describe("Task id"),
			status: z.enum(UPDATE_STATUSES).describe("done | failed | blocked | open | cancelled"),
			note: z.string().describe("Result: what changed, where, how verified; or why it failed / is blocked").optional(),
		}),
		execute: (_id, params, _signal, _update, ctx) =>
			respond(async () => {
				const m = need();
				const s = board();
				// Typically a worker whose lease lapsed during long work: its result must not be lost with the claim.
				const rescue = async (error: unknown): Promise<never> => {
					if (!params.note || !s.task(m.swarm, params.task)) throw error;
					const late = s.post(m.swarm, sender(m), {
						kind: "report",
						task: params.task,
						body: `[late ${params.status}, not applied] #${params.task}: ${errorText(error)}\n${params.note}`,
					});
					await push(ctx, late);
					throw new Error(`${errorText(error)}. Your note was posted to the coordinator as report #${late.id}; do not redo the task.`);
				};
				let outcome: TaskUpdate;
				try {
					outcome = s.updateTask(m.swarm, sender(m), params.task, params.status, params.note);
				} catch (error) {
					return rescue(error);
				}
				const { task, report, notices, stranded } = outcome;
				const woke = describe(await pushAll(ctx, [report, ...notices]));
				const lines = [`#${task.id} is now ${task.status}.${report ? ` Reported to ${recipientLabel(report.recipient)}.` : ""}`];
				if (stranded.length) {
					lines.push(`Now unable to run: ${stranded.map(t => `#${t.id}`).join(", ")} (they depend on #${task.id}). Reopen #${task.id}, or cancel and re-add them.`);
				}
				if (woke) lines.push(`Delivered: ${woke}.`);
				const pct = ctx.getContextUsage()?.percent ?? 0;
				if (m.role === "worker" && pct >= CONTEXT_HANDOVER_PCT) {
					lines.push(`Your context is ${Math.round(pct)}% full: end your turn now instead of claiming again, so a fresh worker takes the next task.`);
				}
				return lines.join("\n");
			}),
	});

	pi.registerTool({
		name: "swarm_close",
		label: "Swarm close",
		description:
			"Coordinator only: end the swarm once its goal is met or abandoned. Stops all claiming and tells every member (workers, verifiers, monitor) to wrap up. `summary`: one or two lines on the outcome, also shown to the operator.",
		approval: "read",
		parameters: z.object({
			summary: z.string().describe("Outcome in one or two lines").optional(),
		}),
		execute: (_id, params, _signal, _update, ctx) =>
			respond(async () => {
				const m = need();
				const told = describe(await push(ctx, board().close(m.swarm, sender(m), params.summary)));
				return `Swarm ${m.swarm} is closed.${told ? ` Told: ${told}.` : ""}`;
			}),
	});
}
