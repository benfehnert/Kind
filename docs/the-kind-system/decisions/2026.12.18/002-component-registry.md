# 002. A registry of governed components

| Field | Value |
|---|---|
| Status | Accepted |
| Reviewed | Ben (owner), 2026-12-18, Touchpoint 1 |
| Release | [`2026.12.18`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | new registry section in `the-kind-system.md` |
| Supersedes | — |
| Superseded by | — |

## Context

Under decision 001, each governed component needs a known source of truth, a decision trail and reviewer roles. Nothing lists them today. See `context/clarifications.md`, round 2 (Q5) and round 4 (Q11).

## Decision

The core spec holds one registry with a row per component. Each row gives:

- the source-of-truth path;
- the decision-trail path;
- the reviewer roles.

Initial rows:

| Component | Source of truth | Decision trail | Reviewer roles |
|---|---|---|---|
| Design system | `apps/mobile/src/theme/`, `apps/mobile/src/components/primitives/` | `docs/design-system/decisions/` | Design reviewer; fallback Kind-readiness owner |
| Exploration pipeline | to be confirmed in its own spec | its own trail, to be named | Protocol Review Board |
| AI oversight | to be confirmed in its own spec | its own trail, to be named | Kind-readiness owner |
| Data and de-identification | to be confirmed in its own spec | its own trail, to be named | DPO sign-off |

## Alternatives considered

- **Infer the registry from folder names.** Rejected. Source-of-truth paths are not always folders, and the reviewer roles need a human-written mapping.

## Consequences

- **Docs.** A new registry section in `the-kind-system.md`. The pipeline and AI oversight rows point to documents that this release does not yet create.
- **Code.** None in this release. The merge check in decision 003 reads this registry.
- **Process.** A change to a registered component needs a release that names its trail.

## Sources

- `context/clarifications.md`, rounds 2 and 4.
- `decisions/2026.09.29.1/` for the existing reviewer roles.

## Open gaps

- The source-of-truth paths for the pipeline, AI oversight and data components are unconfirmed.
