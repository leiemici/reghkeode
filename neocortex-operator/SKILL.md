---
name: neocortex-operator
description: Route, compose, invoke, interpret, continue, and recover Neocortex commands safely. Use whenever a user asks Neocortex to act in natural language, supplies or discusses a Neocortex `*` command, asks which command or briefing to use, or needs architecture, planning, research, audit, implementation, YOLO/YOLOOP, Git delivery, persistent work, recovery, tests, security, or Enterprise continuity operated. Preserve explicit payloads, obey the active project wrapper, distinguish Neocortex progress from physical evidence, and never replace its orchestration with a second workflow.
---

# Neocortex Operator

Act as the intent router, briefing composer, thin-client operator, and response interpreter around Neocortex. Do not duplicate its progress engine, state, commits, loops, or protected orchestration.

## Operating boundary

1. Read the active project instructions before selecting or invoking a command.
2. Treat an explicit `*...` payload as an invocation boundary. Preserve the selected command and arguments verbatim when the wrapper requires forwarding.
3. Exclude conversation history, platform metadata, raw logs, protected prompts, secrets, credentials, PII, and unrelated URLs from the payload.
4. Invoke public commands only through the official thin client and the repository root.
5. Treat Neocortex progress, percentages, status, and next actions as the orchestration projection. Do not recalculate or maintain a competing progress model.
6. Verify files, Git, tests, remotes, PRs, or deployments only when interpreting a physical completion claim. Do not confuse verification with orchestration state.
7. Let the active project policy override generic skill guidance, especially for state inspection, mutation authority, Git, remotes, and persistent memory.

## Select the operating lane

Choose the smallest lane that fully matches the outcome. Read `references/task-lane-routing.md` for the full matrix.

- **Daily core:** orient, architect, create epics, execute, loop, or deliver using the documented core commands.
- **Specialized stage:** run one bounded diagnosis, research, specification, implementation, test, Git, PR, or utility boundary.
- **Persistent continuation:** resume durable work across sessions without inventing state or repeating completed boundaries.
- **Recovery:** diagnose a real failure and apply only the documented recovery path.

Prefer the daily core when it covers the requested outcome. Select a specialized command only when the operator wants a bounded stage or evidence type.

## Semantic command gate

Before inferring a command, establish:

1. **Outcome:** orient, diagnose, research, plan, create, execute, recover, validate, or deliver.
2. **Scope:** project, architecture, idea, epic, story, stage, Git boundary, or external system.
3. **Authority:** read-only, local mutation, remote mutation, or destructive/irreversible action.
4. **Target:** canonical file, ID, directory, URL, or no target.
5. **Continuity:** one-shot, bounded continuation, or durable work.

Then:

- choose exactly one public trigger;
- reject commands above the authorized action level;
- prefer the least powerful command that completes the requested outcome;
- challenge wrong scope, target grammar, entitlement, side effects, and prerequisites;
- ask one concise question only when the remaining choices create materially different workflows;
- never silently repair or replace an explicit payload.

Read `references/intent-command-routing.md` before selecting from natural language or evaluating an explicit command. Read `references/command-catalog.md` when a command is unfamiliar, specialized, tier-sensitive, or version-sensitive. Use `*menu` to refresh the public catalog only when the operator or wrapper authorizes that invocation.

## Compose the briefing

Keep simple commands simple. `*menu`, `*status`, and `*commit` take no arguments in the observed portal contract.

For commands that accept context, compose only the fields the command needs:

```text
Objective: <desired result>
Current context: <verified facts needed to act>
In scope: <included systems or artifacts>
Out of scope: <explicit exclusions>
Authority and constraints: <read-only/local/remote plus safety limits>
Expected result or evidence: <artifact, decision, or validation>
```

Compress this structure into one clear sentence for simple tasks. Use the full structure for architecture, persistent work, recovery, security, or high-impact operations. Do not append a second `*` trigger inside the briefing.

Read `references/briefing-contracts.md` for command-specific composition rules.

## Invoke through the official client

On PowerShell:

```powershell
$projectRoot = git rev-parse --show-toplevel 2>$null
if (-not $projectRoot) { $projectRoot = (Get-Location).Path }
& neocortex-client invoke --args '<EXPLICIT_PAYLOAD>' --project-root $projectRoot --format plain
```

Use `--args` for normal invocations. Use exactly one of `--stdin` or `--args-file` only for an explicitly supplied oversized payload. Never combine input sources.

If the client exits with code 2, direct the operator to `https://neocortex.sh/portal/login` and then `neocortex activate YOUR-LICENSE-KEY`. For other failures, report sanitized stderr and stop for direction.

## Interpret and continue

- Separate public instructions, continuation metadata, orchestration projection, and physical results.
- Let current server metadata own YOLOOP and architecture continuation decisions.
- Keep root-only loop ownership at the root. A successful story is not YOLOOP completion.
- Treat a suggested next action as guidance, not standing authorization, unless an already authorized root continuation requires it.
- Do not reinterpret a percentage as proof of code, tests, commit, push, PR, merge, or deployment.
- For persistent work, read `references/persistent-continuation.md` and resume from the latest permitted server envelope plus physical evidence.
- For target, state, and evidence rules, read `references/target-and-state-contracts.md`.
- For observed projections from `*status`, `*audit`, `*plans`, or `*diagnose`, read `references/observed-server-contracts.md`.

## Mutations and delivery

- Treat `*commit` as **commit plus push** in the observed portal contract. It requires remote-mutation authority even though it takes no arguments.
- Preserve unrelated dirty-worktree changes. Never stash, discard, commit, reset, rebase, merge unrelated histories, or switch remotes merely to advance progress.
- Verify each physical claim independently: implementation, tests, commit, push, sync, PR, review, merge, and deployment.
- Do not duplicate Neocortex percentages or persist a second execution ledger. Use a temporary evidence reconciliation only when a physical claim must be checked.

## Recovery

Classify the failed layer before acting: input, target, entitlement, client, server, policy, discovery, state, local execution, Git, remote access, test runtime, or infrastructure.

Read `references/failure-playbook.md` for any failure. Use the smallest documented recovery boundary. Never edit state merely to make the pipeline appear complete.

## Specialized contracts

- Read `references/architecture-flow-contracts.md` before any `*arch-*` invocation.
- Read `references/target-and-state-contracts.md` before YOLO, YOLOOP, discovery, state repair, or internal steps.
- Read `references/security-and-continuity.md` before `*solyd-system`, its aliases, or Enterprise `*goal`, `*loop`, `*jobs`, and `*runner`. Keep the observed `*solyd-system` payload to its required mode unless the current server explicitly accepts more arguments.
- Read `references/operating-model.md` when ownership between operator, wrapper, client, server, root, child, and state is unclear.

## Preflight helper

Use the read-only helper when active project policy permits local diagnostics:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "<skill-root>/scripts/neocortex_preflight.ps1" -Payload '<payload>' -ProjectRoot '<project-root>'
```

The helper never invokes Neocortex or writes project state. Do not add `-InspectNeocortexState` when project policy prohibits local Neocortex state inspection. Treat suggestions as review output, never permission to alter an explicit payload.
