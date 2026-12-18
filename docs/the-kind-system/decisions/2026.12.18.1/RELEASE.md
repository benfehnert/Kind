# Release 2026.12.18.1

| Field | Value |
|---|---|
| Version | `2026.12.18.1` |
| Date | 2026-12-18 |
| Status | Proposed |
| Previous version | [`2026.12.18`](../2026.12.18/RELEASE.md) |
| Git tag | `kind-system/2026.12.18.1` — *not yet created* |
| Codebase at authoring | branch `docs/kind-system-workflow-change-2026-12-18`, based on `origin/main` at `590f12b` |
| Authored by | Grady Ng with Claude Haiku 5.5 (Claude Code) |

## Summary

Retires `/approve-kind-system`. A release is accepted by the approving review of its pull request. This amends decision 009 of `2026.12.18`.

## Decisions

| # | Decision | Status |
|---|---|---|
| 001 | [A release is accepted by its pull request's review, and /approve-kind-system is retired](001-sign-off-is-the-pr-review.md) | Proposed |

## Files changed

- `docs/the-kind-system/decisions/2026.12.18.1/`: this release, its decision, and `context/`.
- No core doc, skill or code file is changed by this release. Changes take effect at acceptance (see Open gaps).

## Figures

None.

## Human review record

| Touchpoint | Reviewer | Date | Outcome | Notes |
|---|---|---|---|---|
| 1 — Design System change review | pending | | | Governance change. The owner has explicitly confirmed it (grilling round 6, Q1). A named reviewer who is not an author must approve on GitHub. |

## Open gaps

- README "Approving a change" and `skills/approve-kind-system/` are changed at acceptance, not now.
- Decision 009 of `2026.12.18` is amended at acceptance of that release, which is still `Proposed`.
