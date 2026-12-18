# Release 2026.12.18.5

| Field | Value |
|---|---|
| Version | `2026.12.18.5` |
| Date | 2026-12-18 |
| Status | Proposed |
| Previous version | [`2026.12.18`](../2026.12.18/RELEASE.md) |
| Git tag | `kind-system/2026.12.18.5` — *not yet created* |
| Authored by | Grady Ng with Claude Haiku 5.5 (Claude Code) |

## Summary

Adds decision 012: the Kind System's principles change rarely, and everything else changes through ordinary review. The workflow is split into three layers. Principles (the spec's purpose, scope, binding rules, touchpoints and gates) change only through a release and the named reviewer's approval. Conventions and components change through an ordinary pull request with the component's reviewer. Decision 012 amends decision 003 of `2026.12.18`.

## Decisions

| # | Decision | Status |
|---|---|---|
| 012 | [The Kind System's principles change rarely; everything else changes through ordinary review](012-constitution-and-working-layer.md) | Proposed |

## Files changed

- `docs/the-kind-system/decisions/2026.12.18.5/`: this release and decision 012.
- No core spec, design-token or code files are changed by this release. The core spec edits in decision 012 apply only when this release is accepted.

## Figures

None.

## Human review record

| Touchpoint | Reviewer | Date | Outcome | Notes |
|---|---|---|---|---|
| 1 — Design System change review | Ben (owner) | — | Pending | To be recorded on this release's pull request. |

## Open gaps

- Releases are decided oldest first. This release can't be Accepted until `2026.12.18.2` (PR #48) and `2026.12.18.3` (PR #49) are Accepted, since both are still Proposed.
- Decision 012's own open gaps are listed in its file, including the reviewer for layer 1 changes and the update skill's definition of "governance change".
