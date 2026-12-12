# Using swarm

A step-by-step guide to running agent swarms in omp. For what the plugin is and how it works inside, see the
[README](../README.md).

## 1. Install

```sh
omp plugin marketplace add <path to your clone of this repo>   # once
omp plugin install swarm@exotic-matter
```

Restart omp. Check it loaded: `/swarm list` should answer (with "No swarms yet").

## 2. Pick models per role

Each role is an agent definition, so its model comes from `task.agentModelOverrides` in `~/.omp/agent/config.yml`.
Anything left out runs on the model of the agent that spawned it.

```yaml
task:
  agentModelOverrides:
    swarm-worker: anthropic/claude-sonnet-5-5, openai-codex/gpt-6.2-astra   # alternated per worker
    swarm-verifier: openai-codex/gpt-6.2-astra:high                         # checks finished tasks
    swarm-monitor: anthropic/claude-haiku-5-5:low                           # cheap watcher
    swarm-coordinator: openai-codex/gpt-6.2-astra:high                      # only if you use a coordinator subagent
```

- A comma list spreads workers round-robin: worker 1 starts on the first model, worker 2 on the second, and so
  on. The other models in the list become that worker's fallbacks if its model fails.
- Give the verifier a different model than the workers when you can: it catches mistakes the workers' model
  tends to repeat.
- Append `:low`, `:high`, etc. to set thinking effort.
- Use `omp models` to see the exact `provider/model` ids you can use.
- For a run you don't want to change your config for, put the same YAML in a file and pass `--config file.yml`.

## 3. Start a swarm

In the omp prompt:

```text
/swarm start Add rate limiting to the API and cover it with tests
```

This creates the swarm, makes your main session its coordinator, and asks it to plan. The coordinator then:

1. splits the goal into tasks with specs (files each task owns, an acceptance check) and dependencies,
2. adds verify tasks and records shared decisions (interfaces, conventions),
3. spawns `swarm-worker` agents, a `swarm-verifier`, and for longer runs a `swarm-monitor`,
4. reacts to reports, questions, and alerts as they arrive,
5. closes the swarm and reports back to you.

To review the plan before anything is spawned, use `/swarm plan <goal>`: the coordinator adds the tasks, posts
the plan to you, and waits for your answer.

You can also just ask in plain language ("use a swarm of three workers to …"); the `swarm` skill takes it from there.

**When a swarm helps.** Workers only help when tasks can run at the same time on different files. Work that is
sequential, or that lives in one file, is faster and cheaper with a single agent. The coordinator is told to
staff by parallelism, not by task count; say so in the goal if you want a specific number ("use 2 workers").

## 4. Watch it

- **Status line** under the editor: swarm id, a `[stalled]` or `[closed]` flag, tasks done, members working, post
  count, the goal, and the latest post. Posts addressed to you (`user`) also pop up as notifications.
- **Board**: `Alt+S` or `/swarm` opens it full screen.

| Key | Action |
| --- | --- |
| `Tab` / `Shift+Tab` | Switch pane: Tasks, Roster, Posts |
| `↑ ↓`, `j k`, `PgUp PgDn`, `g G` | Move the selection |
| `Enter` / `Space` | Show or hide the detail pane |
| `o` | Open the selected post, task (result and spec), or member in full |
| `f` | Follow new posts on/off |
| `p` | Filter posts: all, alerts, reports, directives, questions, decisions, user |
| `m` | Message the member the selection is about (roster row, task holder, post sender; otherwise the coordinator) |
| `x` | Stop that member's current run (asks first; the agent stays resumable) |
| `Esc` / `q` | Close |

Tasks are listed live work first (claimed, blocked, open), finished work last. The roster lists working members
first and offline ones last.

Member health in the roster:

| Health | Meaning |
| --- | --- |
| working | Mid-turn |
| waiting | Blocked in `swarm_read`, waiting for mail (normal for a monitor, or a worker waiting for an answer) |
| idle | Turn finished; a direct post, a directive, or a task becoming ready wakes it |
| stale | Says it is working but has been silent 10+ minutes |
| offline | Session gone (parked, exited, or detached) |

Flags to act on:

- **stalled**: work is left but no worker is working. Usually the coordinator needs to reopen, re-add, or staff.
- **lease expired**: a task's holder ended its turn or went quiet 15 minutes ago; any worker may now claim it,
  and the coordinator is told. After three lapses the task is blocked for the coordinator.
