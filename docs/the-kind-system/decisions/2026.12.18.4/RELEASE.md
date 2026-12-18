# Release 2026.12.18.4

| Field | Value |
|---|---|
| Version | `2026.12.18.4` |
| Date | 2026-12-18 |
| Status | Proposed |
| Previous version | `2026.12.18.3` (PR #49, not yet on `main`) |
| Git tag | `kind-system/2026.12.18.4` — *not yet created* |
| Codebase at authoring | branch `docs/kind-system-release-2026-12-18-4`, based on `origin/main` |
| Authored by | Grady Ng with Claude Haiku 5.5 (Claude Code) |

## Summary

Allows the author of a Kind System release pull request to approve it. This changes Touchpoint 1 for Kind System changes only. Code under `apps/` is unchanged.

## Decisions

| # | Decision | Status |
|---|---|---|
| 001 | [Authors may approve Kind System release pull requests](001-allow-author-self-review.md) | Proposed |

## Files changed

- `docs/the-kind-system/decisions/2026.12.18.4/`: this release, its decision, and `context/`.
- No core doc, skill or code file is changed by this release. Changes take effect at acceptance (see Open gaps).

## Figures

None.

## Human review record

| Touchpoint | Reviewer | Date | Outcome | Notes |
|---|---|---|---|---|
| 1 — Design System change review | pending | | | Governance change. The owner has confirmed it (grilling round 7). Accepting this release needs a reviewer who is not an author, under the rules as they stand before it is accepted. |

## Open gaps

- The author-approval rule is recorded in the review table as "self-review" so the record shows it. Whether that is enough for an auditable record is open.
- Section 0.1 and decision 011 of `2026.12.18` are changed at acceptance, not now.
