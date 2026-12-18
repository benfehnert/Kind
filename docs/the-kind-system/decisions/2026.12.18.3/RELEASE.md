# Release 2026.12.18.3

| Field | Value |
|---|---|
| Version | `2026.12.18.3` |
| Date | 2026-12-18 |
| Status | Proposed |
| Previous version | [`2026.12.18.2`](../2026.12.18.2/RELEASE.md) |
| Git tag | `kind-system/2026.12.18.3` — *not yet created* |
| Codebase at authoring | branch `docs/kind-system-workflow-change-2026-12-18`, based on `origin/main` at `590f12b` |
| Authored by | Grady Ng with Claude Haiku 5.5 (Claude Code) |

## Summary

`/update-kind-system` is the single entry point for a change to The Kind System. It guides the author, writes the release, and drafts a pull request body that carries the context. Reviewers come from the registry and the touchpoint rules.

## Decisions

| # | Decision | Status |
|---|---|---|
| 003 | [/update-kind-system is the single entry point, and its pull request carries the context](003-update-skill-is-the-single-entry-point.md) | Proposed |

## Files changed

- `docs/the-kind-system/decisions/2026.12.18.3/`: this release, its decision, and `context/`.
- No core doc, skill or code file is changed by this release. Changes take effect at acceptance (see Open gaps).

## Figures

None.

## Human review record

| Touchpoint | Reviewer | Date | Outcome | Notes |
|---|---|---|---|---|
| 1 — Design System change review | pending | | | Governance change. The owner has explicitly confirmed it (grilling round 6, Q3). |

## Open gaps

- Reviewer enforcement by `CODEOWNERS` or CI is not decided.
- The `update-kind-system` skill's step 8 changes at acceptance, not now.
