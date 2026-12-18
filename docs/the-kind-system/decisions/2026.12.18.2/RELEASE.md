# Release 2026.12.18.2

| Field | Value |
|---|---|
| Version | `2026.12.18.2` |
| Date | 2026-12-18 |
| Status | Proposed |
| Previous version | [`2026.12.18.1`](../2026.12.18.1/RELEASE.md) |
| Git tag | `kind-system/2026.12.18.2` — *not yet created* |
| Codebase at authoring | branch `docs/kind-system-workflow-change-2026-12-18`, based on `origin/main` at `590f12b` |
| Authored by | Grady Ng with Claude Haiku 5.5 (Claude Code) |

## Summary

Each release holds exactly one decision, and each decision is its own pull request. This amends `decisions/README.md` "Model" and does not split the legacy `2026.12.18` folder.

## Decisions

| # | Decision | Status |
|---|---|---|
| 002 | [Each release holds one decision, and each decision is its own pull request](002-one-decision-per-release.md) | Proposed |

## Files changed

- `docs/the-kind-system/decisions/2026.12.18.2/`: this release, its decision, and `context/`.
- No core doc or code file is changed by this release. Changes take effect at acceptance (see Open gaps).

## Figures

None.

## Human review record

| Touchpoint | Reviewer | Date | Outcome | Notes |
|---|---|---|---|---|
| 1 — Design System change review | pending | | | Governance change. The owner has explicitly confirmed it (grilling round 6, Q2). |

## Open gaps

- `2026.12.18` holds ten decisions and is not split by this change. The owner needs to decide how.
- `decisions/README.md` "Model" is amended at acceptance, not now.
