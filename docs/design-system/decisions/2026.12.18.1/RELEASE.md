# Release 2026.12.18.5

| Field | Value |
|---|---|
| Version | `2026.12.18.5` |
| Date | 2026-12-18 |
| Status | Proposed |
| Previous version | `2026.12.18.4` (PR not yet opened) |
| Git tag | `kind-system/2026.12.18.5` — *not yet created* |
| Codebase at authoring | branch `docs/kind-system-primitives-a1-2026-12-18`, based on `origin/main`; code on `feat/iteration-a1-primitives` at `4ee6ef1` |
| Authored by | Grady Ng with Claude Haiku 5.5 (Claude Code) |

## Summary

Adds the shared primitives and icons that Iteration A1 needs. The code is on `feat/iteration-a1-primitives` and is not merged until this release is accepted.

## Decisions

| # | Decision | Status |
|---|---|---|
| 001 | [Shared primitives and icons for the Iteration A1 screens](001-iteration-a1-primitives.md) | Proposed |

## Files changed

- `docs/the-kind-system/decisions/2026.12.18.5/`: this release, its decision, and `context/`.
- Code (not in this branch): `apps/mobile/src/components/primitives/` and `apps/mobile/src/components/icons/ProtoIcons.js` on `feat/iteration-a1-primitives` at `4ee6ef1`.

## Figures

None.

## Human review record

| Touchpoint | Reviewer | Date | Outcome | Notes |
|---|---|---|---|---|
| 2 — Visual change | pending | | | Design reviewer plus two developers (§0.1). |
| 3 — New component or pattern | pending | | | Standing review session (§0.1). |

## Open gaps

- ActionButton's touch target is 36 pt by default, against the 44 pt iOS guideline.
- Badge seed rows for testers are not added.
- The `#fff` fix is a separate change.
- Previous version `2026.12.18.4` has no PR yet, so it is not linked here.
