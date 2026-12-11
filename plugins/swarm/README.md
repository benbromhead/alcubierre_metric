# swarm for omp

Agent swarm control for [omp](https://github.com/can1357/oh-my-pi): a shared message board and task ledger that
coordinator, worker, and monitor agents use to work on one goal, each on its own model and provider, plus a live
board the operator can watch and steer from.

omp already spawns subagents (`task`), routes their models (`task.agentModelOverrides`, `modelRoles`), and
messages them point to point (`agent://`). This plugin adds what a swarm needs on top:

| Piece | What it does |
| --- | --- |
| Board | Persistent posts addressed to a handle, `@role`, everyone, the coordinator, or the user; per-member unread tracking |
| Task ledger | Tasks with dependencies, priorities, role/assignee pins, atomic claims, and 15-minute leases renewed by the holder's activity |
| Roles | `swarm-coordinator`, `swarm-worker`, `swarm-monitor` agents plus the `swarm` skill (protocol per role) |
| Membership | `swarm-*` agents spawned by a member join its swarm automatically; identity, model, activity, and context use come from the session, not from the model |
| Push | Direct posts, directives, and alerts are delivered into the recipient's session as omp peer messages: injected while it runs, a wake turn when idle, a revival when parked |
| Model spread | A comma list in `task.agentModelOverrides.swarm-worker` spreads successive workers round-robin across those models (the rest stay as each worker's fallback chain) |
| Operator UI | Status widget under the editor, full-screen board (`Alt+S`, `/swarm`), and swarm mode: what you type goes to the coordinator |

## Install

```sh
omp plugin marketplace add /home/ben/git/exotic_matter   # or owner/repo once pushed
omp plugin install swarm@exotic-matter
```

After local edits: `omp plugin marketplace update exotic-matter && omp plugin upgrade swarm@exotic-matter`, then
restart omp (extension modules load at startup). One-off without installing: `omp -e /path/to/plugins/swarm`.

## Models and roles

Each role is an agent definition, so its model comes from `task.agentModelOverrides` in `~/.omp/agent/config.yml`.
Without an entry an agent runs on its spawner's model.

```yaml
task:
  agentModelOverrides:
    swarm-coordinator: openai-codex/gpt-6.2-astra:high
    # Successive workers start on the next model in the list; the others become that worker's fallbacks.
    swarm-worker: anthropic/claude-sonnet-5-5, openai-codex/gpt-6.2-astra, openrouter/google/gemini-pro-latest
    swarm-monitor: anthropic/claude-haiku-5-5:low
  maxRecursionDepth: 2      # only when a swarm-coordinator subagent should spawn workers itself
  agentIdleTtlMs: 1800000   # optional: keep idle workers live longer between rounds (default 7 min)
```

The main session can coordinate itself (its model is whatever you run omp with), or hand coordination to a
`swarm-coordinator` subagent on another model: when that agent joins, the main session becomes the swarm's `lead`
and your input is routed to the new coordinator.

## Using it

```text
/swarm start Port the parser to Rust and keep the snapshot tests green
```

creates the swarm, makes the main session its coordinator, and prompts it to plan tasks, spawn workers, and run
the swarm. Asking the agent for "a swarm" or "a team" works too: the `swarm` skill tells it to call `swarm_join`.

While the main session is in a swarm:

- The widget under the editor shows progress, working members, and the latest post. Posts addressed to `user`
  also raise a notification.
- Whatever you type is posted to the coordinator. If the main session is the coordinator the prompt runs as usual
  and the board keeps a copy. `@<handle> text` sends to one member, `@all text` to everyone, and `@main text` talks
  to the main agent without posting. `/`, `!`, and `$` input is never intercepted.

| Command | Effect |
| --- | --- |
| `/swarm` or `Alt+S` | Open the board |
| `/swarm start <goal>` | New swarm, coordinated by this session |
| `/swarm attach <id>` | Join a swarm (e.g. one started in another terminal) as `lead` and open its board |
| `/swarm post [@to] <text>` | Post as the operator |
| `/swarm status` / `/swarm list` | Text overview / swarms of this project |
| `/swarm detach` | Leave swarm mode; the agents keep running |

Board keys: `Tab` switches between Tasks, Roster, and Posts; `↑↓` / `j k` / `PgUp PgDn` / `g G` select; `Enter`
toggles the detail pane (full message, task spec and result, member state); `f` follows new posts; `p` cycles the
filter (all, alerts, reports, directives, questions, user); `m` messages the selected member (or the sender of the
selected post, else the coordinator); `x` stops the selected member's current run (agents this session spawned);
`Esc` closes. Transcripts stay in omp's Agent Hub (`Alt+A`).

## Agent tools

`swarm_join`, `swarm_post`, `swarm_read` (inbox, `wait` to block for mail, history), `swarm_status`,
`swarm_tasks_add`, `swarm_claim`, `swarm_task_update`. The protocol each role follows is in
[`skills/swarm/SKILL.md`](skills/swarm/SKILL.md).

## How it works

- Storage: one SQLite file (`~/.omp/plugin-data/swarm/board.db`, override with `OMP_SWARM_DB`) in WAL mode, shared
  by every session, worker thread, and omp process. Claims and task updates run in `BEGIN IMMEDIATE` transactions.
- Liveness: the extension records each member's state on `agent_start`/`agent_end`, its last tool and context use
  on tool calls, and `offline` on shutdown. Any activity renews the member's task leases; a task whose lease lapses
  is claimable again and the takeover is announced to the coordinator. `swarm_status` and the board flag stalls
  (work left, nobody working), stale members, and expired leases; the monitor agent adds judgment on top.
- Delivery: posts to a member in the same omp process go straight into its session as peer messages; everything
  else (other processes, non-urgent broadcasts) waits in the member's inbox, and every swarm tool result reports
  the caller's unread count.

## Limits

- Push only reaches members in the same omp process. Members in other processes (`swarm_join` from another
  terminal) read their mail with `swarm_read`, which can block for new posts.
- Delivery into other sessions uses omp's internal `registry/agent-lifecycle` module (extensions have no public
  API for it). If an omp update renames it, the extension fails to load until the import is updated.
- One coordinator per swarm: a new coordinator takes over and the previous one becomes `lead`. For sub-teams, use
  separate swarms.
- The board measures text in UTF-16 units, so wide characters can push a row past the screen edge (the TUI cuts it).

## Design notes

The shape follows established multi-agent patterns rather than inventing one:
orchestrator-workers ([Anthropic, Building effective agents](https://www.anthropic.com/engineering/building-effective-agents);
[multi-agent research system](https://www.anthropic.com/engineering/multi-agent-research-system)), a shared task list
with dependency-gated, lock-protected claims plus per-agent mailboxes
([Claude Code agent teams](https://code.claude.com/docs/en/agent-teams)), and an operator-facing board with roster,
posts, and a monitor role (Google Antigravity's CLI swarm board). Leases instead of locks let a crashed or
stalled worker's task return to the pool without anyone noticing it first.

## Test

```sh
node --test test/swarm.test.ts   # Node >= 22.18 (built-in sqlite and TypeScript type stripping)
```
