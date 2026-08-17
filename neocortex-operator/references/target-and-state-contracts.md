# Target, discovery, step, and state contracts

## Invocation payload

Select only the explicit user-intended Neocortex command and arguments. Preserve those bytes as the `--args` value for normal invocations. Ambient context is never payload.

Use exactly one input source:

- `--args <string>` for normal invocations;
- `--stdin` for explicitly supplied oversized input piped as UTF-8;
- `--args-file <path>` for an explicitly supplied oversized UTF-8 file.

Always pass the correct `--project-root`; filesystem discovery and project state are root-sensitive.

## Verified canonical targets

### Epic or story execution

Prefer an epic file for end-to-end execution:

```text
*yolo @docs/epics/epic-P1.md
```

Use a story file when intentional isolation is required:

```text
*yolo @docs/stories/P1.02.story.md
```

A Markdown link such as `[P1.02.story.md](docs/stories/P1.02.story.md)` is presentation syntax, not the canonical target. Even if one layer normalizes it, do not depend on that behavior.

### Epic loop execution and discovery

Use one of:

```text
*yoloop @docs/epics/
*yoloop @docs/epics/epic-P1.md
*yoloop P1
```

For a directory, retain the trailing slash. The discovery hook resolves a real filesystem path; a Markdown link string can fail path resolution and discovery without producing the failure the operator expected.

`*yoloop` owns epic/story filesystem discovery in the observed v4.60.18 client flow. `*yolo` accepts epic or story files but does not provide YOLOOP's directory discovery contract.

### State migration

`*migrate-state` converts supported legacy state schema into the current schema. It is not an epic/story reindex or filesystem discovery command. Never recommend it as the remedy for missing discovered stories unless the server explicitly identifies a schema migration problem.

### Standalone refactor

The observed public `*refactor` command is epic-scoped. Prefer an epic file target or another epic target explicitly accepted by the server. Do not pass a story target and do not synthesize `*refactor-suggest` from an internal YOLO step name.

## Public commands versus internal C-steps

The public menu is an invocation API. A YOLO envelope may additionally authorize internal stages. These are not automatically public commands.

Observed canonical public-facing C-step identifiers include:

| Stage | Canonical step ID |
|---|---|
| Setup branch | `step-c-01-setup-branch` |
| Diagnose | `step-c-02-diagnose` |
| Research | `step-c-03-research` |
| Write spec | `step-c-04-write-spec` |
| Create tasks | `step-c-05-create-tasks` |
| Implement | `step-c-06-implement-tasks` |
| Validate tests | `step-c-065-validate-tests` |
| Property tests | `step-c-066-property-tests` |
| Update project memory | `step-c-07-update-project-memory` |
| Commit/push | `step-c-08-commit-push` |
| Sync main | `step-c-09-sync-main` |
| Create PR | `step-c-10-create-pr` |
| Review PR | `step-c-11-review-pr` |
| Merge PR | `step-c-12-merge-pr` |
| QA gate | `step-c-13-qa-gate` |
| Refactor suggestion | `step-c-14-refactor-suggest` |

Do not persist transient hashed IDs returned in one envelope as durable step identifiers. Do not execute protected step bodies outside the mechanism authorized in current metadata.

## State is a record, not proof

After a meaningful step, inspect `.neocortex/state.json` read-only only when active project policy permits local Neocortex state inspection, then compare it with physical evidence. If local instructions prohibit using persistent Neocortex state, omit this inspection and rely on permitted physical facts plus current sanitized server output. Relevant fields can include story status, `last_step`, and `steps_completed`, but schema details must be taken from the installed client/current server.

Apply these rules:

- Never mark a step complete because it was intended or attempted.
- Never translate local `committed` into `pushed`, `synced`, PR-created, reviewed, or merged.
- Never use a state edit to conceal a failed external operation.
- If state contains projections or summaries, do not treat them as canonical persisted facts unless the current schema documents them.
- If a story is `blocked` without a valid resume anchor, report resume drift; do not infer functional completion.
- A server classification such as `recoverable_resume_drift` means recovery may be possible. It does not prove requirements, tests, or Git delivery are complete.

## Evidence ledger

Track each claimed result independently:

| Claim | Minimum evidence |
|---|---|
| Story file exists | Resolved path exists under the selected project root |
| Implementation complete | Requirement-by-requirement inspection plus relevant validation |
| Tests pass | Named command, exit success, and applicable environment |
| Commit exists | Local commit object and intended diff |
| Push/remote sync succeeded | Intended remote accepted intended ref |
| Local branch sync succeeded | Verified local ancestry/ref relationship after the stated sync operation |
| PR exists | Hosting service response/URL for the intended repository |
| Merge succeeded | Hosting service or remote refs confirm merged state |

When evidence conflicts with state, preserve both observations and repair through a server-authorized recovery path. Never fabricate alignment.
