# Persistent continuation

Use this contract for work spanning long executions, multiple stories, interrupted sessions, or durable Enterprise jobs.

## Sources of truth

Use this order:

1. permitted physical facts: files, Git objects, tests, services, and remote responses;
2. the latest sanitized Neocortex envelope and continuation metadata;
3. local Neocortex state only when active project policy permits it;
4. conversation summaries only as leads to verify.

Neocortex owns orchestration progress and percentages. Do not create a second percentage, state machine, or persistent ledger.

## Resume audit

Before resuming mutation:

1. Identify the durable objective and canonical epic/story/stage target.
2. Read active project policy and determine whether local state inspection is allowed.
3. Inspect the current branch and dirty-worktree summary without changing it.
4. Separate pre-existing WIP from work physically attributable to the current target when evidence permits.
5. Identify the latest accepted server continuation and its owner.
6. Verify any claimed completed boundary that affects the next action: tests, commit, push, PR, merge, or deployment.
7. Stop for an operator decision when target ownership, ancestry, remote identity, destructive repair, or side-effect authority is ambiguous.

## Continuation rules

- Reinvoke only when current metadata or an explicit operator request authorizes continuation.
- Keep YOLOOP termination and parallel-wave scheduling at the root.
- Treat child success as one story boundary, not loop completion.
- Preserve successful physical work after partial failure and retry only the smallest failed boundary.
- Do not replay a command merely because the conversation was interrupted.
- Do not commit unrelated WIP to manufacture a clean checkpoint.

## Temporary reconciliation

When a physical completion claim matters, report only the needed distinctions:

```text
Orchestration projection: <server-reported progress/status>
Physical boundary checked: <tests/commit/push/PR/etc.>
Evidence: <command or authoritative response>
Result: confirmed | contradicted | not executable | not checked
Authorized next action: <current envelope or operator instruction>
```

This is a transient reconciliation, not a persistent replacement for Neocortex state.
