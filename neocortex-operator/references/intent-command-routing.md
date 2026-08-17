# Intent-to-command routing

Use this reference to select one public Neocortex command from an operator's natural-language objective or to challenge an explicit command that appears mismatched.

## Selection algorithm

1. Rewrite the request as: **verb + object + scope + target + allowed side effects**.
2. Classify the action level:
   - L0: explain or inspect;
   - L1: diagnose, research, audit, or plan;
   - L2: create specifications, epics, stories, or tasks;
   - L3: modify code or project artifacts;
   - L4: commit, synchronize, create/review/merge PRs, deploy, or mutate external systems.
3. Reject every candidate above the operator's authorized action level.
4. Reject candidates with the wrong scope or target grammar.
5. Reject names absent from the public catalog, even if a server-internal step has a similar label.
6. Prefer a dedicated command over a broader autonomous command when the operator asks for one bounded stage.
7. Prefer the orchestrated command when the operator explicitly wants the whole workflow rather than one stage.
8. Ask one clarification when the remaining candidates produce materially different artifacts or side effects.
9. Compose one payload and keep the original objective concise and sanitized.

## Routing matrix

| Operator intent | Primary candidate | Challenge before selection |
|---|---|---|
| Show current pipeline position or next action | `*status` | Do not use execution commands merely to discover status. |
| Show supported commands | `*menu` | This is catalog inspection, not project initialization. |
| Initialize Neocortex for the project | `*init` | Confirm initialization is intended; do not use as generic recovery. |
| Explore whether an undeveloped idea is coherent | `*idea-diagnose` | Distinguish idea discovery from diagnosing an existing story/implementation. |
| Research an undeveloped idea | `*idea-research` | Distinguish idea research from the bounded `*research` pipeline stage. |
| Create an epic from a clear objective | `*create-epic` or `*generate-epic` | Their exact distinction is not established by the supplied menu. Clarify desired workflow or use current server guidance instead of guessing. |
| Plan the full architecture pipeline | `*arch-plan` | Do not select a single architecture stage when the operator wants end-to-end planning. |
| Produce or revise one named architecture artifact | Matching `*arch-*` command | Confirm the requested artifact and current architecture continuation authority. |
| Execute one complete epic or story workflow | `*yolo` | Prefer a canonical epic file; use a story file when isolation is intentional. Do not use YOLO for directory discovery. |
| Execute/discover an epic or epic directory loop | `*yoloop` | Require canonical epic ID/file/directory; root retains loop ownership. |
| Run only one known pipeline stage | Matching individual-stage command | Confirm the operator truly wants a bounded stage rather than full YOLO. |
| Diagnose an existing story or implementation failure | `*diagnose` | Do not confuse with `*idea-diagnose`. Use a story target or concise problem statement accepted by the server. |
| Implement an already prepared story/task | `*implement` | Do not include delivery steps unless separately authorized by the workflow. |
| Commit and push the current authorized work | `*commit` | Takes no arguments in the observed portal contract. Require remote-mutation authority, verify intended changes, and preserve unrelated WIP. |
| Synchronize the intended branch boundary | `*sync` | Verify ancestry and distinguish local sync from remote push. |
| Create, review, or merge a PR | `*create-pr`, `*review`, or `*merge` | Select only the requested lifecycle boundary and require remote evidence. |
| Recover a server-classified blocked workflow | `*fix-blocked` | Use the server's recovery classification; do not treat it as generic retry. |
| Resolve an actual branch conflict | `*resolve-conflicts` | Confirm a real conflict and safe ancestry; do not use for unrelated histories. |
| Close an otherwise completed epic | `*finalize-epic` | Verify completion evidence; do not use to conceal incomplete stories. |
| Refresh durable project memory | `*update-memory` | Confirm active project policy permits the memory mechanism. |
| Inspect general quality or debt | `*audit`, `*tech-debt`, `*qa-scan`, or specialized test command | Select by the exact requested evidence; do not run every scanner by default. |
| Review UI/UX architecture or a live application | `*ui-ux-review` | Keep architecture path/URL and review objective sanitized and explicit. |
| Migrate legacy state schema | `*migrate-state` | Use only for schema migration; never present it as story discovery. |

## Explicit-command challenge

When a prompt already contains a `*` command, test it with these questions:

1. Does the command's action verb match the requested outcome?
2. Is its scope project, idea, epic, story, stage, or remote lifecycle—and does that match the target?
3. Is the target canonical and known to exist when filesystem evidence is permitted?
4. Does the command perform more mutation than requested?
5. Is it public, or was it inferred from an internal server step?
6. Does it require prior structural state, discovery, ancestry, entitlement, or external access?
7. Would a nearby command cause a materially different workflow?

Classify the result:

- **MATCH** — command, scope, target, and authority align;
- **MATCH WITH WARNING** — command aligns but an environmental/state prerequisite is unverified;
- **AMBIGUOUS** — more than one command remains plausible and the choice matters;
- **MISMATCH** — the supplied command conflicts with intent, scope, target, or authority;
- **UNKNOWN CONTRACT** — the menu proves the command exists but not enough behavior is known to choose safely.

Never convert `MISMATCH` or `UNKNOWN CONTRACT` into an invented correction. Recommend a candidate with the reason, then respect the active wrapper's explicit-payload rule.

## Payload composition

Compose a payload as:

```text
<one public *command> <canonical target when required> <sanitized objective/constraints when accepted>
```

- Place one trigger at the beginning.
- Preserve the operator's actual business objective; remove conversational filler and ambient metadata.
- Include only arguments known or explicitly accepted by the current server contract.
- Prefer canonical `@docs/...` targets over Markdown links.
- Do not append another `*command` as prose, a fallback, or a desired next step.
- Do not paste raw transcripts, credentials, private URLs, or protected server output.

## High-risk confusion pairs

| Confusion | Correct distinction |
|---|---|
| `*idea-diagnose` vs `*diagnose` | Undeveloped idea versus existing story/implementation pipeline stage. |
| `*idea-research` vs `*research` | Idea discovery versus bounded execution-stage research. |
| `*yolo` vs `*yoloop` | One epic/story end-to-end execution versus root-owned autonomous epic loop/discovery. |
| `*migrate-state` vs YOLOOP discovery | Schema conversion versus filesystem discovery/merge. |
| `*implement` vs `*yolo` | One implementation boundary versus complete story orchestration. |
| `*commit` vs `*sync` | Commit plus push versus synchronization with main; verify both remote delivery and ancestry evidence. |
| `*fix-blocked` vs repeated failing command | Server-authorized recovery versus blind retry. |
| Public `*refactor` vs internal refactor-suggestion step | Epic-scoped public command versus server-authorized internal stage. |
