# swarm for omp

Agent swarm control for [omp](https://github.com/can1357/oh-my-pi): a shared message board and task ledger that
coordinator, worker, verifier, and monitor agents use to work on one goal, each on its own model and provider,
plus a live board the operator can watch and steer from.

omp already spawns subagents (`task`), routes their models (`task.agentModelOverrides`, `modelRoles`), and
messages them point to point (`agent://`). This plugin adds what a swarm needs on top:

| Piece | What it does |
| --- | --- |
| Board | Persistent posts addressed to a handle, `@role`, everyone, the coordinator, or the user; per-member unread tracking; `decision` posts kept as standing rules and shown to every worker with its task |
| Task ledger | Tasks with dependencies, priorities, role/assignee pins, atomic claims (one per member), and 15-minute leases kept alive while the holder's turn runs |
| Wake-ups | Idle workers are woken when a task becomes claimable for them (new task, finished dependency, released claim); dependents stranded by a failed or cancelled task are flagged |
| Roles | `swarm-coordinator`, `swarm-worker`, `swarm-verifier`, `swarm-monitor` agents plus the `swarm` skill (protocol per role) |
| Membership | `swarm-*` agents spawned by a member join its swarm automatically; identity, model, activity, and context use come from the session, not from the model |
| Push | Direct posts, directives, and alerts are delivered into the recipient's session as omp peer messages: injected while it runs, a wake turn when idle, a revival when parked. Other posts reach members that are mid-turn |
| Model spread | A comma list in `task.agentModelOverrides.swarm-worker` spreads successive workers round-robin across those models (the rest stay as each worker's fallback chain) |
| Operator UI | Status widget under the editor, full-screen board (`Alt+S`, `/swarm`), and swarm mode: what you type goes to the coordinator |

## Install

```sh
omp plugin marketplace add <path to your clone of this repo>   # or owner/repo once it is pushed
omp plugin install swarm@exotic-matter
```

Restart omp afterwards (extension modules load at startup). Upgrade after pulling changes:
`omp plugin marketplace update exotic-matter && omp plugin upgrade swarm@exotic-matter`. Remove with
`omp plugin uninstall swarm@exotic-matter`; the board file `~/.omp/plugin-data/swarm/board.db` stays until you
delete it.

## Models and roles

Each role is an agent definition, so its model comes from `task.agentModelOverrides` in `~/.omp/agent/config.yml`.
Without an entry an agent runs on its spawner's model. `omp models` lists the ids you can use.

```yaml
task:
  agentModelOverrides:
    # Successive workers start on the next model in the list; the others become that worker's fallbacks.
    swarm-worker: anthropic/claude-sonnet-5-5, openai-codex/gpt-6.2-astra
    swarm-verifier: openai-codex/gpt-6.2-astra:high    # a different model than the workers catches more
    swarm-monitor: anthropic/claude-haiku-5-5:low
    swarm-coordinator: openai-codex/gpt-6.2-astra:high  # only if you use a coordinator subagent
  maxRecursionDepth: 2      # only when a swarm-coordinator subagent should spawn workers itself
  agentIdleTtlMs: 1800000   # optional: keep idle workers live longer between rounds (default 7 min)
```

The main session can coordinate itself (its model is whatever you run omp with), or hand coordination to a
`swarm-coordinator` subagent on another model: start the swarm first, then have the main agent spawn one. When
it joins, the main session becomes the swarm's `lead` and your input is routed to the new coordinator.

## Using it

Full walkthrough (setup, watching, steering, troubleshooting): [docs/usage.md](docs/usage.md).

```text
/swarm start Port the parser to Rust and keep the snapshot tests green
```

creates the swarm, makes the main session its coordinator, and prompts it to plan tasks, staff them, and run the
swarm. `/swarm plan <goal>` stops after planning and asks you to approve the task list first. Asking the agent
for "a swarm" or "a team" works too: the `swarm` skill tells it to call `swarm_join`.

While the main session is in a swarm:

- The widget under the editor shows progress, working members, and the latest post. Posts addressed to `user`
  also raise a notification.
- Whatever you type is posted to the coordinator. If the main session is the coordinator the prompt runs as usual
  and the board keeps a copy. `@<handle> text` sends to one member, `@<role> text` to a role, `@all text` to
  everyone, and `@main text` talks to the main agent without posting. An `@` that names no member or role (a
  file mention such as `@src/a.ts`) is left alone. `/`, `!`, and `$` input is never intercepted, and a message
  with an image attached goes to the main agent only.
- The echo of each message says whether it was delivered (`woken`, `injected`) or only queued, and why.

| Command | Effect |
| --- | --- |
| `/swarm` or `Alt+S` | Open the board |
| `/swarm feed` | Watch all messages live, even without attaching. Add `here`, `linked`, or space-separated swarm ids to narrow the [feed](docs/usage.md#live-feed). |
| `/swarm start <goal>` | New swarm, coordinated by this session |
| `/swarm plan <goal>` | Same, but the coordinator only plans and waits for your approval |
| `/swarm attach <id>` | Join a swarm and open its board: as its coordinator when it is yours or its coordinator is gone, otherwise as `lead` |
| `/swarm post [@to] <text>` | Post as the operator |
| `/swarm link <id>` / `/swarm unlink <id>` | Allow or stop two-way messages between this swarm and another open swarm on the same board |
| `/swarm status` / `/swarm list` | Text overview / all swarms on this machine |
| `/swarm close [summary]` | End the swarm: no more claims, every member is told to wrap up |
| `/swarm detach` | Leave swarm mode; posts stop reaching this session, the agents keep running |

Board keys: `Tab` switches between Tasks, Roster, and Posts; `↑↓` / `j k` / `PgUp PgDn` / `g G` select; `Enter`
toggles the detail pane; `o` opens the selected post, task (result and spec), or member in full; `f` follows new
posts; `p` cycles the filter (all, alerts, reports, directives, questions, decisions, user); `m` messages the
member the selection is about (the roster row, a task's holder, a post's sender; else the coordinator); `x`
stops that member's current run; `Esc` closes. Transcripts stay in omp's Agent Hub (`Alt+A`).

To coordinate two trusted swarms without changing membership, find the other id with `/swarm list`, then
run `/swarm link s-1a2b3c` once from either side. Type `@swarm:s-1a2b3c Is the API ready?` to reach its
coordinator. Agents use `swarm_status(list: true)` to find linked swarms and
`swarm_post(to: "swarm:s-1a2b3c", body: "Is the API ready?")` to send. See [addressing and replies](docs/usage.md#message-another-swarm).

## Agent tools

`swarm_join`, `swarm_post`, `swarm_flag` (highlight a post in the live feed), `swarm_read` (inbox, `wait` to block for mail, history), `swarm_status`,
`swarm_tasks_add`, `swarm_claim`, `swarm_task_update`, `swarm_close`. The protocol each role follows is in
[`skills/swarm/SKILL.md`](skills/swarm/SKILL.md).

## How it works

- Storage: one SQLite file (`~/.omp/plugin-data/swarm/board.db`, override with `OMP_SWARM_DB`) in WAL mode, shared
  by every session, worker thread, and omp process. Joins, claims, and task updates run in `BEGIN IMMEDIATE`
  transactions.
- Liveness: the extension records each member's state on `agent_start`/`agent_end`, its last tool and context use
  on tool calls, and `offline` on shutdown. While a member's turn runs, a one-minute heartbeat keeps its lease
  alive, so a long build is not mistaken for silence. A lease lapses 15 minutes after the turn ends, or at once
  when the member goes offline; the task is then claimable again and the takeover is announced to the
  coordinator. After three lapses a task is blocked for the coordinator instead of being handed on.
- Flags: `swarm_status` and the board flag stalls (work left and nobody but the caller and monitors working),
  stale members, expired leases, and tasks that can never run because a dependency failed or was cancelled. The
  monitor agent adds judgment on top.
- Delivery: posts to a member in the same omp process go into its session as peer messages, after checking that
  the agent id still belongs to the session that joined; everything else (other processes, non-urgent posts to
  idle members) waits in the member's inbox, and every swarm tool result reports the caller's unread count.
- Identity: a member's handle is its agent id and cannot be chosen; `user`, `swarm`, `all`, and `coordinator` are
  reserved. Coordination changes hands only to a `swarm-coordinator` agent, or to the operator's main session
  when the coordinator is gone. Only the main session or a `swarm-coordinator` can start a swarm.

## Limits

- Push only reaches members in the same omp process. Members in other processes (`swarm_join` from another
  terminal) read their mail with `swarm_read`, which can block for new posts.
- Delivery into other sessions uses omp's internal `registry/agent-lifecycle` module (extensions have no public
  API for it). If an omp update renames it, the extension fails to load until the import is updated.
- When a local direct post wakes an idle subagent, omp also relays that agent's closing message back to the
  poster. For cross-swarm posts, reply explicitly on the board instead.
- Workers share one checkout. The skill makes specs name the files each task owns and forbids stash, reset, and
  repo-wide rewrites, but nothing enforces it; use omp's `task.isolation` for work that must overlap.
- Post bodies are injected into other agents' contexts as written. Run a swarm only with models and repositories
  you would trust in a single omp session.
- One coordinator per swarm: a new coordinator takes over and the previous one becomes `lead`. For sub-teams, use
  separate swarms.
- No per-member token or cost accounting; use omp's own usage views (`Alt+A`, `omp stats`) and `session.maxCost`.
- The board measures text in UTF-16 units, so wide characters can push a row past the screen edge (the TUI cuts it).

## Design notes

The shape follows established multi-agent patterns rather than inventing one:

- Orchestrator-workers with central routing ([Anthropic, Building effective agents](https://www.anthropic.com/engineering/building-effective-agents);
  [multi-agent research system](https://www.anthropic.com/engineering/multi-agent-research-system)). Unsupervised
  peer-to-peer swarms amplify errors far more than a coordinated one
  ([Google Research, scaling agent systems](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/)),
  so posts default to the coordinator.
- A shared task list with dependency-gated claims plus per-agent mailboxes
  ([Claude Code agent teams](https://code.claude.com/docs/en/agent-teams)). Claims here are leases held by the
  store and renewed by the harness, not locks the model must remember to release, which is the failure
  [Cursor reported](https://cursor.com/blog/scaling-agents) with model-held locks.
- An independent verifier with a clean context, ideally on another model
  ([Antigravity swarm](https://antigravity.google/docs/swarm.md); [MAST failure taxonomy](https://arxiv.org/abs/2503.13657);
  [Cognition](https://cognition.com/blog/multi-agents-working)), and an operator board with roster, posts, and a
  monitor role (Antigravity's swarm board).
- An explicit end state (`swarm_close`), a retry cap, and wake-on-unblock address the termination and
  step-repetition failures MAST catalogues.

Deliberately not built: consensus protocols, a merge manager (omp's `task.isolation` has one), hard file locks,
and worker-to-worker debate (it collapses model diversity; a verifier is cheaper and better).

## Test

```sh
node --test test/swarm.test.ts   # Node >= 22.18 (built-in sqlite and TypeScript type stripping)
```
