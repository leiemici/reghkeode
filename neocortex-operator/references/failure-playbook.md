# Neocortex failure playbook

Use this playbook after preserving the exact sanitized error and determining which layer failed: input, discovery, state, local execution, Git ancestry, remote access, or infrastructure.

| Symptom or code | Likely meaning | Safe response |
|---|---|---|
| `INVALID_YOLOOP_TARGET` | YOLOOP target grammar/path is invalid; Markdown-link syntax and a missing directory slash are common causes. | Keep the failed invocation visible. Resolve the intended path under the project root and propose `@docs/epics/`, `@docs/epics/epic-P1.md`, or a bare epic ID. Do not silently rewrite the original command. |
| `STORY_NOT_FOUND` | The story is absent from structural state, the selected project root is wrong, or discovery did not run. | Verify the file and project root, inspect state only when active policy permits it, then use canonical YOLOOP discovery when authorized. Do not claim `*migrate-state` performs discovery. |
| `EPIC_REQUIRED` from `*refactor` | A story or non-epic target was supplied to an epic-scoped public command. | Supply a verified epic target only if the operator intends standalone refactor. If refactor came from YOLO metadata, execute the authorized internal C-step instead of invoking a public substitute. |
| `EPIC_REQUIRED` from `*arch-architecture` | No `docs/epics/epic-<id>.md` exists yet. The architecture stage is gated by the epic, not the reverse. | Run `*create-epic` first. Observed order: `*arch-prd` → `*create-epic` → `*arch-architecture` → `*arch-review`. See `references/architecture-flow-contracts.md`. |
| `ask-user` halt at `arch-prd` | One or more of the five required PRD facts is missing: `missing-problem`, `missing-actors`, `missing-surfaces`, `missing-acceptance-outcomes`, `project-mode-unproven`. | Supply all five in the resumed payload, not one at a time. Each halt costs a round trip and quota already debited is not refunded. Prefer answering all five in the initial payload. |
| `ux-storybook-adapter-unsupported` / `backendGeneration: blocked` | A stage inapplicable to the project shape was dispatched — commonly a UI or persistence stage against a `non-UI` project. | Not recoverable and not refundable. Choose a narrower entry point next time; for `non-UI`, enter at `*arch-prd` rather than `*arch-plan`. |
| `state.json` rejected on write | `epics[].stories` must be an array of strings, and each top-level story needs `epic_id` (not `epic`). | Correct the shape and resubmit. Do not hand-edit the `state_repair_debt` entries the client adds during reconciliation; they are informational. |
| `recoverable_resume_drift` | State can potentially resume but its current anchor is inconsistent or absent. | When active policy permits state inspection, inspect story status, `last_step`, and completed steps; always inspect permitted Git/file facts. Use the recovery action returned by the server; do not mark the story done. |
| `*commit` created a commit but push failed | The bundled commit-and-push operation partially succeeded; remote delivery did not. | Preserve the commit and keep `committed` separate from `pushed/remote-synced`. Do not repeat or amend the commit blindly. Repair remote access or obtain operator direction, then retry only the failed boundary when authorized. |
| `Repository not found` over HTTPS | Wrong repository URL, missing permission, or missing/incorrect authentication. | Verify the intended `origin` without exposing credentials. Do not switch to an unrelated remote. Ask the operator to repair access when local checks cannot. |
| `Permission denied (publickey)` over SSH | Host connection occurred but the selected SSH identity lacks authorization. | Report an external authentication blocker. Do not generate, replace, or upload keys without explicit authorization. |
| `fatal: refusing to merge unrelated histories` or no merge base | Branch histories do not share the expected base. | Stop branch setup/sync. Never force, reset, or use `--allow-unrelated-histories` merely to advance the pipeline. Ask for the intended ancestry strategy. |
| Dirty worktree before YOLO/setup | Existing WIP may overlap automated edits. | Inventory read-only, preserve all unrelated changes, and isolate only with explicit authorization. Do not stash, discard, or commit another session’s WIP automatically. |
| Docker missing or daemon unavailable | One intended test environment cannot run. It does not prove all validation is impossible. | Check safe local runtimes or isolated temporary services. Never point mutating tests at production or a linked remote database. Classify remaining validation as passed, failed, or not executable. |
| Internal step name appears command-like | A server stage is being mistaken for a public trigger. | Compare with the public menu and current metadata. Execute only the authorized internal mechanism; never invent a trigger. |
| Client exit code 2 | Neocortex is not configured/activated. | Direct the operator to `https://neocortex.sh/portal/login`, then `neocortex activate YOUR-LICENSE-KEY`. Never request the key in chat. |
| Client/server version mismatch | Local wrapper and registered/server behavior may differ. | Record both versions, avoid assumptions based on only one, and plan a controlled update outside active WIP. Do not update during an execution unless authorized. |

## Recovery sequence

1. Freeze claims: state only what actually succeeded.
2. Identify the failed layer and preserve sanitized evidence.
3. Run only read-only local checks allowed by active project policy; never read `.env` or credentials.
4. Compare target grammar and state contracts.
5. Prefer the explicit recovery instruction in the current server envelope.
6. If a material choice remains—branch ancestry, remote identity, destructive repair, infrastructure change—ask the operator.
7. Re-run the smallest failed boundary and verify physical evidence before advancing.

## Anti-patterns

- Repeating the same malformed command without changing the failed premise.
- Dispatching a broad plan command to consume a narrow subset of its stages. `*arch-plan` bills the full 15-stage dispatch even when three stages are used.
- Resuming an `ask-user` halt one answer at a time when the server named every missing fact at once.
- Editing state so the server stops complaining while physical work remains incomplete.
- Treating a hint as proof; for example, using schema migration as story discovery.
- Assuming a public command exists because an internal stage has a similar name.
- Reporting a workflow as complete when a remote, PR, test suite, or merge was not executable.
- Exposing credentials or copying raw private server payloads into documentation.
