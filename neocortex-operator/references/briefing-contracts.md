# Briefing contracts

Compose the smallest sufficient payload after selecting one public trigger.

## No-argument commands

- `*menu`
- `*status`
- `*commit`

Do not append explanatory text to these observed portal forms. For `*commit`, confirm authority for both commit and push before invocation.

## Architecture

For `*arch-plan`, include project mode, problem, actors, surfaces, stack, functionality, integrations, constraints, acceptance outcomes, and the exact disk boundary. Describe an existing system as it physically exists; do not present a desired rewrite as current architecture.

For a bounded `*arch-*` stage, name the intended artifact and preserve current architecture continuation authority. Read `architecture-flow-contracts.md` first.

## Epic creation

Use:

```text
COMO <persona>, QUERO <capability>, PARA <benefit>, using <verified architecture target and constraints>
```

Reference `@docs/architecture/` in the briefing when the intent is to create all epics and stories derived from the architecture. Do not claim this reference grants permission to modify unrelated paths.

## YOLO and YOLOOP

- `*yolo @docs/epics/epic-P1.md` — preferred end-to-end epic execution.
- `*yolo @docs/stories/P1.01.story.md` — intentionally isolated story execution.
- `*yoloop @docs/epics/epic-P1.md` — one autonomous epic loop.
- `*yoloop @docs/epics/` — discovered epic directory.
- `*yoloop P1` — canonical epic ID.

Do not add a second command as prose. Let current server metadata choose continuation.

## Diagnosis, research, and audit

State the concrete question, current verified facts, permitted read-only surfaces, and desired evidence. Distinguish:

- undeveloped idea: `*idea-diagnose` or `*idea-research`;
- existing story/context: `*diagnose`;
- bounded implementation research: `*research`;
- general status projection: `*audit` as observed;
- specific quality evidence: the matching named scanner or test command.

## Persistent work

Include the durable objective, canonical target, allowed side effects, stop conditions, completion evidence, and any operator-owned decisions. Do not paste prior transcripts. Resume using a fresh sanitized briefing plus the latest permitted server continuation.

## Security

For `*solyd-system`, the observed portal payload contains one supported mode only. Establish the authorized boundary before invocation and enforce it while interpreting instructions; append boundary text only if the current server explicitly documents that grammar. Never imply that passive MVP modes perform active probing, mutation, or retesting. Read `security-and-continuity.md`.
