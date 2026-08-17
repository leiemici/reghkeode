# Neocortex public command catalog

Observed from `*menu` on 2026-08-11 against Neocortex v4.60.18 Enterprise. The authenticated portal documents eight daily commands in detail; the menu exposes the broader specialized catalog. Refresh through an authorized `*menu` after version changes.

## Daily documented core

| Command | Purpose | Tier | Observed argument contract |
|---|---|---|---|
| `*menu` | Command and project orientation | FREE | No arguments |
| `*status` | Pipeline state and progress | FREE | No arguments |
| `*arch-plan` | Plan or map complete architecture | FREE | Detailed description required |
| `*create-epic` | Create epics and stories | FREE | User-story briefing required |
| `*yolo` | Execute epic or story end to end | PRO | Epic file preferred; story file accepted |
| `*yoloop` | Autonomous epic execution | PRO | Epic file, epic directory, or epic ID |
| `*solyd-system` | Defensive authorized workflow | ENT | Explicit supported mode required |
| `*commit` | Commit and push pending changes | FREE | No arguments |

## Architecture

`*arch-prd`, `*arch-architecture`, `*arch-api-contracts`, `*arch-api-integrations`, `*arch-database`, `*arch-security`, `*arch-design-system`, `*arch-ux-design`, `*arch-review` (FREE); `*arch-performance`, `*arch-testing`, `*arch-infrastructure`, `*arch-fitness-functions` (PRO).

## Planning and full execution

`*idea-diagnose`, `*idea-research`, `*generate-epic` (FREE); `*exec`, `@epic-{id}` (PRO).

## Individual stages

`*setup-branch`, `*diagnose`, `*research`, `*write-spec`, `*create-tasks`, `*implement`, `*commit`, `*sync`, `*create-pr`, `*merge` (FREE); `*review` (PRO).

## Recovery

`*fix-blocked`, `*finalize-epic`, `*resolve-conflicts`, `*update-memory` (FREE); `*refactor` (PRO).

## Utilities and quality

- FREE: `*cleanup`, `*audit`, `*tech-debt`, `*menu`, `*plans`, `*billing`, `*subscribe`, `*migrate-state`, `*sync-openapi`, `*verify-pacts`.
- PRO: `*qa-scan`, `*policy-audit`, `*mutation-test`, `*generate-pacts`, `*property-test`, `*chaos-plan`, `*ui-ux-review`.
- ENTERPRISE: `*solyd-system`, `*goal`, `*loop`, `*jobs`, `*runner`.

## Catalog constraints

- A menu entry proves a public name and displayed tier, not complete grammar or current entitlement.
- Portal detail is stronger evidence for the eight documented command forms than a one-line menu description.
- Do not derive public commands from internal step names.
- Do not treat similar names as interchangeable.
- `*commit` includes push; never route it as a local-only operation.
- `*yolo` accepts an epic or story file; prefer the epic unless isolation is intentional.
- `*yoloop` includes server-defined safety mechanisms such as caps, cooldown, and kill switch. Do not implement competing controls.
- Use the current thin-client response as continuation authority.
