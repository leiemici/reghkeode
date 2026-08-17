# Observed server contracts

These facts were observed against Neocortex v4.60.18 Enterprise on 2026-08-03, and re-confirmed against **v4.63.15 Enterprise on 2026-08-04**. The authenticated portal and `*menu` reported v4.60.18 again on 2026-08-11. Track client, wrapper, portal, and server versions separately; these observations guide interpretation only.

For the `*arch-*` family — stage ordering, quota shape, the five blocking PRD questions, and hand-authored `state.json` — read `architecture-flow-contracts.md`.

## Read-only probes

| Invocation | Observed result | Operator rule |
|---|---|---|
| `*status` | Returns a `state-summary` projection: totals, active references, bounded recent stories, and a proposed next action. It may omit all individual stories. | Use it to orient, never to prove Git branch, implementation, test, or remote state. |
| `*audit` | Resolved to `audit` but returned the same status-style summary projection. | Do not assume it performs an independent deep audit; request the exact scanner when specific evidence is needed. |
| `*plans` | Returns entitlement/features and service limits. | Use only for plan capability, not pipeline diagnosis or execution authority. |
| `*diagnose @docs/stories/<id>.story.md` | Is read-only and returns an observability projection, including phase, cursor, a suggested next safe action, and lock state. | A suggested next action does not authorize execution. `lockState: unknown` blocks destructive or concurrent work until the owner is verified. |
| `*diagnose "<free text>"` | Resolves as read-only context analysis; a story target is not required. Observed to verify briefing claims against the filesystem and correct them. | Supply real absolute paths rather than descriptions — they get read. Treat the returned analysis as peer review, not an oracle; verify its claims like any other. |
| `*menu` | Returns the full public trigger catalog with tier, plus a state snapshot that may report `projected` counts on an uninitialized project. | `projected` is not evidence of existing epics or stories. Confirm with a filesystem check before routing a stateful command. |

## Reconciliation rule

When server data conflicts with or omits local reality, preserve the distinction:

1. Inspect Git, unresolved index entries, files, tests, and remote responses as appropriate.
2. Report the discrepancy as an unverified projection; do not edit server state to conceal it.
3. Ask for authorization or use the server's documented recovery path before resuming a mutating workflow.
