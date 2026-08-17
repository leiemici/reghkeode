# Neocortex operating model

## End-to-end map

```text
Explicit operator intent
        |
        v
Project/platform wrapper
  - selects only the intended * command and arguments
  - preserves the selected payload
        |
        v
neocortex-client invoke
  - identifies project root and local structural snapshot
  - communicates with the licensed Neocortex server
        |
        v
Server response envelope
  - public instructions
  - sanitized metadata and continuation authority
  - optional authorized internal task/skill directives
        |
        v
Root execution owner
  - performs or delegates only authorized work
  - owns YOLOOP/architecture continuation decisions
        |
        +----------------------+
        |                      |
        v                      v
Physical project facts     .neocortex/state.json
  Git/files/tests/remotes     orchestration record
        |                      |
        +----------+-----------+
                   v
          Evidence reconciliation
                   |
                   v
       Reinvoke, recover, complete, or stop
```

No lower layer may broaden the operator’s intent. State cannot override physical facts, and a child task cannot take ownership of a root loop.

## Layer responsibilities

### Operator intent

The explicit trigger and its arguments define the invocation boundary. A pasted transcript, menu, error log, or assistant recap is context—not another command—unless the operator clearly invokes it.

### Project/platform wrapper

The wrapper enforces the client call and may define root-agent contracts, update checks, loop ownership, or platform-specific execution. Follow the active wrapper before generic skill guidance.

### Thin client

The thin client is the only normal gateway for public `*` triggers. It sends project-scoped context, receives sanitized instructions/metadata, and may perform supported client-side hooks such as discovery. The skill does not impersonate this layer.

### Server

The server owns orchestration logic, entitlements, public error codes, next steps, and protected workflow content. Do not reverse-engineer private step bodies or copy them into the skill.

### Root agent

The root agent interprets the public response, executes safe instructions, verifies results, and decides whether server metadata authorizes continuation. Root-only responsibilities include YOLOOP termination, re-invocation, parallel-wave scheduling, and architecture-stage advancement.

### Delegated child

A child receives only the authorized per-story or per-stage prompt. It completes that bounded work and returns evidence. It does not re-invoke the outer YOLOOP, select the next story, or spawn another child when depth is capped.

### Project state

`.neocortex/state.json` records orchestration progress where project policy permits its use. It can be stale, malformed, projected, or ahead of physical reality. If active project instructions prohibit local persistent Neocortex state, do not inspect or rely on it. Repair state only through an official/server-authorized path or a clearly documented client mechanism.

## Command families

- **Status/bootstrap** inspect or initialize the project relationship.
- **Architecture** produce and validate staged architecture artifacts. The current envelope decides whether to ask the user, delegate the current stage, advance, block, or complete.
- **Planning** turns ideas into epics/stories and execution targets.
- **Individual stages** expose selected pipeline boundaries as public commands.
- **Recovery** resolves a known blocked condition; these commands are not interchangeable generic retries.
- **Utilities** inspect, audit, test, migrate schema, run loops, or manage commercial/enterprise capabilities.

Confirm exact names and shown tiers in `command-catalog.md`.

## YOLO versus YOLOOP

### YOLO

YOLO executes one canonical epic or story file end to end; the authenticated portal prefers an epic file and accepts a story file for isolated execution. In the observed v4.60.18 behavior, it is not the directory discovery entry point.

### YOLOOP

YOLOOP is root-owned epic/story loop orchestration. A canonical epic directory/file target can trigger discovery before server execution. Server metadata may authorize serial work, a parallel wave, or no child delegation. After a child story finishes, the root reconciles evidence and asks the server for the next continuation until explicit complete/aborted metadata is reached.

Do not treat a successful story as loop completion, and never send the outer `*yoloop` invocation to a per-story child.

## Architecture continuation

For `*arch-plan`, the response envelope owns the current stage and next action. If it says `ask-user`, ask only the sanitized listed questions. A child stage completion does not select its successor. Overall completion requires every accepted stage and the project-memory checkpoint defined by the server.

## Discovery and migration

Discovery and schema migration solve different problems:

- discovery reads canonical epic/story files and merges their structural representation into state;
- migration converts supported older state shapes to the current schema.

Use the current server/client contract to trigger either. Never use migration as a speculative replacement for discovery.

## Version boundary

Track at least three possible versions separately: installed npm/client version, wrapper/profile version, and server behavior/version. A mismatch is diagnostic context, not automatic proof of incompatibility. Update only in a controlled moment and never over active WIP without authorization.

## Definition of a safe contradiction

“Contradicting the recurring failure” means challenging an unsupported premise with evidence:

- correct the proposed next action after a target error;
- refuse to equate schema migration with discovery;
- refuse to equate local commit with remote delivery;
- refuse to invent a public command from an internal stage;
- stop unsafe ancestry repair or destructive state promotion;
- find safe validation alternatives before declaring infrastructure blockage.

It never means bypassing the server, licensing, security policy, operator intent, or real external blockers.