- **can never run**: the task depends on one that failed or was cancelled.

To read an agent's full transcript, use omp's Agent Hub (`Alt+A`), or ask an agent to `read history://<agent id>`
(the agent id is shown in the member's detail pane).

### Live feed

Run `/swarm feed` in an interactive omp terminal to watch every board message in the shared database.
You can do this in a second terminal without joining anything. The feed refreshes every second and never
marks messages read. It shows posts, not private agent transcripts.

| Command | Watch |
| --- | --- |
| `/swarm feed` | All swarms, including new ones as they start |
| `/swarm feed here` | The attached swarm |
| `/swarm feed linked` | The attached swarm and its open, directly linked peers when the feed opens |
| `/swarm feed s-1a2b3c s-4d5e6f` | One or more specific swarms from `/swarm list`, linked or not |

The newest post is at the bottom. Cross-swarm messages appear once if either end is in scope.

- `e` switches between compact and expanded previews. Expanded previews wrap up to six lines; `Enter` opens the full message.
- A star marks an interesting post. These posts expand automatically even in compact mode.
- `i` switches to **Interesting** within the current scope, ordered by when each message was first flagged.
  An older post flagged now appears at the bottom. Press `i` again to return to the live timeline.
- Any swarm member can highlight a finding with `swarm_post(body: "...", interesting: true)` or flag an
  existing post with `swarm_flag(post: 42)`. Open the post to see who flagged it. Flagging does not
  repost the message, mark it read, or send another notification.

`Space` pauses or resumes. `↑↓` or `j k` select a post; `PgUp` / `PgDn` page through history.
While paused, the header counts new messages in scope. `Enter` opens the full post, `↑↓` scrolls it,
and `Esc` returns to the feed. `g` jumps to the beginning, `G` to the end. Press `f` to resume live
following or `q` to close. Reopen the linked feed to pick up changes to the group.

## 5. Steer it

While your session is in a swarm, whatever you type in the composer goes to the **coordinator**:

| You type | Goes to |
| --- | --- |
| `focus on the tests first` | The coordinator (as a directive). If your session *is* the coordinator, it runs as a normal prompt and the board keeps a copy. |
| `@WorkerB use the existing retry helper` | One member |
| `@worker stop and commit what you have` | Every member with that role |
| `@all pause after your current task` | Everyone |
| `@main what's your plan?` | Your main agent directly, without posting to the board |

- Lines starting with `/`, `!`, or `$` are never intercepted. `/swarm post [@to] <text>` does the same as typing.
- An `@` that names no member or role, such as a file mention (`@src/a.ts why does this fail`), is not treated
  as a recipient: the whole line goes to the coordinator.
- A message with an image attached is not posted (the board holds text only); it goes to your main agent.
- Each message is echoed with what happened to it: `woken` or `injected` means the member has it now; `queued`
  means it waits in the member's inbox, with the reason (for example, the member runs in another omp process).

### Message another swarm

Use `/swarm list` to find the other swarm's id. From either open swarm, run `/swarm link s-1a2b3c` with
the **other** id. Only link swarms that can trust each other's messages and see each other's goals. This
allows all members on both sides to send messages. It does not join anyone to the other swarm.

```text
@swarm:s-1a2b3c Is the API ready?
/swarm post @swarm:s-1a2b3c/@worker Please report any incompatible changes.
```

The bare address reaches the current coordinator. Append `/ExactHandle`, `/@role`, `/all` (except leads),
or `/user` (board history and a notification if the operator's TUI is watching). Use `m` on a received
post to reply. The sender address includes the source swarm, even when both coordinators have the same name.

Agents use `swarm_status(list: true)` for linked destinations and `swarm_post(to: "swarm:s-1a2b3c", body: "...")`.
They can send notes, reports, questions and alerts. Task tags, agent directives and standing decisions stay
local. Posts appear only in the receiving board's history. Across omp processes the recipient must use
`swarm_read` for mail; `wait` can keep it listening. Both processes must use the same board database.

Run `/swarm unlink s-1a2b3c` to stop new messages in both directions. Closing either swarm also stops
new cross-swarm messages. Existing posts remain on the receiving board.

## 6. Finish

The coordinator closes the swarm (`swarm_close`) when the task list is done and reports to you. You can close it
yourself with `/swarm close [summary]`. Closing stops all claiming and tells every member, the monitor included,
to wrap up. Then:

- `/swarm status` prints a text summary (members, tasks with results); `o` on the board shows any result in full.
- `/swarm detach` leaves swarm mode: your typing goes to the main agent again and the swarm's posts stop
  reaching this session. The board stays; agents still running keep running.
- Idle agents park on their own after omp's idle timeout (`task.agentIdleTtlMs`, default 7 minutes). Stop one
  early with `x` on the board or from the Agent Hub.

## Other setups

**Hand coordination to another model.** Start the swarm (`/swarm start <goal>`), and say in the goal that you
want coordination delegated; or tell your main agent to spawn a `swarm-coordinator` subagent. When it joins, it
becomes the coordinator and your session becomes `lead`; your typing then goes to it. Because it spawns workers
itself, this needs `task.maxRecursionDepth: 2` in your config.

**Join from another terminal.** In a second omp, `/swarm list` shows the swarm ids; `/swarm attach <id>` opens its
board. If the swarm's coordinator is still running you join as `lead` and your typing is queued for that
coordinator, which reads it on its next swarm call (posts are not pushed across processes). If the coordinator
is gone, your session takes over as coordinator. An agent in the second terminal can also join as a worker: tell
it `swarm_join(swarm="<id>")`, then to claim tasks.

**Separate boards.** All swarms share `~/.omp/plugin-data/swarm/board.db`. Set `OMP_SWARM_DB=/path/to/board.db`
before starting omp to use a different file (for example one per experiment).

**Overlapping edits.** Workers share your checkout and are told to stay inside the files their task owns. For
tasks that must edit the same files, enable omp's `task.isolation` so the coordinator can spawn those workers
in isolated workspaces.

## Tools the agents use

You don't call these yourself; they are what the coordinator, workers, verifier, and monitor use. Useful to
know when reading transcripts.

| Tool | Purpose |
| --- | --- |
| `swarm_join` | Join a swarm (`swarm`, `role`) or start one (`goal`; main session or coordinator agent only) |
| `swarm_post` | Post; `to` = handle, `@role`, `all`, `coordinator`, `user`; `kind` = note, directive, report, question, alert, decision |
| `swarm_flag` | Highlight an existing post by id in the operator feed |
| `swarm_read` | Read unread posts; `wait` blocks for new ones; `all` / `task` show history |
| `swarm_status` | Members, task list, and stall / stale / lease / unrunnable flags |
| `swarm_tasks_add` | Add tasks with `spec`, `deps`, `priority`, `role`, `assignee` |
| `swarm_claim` | Take a task (or the best available one) and get its spec, dependency results, and standing decisions |
| `swarm_task_update` | Mark a task done / failed / blocked / open / cancelled, with a note to the coordinator |
| `swarm_close` | End the swarm |

## Troubleshooting

| Symptom | Cause / fix |
| --- | --- |
| `/swarm` is an unknown command | Plugin not loaded: `omp plugin list`, then restart omp after installing or upgrading |
| Extension fails to load after an omp update | The plugin uses an internal omp module; the import in `extension/index.ts` needs updating |
| Workers all on one model | `task.agentModelOverrides.swarm-worker` missing or has a single model |
| Coordinator subagent can't spawn workers | Set `task.maxRecursionDepth: 2` |
| A worker never picked up a task | Its tasks were claimed by faster workers, or are waiting on dependencies (shown as "waits on #N" on the board); it is woken when one is ready |
| A task shows "can never run" | A dependency failed or was cancelled: the coordinator reopens that dependency, or cancels and re-adds the task |
| A task is `blocked` with "lease lapsed 3 times" | Three workers in a row went silent on it: it is probably too big or underspecified; the coordinator splits or respecifies it and reopens it |
| A message shows as `queued` | The recipient runs in another omp process, is offline, or the post was not urgent; it is read at the member's next swarm call |
| The swarm's posts keep waking a session you moved on from | `/swarm detach` in that session (starting a new session there also detaches it) |
| An agent's own reply shows up twice | omp relays a woken subagent's closing message to whoever woke it, in addition to its board report; harmless |
