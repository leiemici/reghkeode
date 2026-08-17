# Security and Enterprise continuity

## Solyd Security System

Observed public trigger: `*solyd-system <mode>`.

Supported modes:

| Mode | Observed MVP boundary |
|---|---|
| `plan` | Passive authorized scope, evidence map, and next actions |
| `passive` | Repository/artifact review without probing or external calls |
| `monitor` | Passive monitoring guidance and detection-control mapping |
| `report` | Public-safe maturity, risk, and remediation reporting |
| `validate-safe` | Active stub; hard-stop until future authorization contracts exist |
| `harden` | Consultative remediation; active changes hard-stop |
| `retest` | Passive retest planning; active retest hard-stops |

Observed aliases: `*security-system`, `*authorized-security`, and `*sec-system`.

Rules:

- Require Enterprise entitlement and one explicit mode.
- Establish the authorized target and boundary outside the payload unless the current server explicitly accepts additional arguments; the observed portal syntax contains the mode only.
- Never turn passive context into permission for active probing, mutation, or external calls.
- Treat an active-stub hard stop as a product boundary, not a failure to bypass.

## Durable Enterprise commands

The public menu lists `*goal`, `*loop`, `*jobs`, and `*runner`. Their presence proves public names and Enterprise tier only; it does not establish detailed grammar or continuation semantics.

Before using one:

1. Confirm the exact durable outcome.
2. Inspect an authorized current `*menu` or server response for grammar.
3. Distinguish durable job continuity from YOLOOP's root-owned epic continuation.
4. Preserve operator stop conditions and authority boundaries.
5. Do not invent persistence files, polling intervals, or runner behavior.
