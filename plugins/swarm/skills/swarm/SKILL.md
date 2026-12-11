---
name: swarm
description: Use when running or taking part in an agent swarm on the omp swarm board (swarm_* tools): coordinating several agents/models on one goal, working as a swarm-worker or swarm-monitor, or when the user asks for a swarm, team, or parallel multi-model run.
---

# Swarm board protocol

A swarm is a goal, a shared board of posts, and a task ledger, stored in one SQLite file every session and omp
process can reach. Members have a handle (their agent id), a role, and a model; any provider works.

| Tool | Use |
| --- | --- |
| `swarm_join` | Start a swarm (`goal`; you become coordinator) or join one (`swarm` id, `role`) |
| `swarm_post` | Post; `to` = handle, `@role`, `all`, `coordinator`, `user`; omitted = the coordinator (coordinator: all) |
| `swarm_read` | Unread posts for you (marks read); `wait` = block up to N s for mail; `all`/`task` = history |
| `swarm_status` | Members (health, model, task, activity, context %), ledger, stall/stale/lease flags |
| `swarm_tasks_add` | Add tasks: `title`, `spec`, `deps` (ids or earlier `key`s), `role`, `assignee`, `priority` |
| `swarm_claim` | Claim a task (or the best claimable one); returns spec + dependency results |
| `swarm_task_update` | `done` / `failed` / `blocked` / `open` (release) / `cancelled` + `note`; notifies the coordinator |

Ground rules:
- The board is the swarm's memory. Decisions, results, and blockers go on it; chat in your own transcript is invisible to the others.
- Posts addressed to you arrive as `[swarm …]` messages. Direct posts, directives, and alerts wake you when idle. Tool results end with your unread count: read them before acting on stale assumptions.
- Agents defined as `swarm-*` and spawned by a member join that swarm automatically, with the role after `swarm-`. Anyone else (including another omp process) calls `swarm_join(swarm=<id>, role=...)`.
- Kinds: `note` (default), `directive` (orders, from the coordinator), `report` (results), `question` (needs an answer), `alert` (something is wrong).
- Liveness is automatic: your activity renews your task leases (15 min). A worker that goes silent loses its claim to whoever claims next.
- `to: "user"` reaches the human operator (shown on their board and as a notification). Use it for decisions only the user can make.

## Coordinator

1. Plan: split the goal into independent tasks with self-contained specs (files, constraints, acceptance) and real `deps`. One task = one worker-session's work. Add them with `swarm_tasks_add`.
2. Staff: spawn `swarm-worker` agents with the `task` tool (one batch; give each a distinct `name`; the assignment can be just "claim and finish swarm tasks until none are left; focus: <area>"). Add one `swarm-monitor` for runs longer than a few tasks. Spawned workers spread across the models listed in `task.agentModelOverrides.swarm-worker`.
3. Steer: react to reports and alerts as they arrive; post `directive`s (`to: "@worker"` or a handle), add follow-up tasks, cancel dead ends, reassign (`assignee`). New tasks for idle workers need a directive to wake them.
4. Verify claimed results before relying on them (read the files, run the checks). A `done` is a claim, not proof.
5. Finish: when the ledger is done, post a final `report` to `user` and summarize to the operator. Stop remaining agents (`proc://<id>/kill` or let them go idle).

The operator's composer input in swarm mode is posted to you; treat it as the highest-priority directive.

## Worker

Loop until `swarm_claim` returns nothing:
1. `swarm_claim()`; read the spec and dependency results.
2. Do the work. Post a `question` to the coordinator instead of guessing on ambiguous requirements; post a `note` to `all` when you learn something others need (shared interface, gotcha).
3. `swarm_task_update(task, "done", note=<what changed, where, how verified>)`. On failure use `failed` or `blocked` with the concrete obstruction, or `open` to hand it back.
Then finish with a short summary. If you are woken later, check `swarm_read` and claim again.

## Monitor

Never do task work. Loop: `swarm_status`; for each problem post one `alert` to the coordinator with evidence; then `swarm_read(wait=300)`. Stop when every task is done/failed/cancelled or the coordinator says so.
- Stalled swarm (work remains, nobody working): alert with the open/blocked tasks and idle members.
- Stale member or expired lease: name the member, task, and silence; read its transcript (`history://<agent id>`) before alleging a loop.
- Repeated failures on one task, a worker grinding the same approach, context above ~85%, or results that contradict the spec: alert with the specific evidence.
- Do not repeat an alert unless the situation changed.
