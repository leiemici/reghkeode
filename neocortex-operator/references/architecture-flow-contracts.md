# Architecture flow contracts

Observed against Neocortex **v4.63.15 Enterprise** on 2026-08-04, running a greenfield `non-UI` project (a markdown/YAML repository with no build, no database, and no interface). These are observations, not promises for future server versions. Re-verify after an upgrade.

The execution contracts elsewhere in this skill are mature; the `*arch-*` family was under-documented. This file covers it.

## Stage ordering: the epic precedes the architecture

`*arch-architecture` fails with `EPIC_REQUIRED` when no `docs/epics/epic-<id>.md` exists. The failure playbook previously listed `EPIC_REQUIRED` only for `*refactor`; it also gates the architecture stage.

The observed working order is:

```text
*arch-prd  →  *create-epic  →  *arch-architecture  →  *arch-review
```

This is counter-intuitive — the operator expects to architect and then slice into epics. Do not plan a route that reaches `*arch-architecture` before an epic file physically exists. Verify with `*status` (epic count) or a filesystem check before invoking.

`*update-memory`, which produces `NEOCORTEX.md`, is a **separate terminal stage, not a step of any route.** Approving a narrow set of stages to save quota silently excludes it, and the project stays without canonical memory — so the next session re-asks what was already decided. Invoke it explicitly after the last architecture stage; it costs roughly one quota unit and synthesizes durable decisions and paths rather than copying documents.

When invoking it late, restate what changed since the last stage ran. The memory is only as good as the facts available at the moment of synthesis, and a route that halted mid-way leaves the server unaware of anything the operator implemented in between.

### `refresh-memory` writes far beyond `NEOCORTEX.md`

The automatic memory writer is not scoped to the memory file. A `--dry-run` against a repository with hand-authored instruction files showed it would:

- **overwrite `AGENTS.md` and `CLAUDE.md` as `managed-wrapper`** — destroying hand-written instructions, including the `AGENTS.md`-as-source plus `CLAUDE.md`-as-pointer pattern that makes a workspace readable by both Claude Code and Codex;
- generate wrappers for platforms the project does not use: `.cursor/rules/`, `.github/copilot-instructions.md`, `.gemini/`, `.codex/`, `.opencode/`, `.agent/`, `KIMI.md`;
- write `~/.openclaw/skills/neocortex/SKILL.md` — **outside the repository entirely**, in the user's home directory.

Rules:

- **Never run `refresh-memory` without `--dry-run` first**, and read the full file list before proceeding. A stated project root does not bound it to that root.
- On a project with hand-authored `AGENTS.md` or `CLAUDE.md`, prefer maintaining `NEOCORTEX.md` by hand and record that choice as a project convention, so a later session does not "fix" the missing wrappers.
- If the wrappers are genuinely wanted, run it in a throwaway repository first and port only the desired files.

On Windows without Developer Mode, the dry-run may fail creating test symlinks under `.neocortex/tmp/` with `EPERM`. That is harmless, and it explains why `CLAUDE.md` and `GEMINI.md` get classified as `compatibility-materialized-fallback` rather than symlinks.

## Quota: `*arch-plan` bills the whole plan, not the stages you use

`*arch-plan` dispatches a **15-stage plan and debits quota for the dispatch**, not per stage consumed. One observed invocation debited **13 quota units**, then halted at stage 1 (`arch-prd`) awaiting operator input. Resuming does not recover the debit.

| Project shape | Entry point | Reason |
|---|---|---|
| `non-UI`, docs/config repository | `*arch-prd` directly | Skips the full-plan dispatch |
| Greenfield app with UI and persistence | `*arch-plan` | The broad plan is actually consumed |
| Adding one dimension to an existing design | The single `*arch-*` stage | Least powerful command that matches |

**Re-verified 2026-08-17 against a `brownfield` Tauri + React + Rust app — the table's
first row does not generalise.** Entering directly through `*arch-prd` **also debited 13
units**: the envelope returned `archPlan.execution: {totalStages:15, eligibleStages:15,
skippedStages:0, quotaUnits:13}`. The cheap route observed on a `non-UI` repository comes
from stage *ineligibility*, not from the entry command — where every stage is eligible,
the server dispatches the whole plan no matter which `*arch-*` name you use.

Practical consequence: **there is no cheap `*arch-*` entry point on a project with UI.**
Decide whether 13 units are worth it before invoking. If they are, exploit the plan you
already paid for: each stage's `stepId` comes back in `stages[].stepId`, so later stages
resume without a second dispatch.

