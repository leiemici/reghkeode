# Task lane routing

Use this matrix after extracting outcome, scope, authority, target, and continuity.

## Daily core

Prefer the documented daily core when it completes the user's outcome.

| Intent | Command | Guardrail |
|---|---|---|
| List commands and project orientation | `*menu` | No arguments. The menu is a catalog, not proof of state. |
| Inspect pipeline progress | `*status` | No arguments. Treat returned progress as an orchestration projection. |
| Plan or map complete architecture | `*arch-plan` | Requires a detailed project or legacy-system description. |
| Create epics and stories | `*create-epic` | Use a user-story briefing; reference `@docs/architecture/` to cover the architecture. |
| Execute an epic or story end to end | `*yolo` | Prefer a canonical epic file; use a story file for an intentionally isolated story. |
| Execute all stories autonomously | `*yoloop` | Accept epic file, epic directory, or epic ID. Root owns continuation. |
| Defensive authorized security workflow | `*solyd-system` | Enterprise; observed payload takes one supported mode. Establish the authorization boundary separately. MVP active actions can hard-stop. |
| Commit and push pending authorized changes | `*commit` | No arguments; requires remote-mutation authority and dirty-worktree review. |

## Specialized stages

Use a specialized command when the operator explicitly wants one bounded boundary.

| Intent | Candidate family |
|---|---|
| Diagnose existing context or a story | `*diagnose` |
| Research one implementation approach | `*research` |
| Explore or research an undeveloped idea | `*idea-diagnose`, `*idea-research` |
| Produce one architecture artifact | matching `*arch-*` command |
| Write a specification or tasks | `*write-spec`, `*create-tasks` |
| Implement prepared work only | `*implement` |
| Inspect quality or debt | `*audit`, `*tech-debt`, `*qa-scan`, or a named test utility |
| Operate one Git/PR boundary | `*setup-branch`, `*sync`, `*create-pr`, `*review`, `*merge` |
| Recover a classified failure | matching recovery command returned by the server |
| Run durable Enterprise work | `*goal`, `*loop`, `*jobs`, `*runner` |

## Routing rules

1. Do not select `*arch-plan` for a single artifact when a bounded `*arch-*` stage is intended.
2. Do not select `*implement` when the user requests an end-to-end epic or story workflow.
3. Do not select `*yoloop` for one isolated story.
4. Do not select a scanner by the vague word "audit"; identify the evidence requested.
5. Do not use a recovery command as a generic retry.
6. Do not use Enterprise continuity commands as substitutes for root-owned YOLOOP metadata.
7. When a command is absent from the verified catalog, use authorized `*menu` inspection rather than inventing it.
