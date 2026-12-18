# 006. Reviewer roles per component

| Field | Value |
|---|---|
| Status | Accepted |
| Reviewed | Ben (owner), 2026-12-18, Touchpoint 1 |
| Release | [`2026.12.18`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | registry in `the-kind-system.md` (decision 002) |
| Supersedes | — |
| Superseded by | — |

## Context

The 2026.09.29.1 release already names three reviewers for protocol, AI and data components. The design system has no named reviewer. See `context/clarifications.md`, round 4 (Q11).

## Decision

- Protocol and data components keep their existing roles: the Protocol Review Board, the Kind-readiness owner and DPO sign-off, as decided in 2026.09.29.1.
- The design system gets a design reviewer. The Kind-readiness owner is the fallback when no design reviewer is available.

## Alternatives considered

- **A single reviewer for every component.** Rejected. Protocol and data changes need the roles that 2026.09.29.1 already defined.

## Consequences

- **Docs.** The registry rows in decision 002 use these roles.
- **Code.** None.
- **Process.** A design reviewer has to be named before the design system's first release under this workflow.

## Sources

- `decisions/2026.09.29.1/001-protocol-review-board.md`, `002-kind-readiness-owner.md`, `003-dpo-protocol-signoff.md`.

## Open gaps

- No design reviewer is named yet. The Kind-readiness owner is the fallback until one is.