The dispatch also ignores a filename requested in the payload. A payload naming
`prd-absorcao-v160.md` still returned `artifacts: ["docs/architecture/prd.md"]`. **Back up
an existing `prd.md` before invoking**, and constrain the write boundary again in the
prompt handed to the executing agent — the envelope is not the boundary.

For a `non-UI` project, these stages are inapplicable and some are refused by the server anyway — observed responses included `ux-storybook-adapter-unsupported` and `backendGeneration: blocked`:

`*arch-database` · `*arch-design-system` · `*arch-ux-design` · `*arch-performance` · `*sync-openapi` · `*generate-pacts` · `*verify-pacts`

Refusal does not refund a dispatch already billed. Choose the entry point before invoking, not after.

## The five blocking questions

`*arch-prd` halts with `ask-user` and a fixed set of gaps. Every observed halt used these five:

| ID | Gap code | What satisfies it |
|---|---|---|
| Q-001 | `missing-problem` | The problem or risk in one sentence, **with no solution inside it** |
| Q-002 | `missing-actors` | Who maintains, operates, and uses it. Named roles, not "users" |
| Q-003 | `missing-surfaces` | Packages, commands, docs, APIs, UI states, runtime boundaries affected |
| Q-004 | `missing-acceptance-outcomes` | Observable outcomes proving usefulness. Verifiable, not adjectives |
| Q-PROJECT-MODE-001 | `project-mode-unproven` | `greenfield` \| `brownfield` \| `hybrid` \| `non-UI` — no "TBD" |

**Answer all five in the initial payload.** Each halt costs a full round trip, and the operator is usually the only source for Q-002 and Q-004. When composing a payload for any `arch-*` entry point, check the five before invoking; if the operator has not supplied one, ask for it in the same turn rather than discovering it through a server halt.

A single-actor project is a design fact worth stating explicitly. One observed PRD recorded "one human actor holding capture, maintenance, and consumption" and the server derived the consequence: no approval flow, no permissions, no notifications.

## `state.json` shape for hand-written epics

When an epic and state are authored outside the pipeline, the client rejects malformed shapes. Two rejections were needed to converge:

| Field | Required shape | Common error |
|---|---|---|
| `epics[].stories` | Array of **strings** (story IDs) | Array of objects |
| `stories.<id>.epic_id` | Key named `epic_id` | Key named `epic` |

The top-level `stories` map is the structure external tooling reads. The client's automatic reconciliation may add `total_stories` / `completed_stories` and record `epic_aggregate_reconciled` entries under `state_repair_debt`. That debt is informational — do not treat it as a failure, and do not hand-edit it away.

## Composing the briefing payload

`*diagnose` and `*idea-diagnose` accept free-form context, not only a story target. Observed behavior worth exploiting: **the server verifies claims against the filesystem and corrects the briefing.** One briefing stated "6 skills" in a directory that had 15; the response flagged the discrepancy and revised its own conclusions.

This makes payload composition consequential:

- **Give real absolute paths, not descriptions.** They get read. A described directory cannot be verified; a path can.
- **Mark settled decisions explicitly** — "decided, do not reopen" — or the response re-litigates them and spends the round trip on rediscovery.
- **State the return shape wanted.** Asking for "the schema, not prose" produced schemas; asking openly produced essays.
- **Declare the write boundary.** "You structure, I write the files" was respected across several invocations. When artifacts the pipeline itself owns are needed — `docs/epics/`, `.neocortex/state.json`, `docs/architecture/` — authorize those specifically; a blanket no-write instruction blocks stages that cannot proceed without them.
- **Bound the disk scope explicitly.** Because the server reads real paths, an unbounded briefing pulls in directories the operator never scoped — sibling workspaces, legacy projects, unrelated repositories. State the boundary as a rule ("scope is `<root>` and nothing outside it"), not as an omission. An observed session had to retract work after a neighbouring workspace was drawn into the design unasked.
- **Carry corrections forward.** A resumed agent retains its transcript; restating the correction once prevents the superseded premise from resurfacing. When a correction narrows scope, repeat the new boundary in every subsequent message of that session — the earlier, wider briefing is still in the transcript and will otherwise keep informing the answers.

Treat the returned analysis as a peer review, not an oracle. Observed corrections were substantive and verifiable on disk — and two of them invalidated premises the operator had already accepted.

## Verifying the route afterwards

`*arch-review` reports convergence between documented architecture and implemented code, but it is an assessment, not proof. Apply the standing evidence hierarchy: check that each file it claims to have written exists, and that any format it specifies is actually parseable by the tools that will consume it.

A specific check that paid off: architecture documents written by the pipeline and code written by the operator can converge in prose while diverging in encoding. Read written JSON/YAML back with the same reader the project uses before recording the stage as complete.
