# Release 2026.12.18

| Field | Value |
|---|---|
| Version | `2026.12.18` |
| Date | 2026-12-18 |
| Status | Proposed |
| Previous version | [`2026.09.30`](../2026.09.30/RELEASE.md) |
| Git tag | `kind-system/2026.12.18` — *not yet created* |
| Codebase at authoring | branch `feat/iteration-a1-primitives`, based on `origin/ios-build` at `40bcb92`; uncommitted |
| Authored by | Grady Ng with Claude Haiku 5.5 (Claude Code) |

## Summary

Changes how the Kind System is scoped and how its releases work. The Kind System becomes the workflow layer: it defines how Kind's things are built, reviewed and iterated, and where each thing's source of truth lives. The design system is one governed subset. Each component keeps its own decision trail. One release covers one PR. A merge check verifies the release's structure. Measurable principles become tests, starting with two. The grilling session that produced this is in `context/`.

## Decisions

| # | Decision | Status |
|---|---|---|
| 001 | [The Kind System is the workflow layer, and the design system is a governed subset](001-workflow-scope.md) | Proposed |
| 002 | [A registry of governed components](002-component-registry.md) | Proposed |
| 003 | [One release per PR, checked at merge](003-one-release-per-pr.md) | Proposed |
| 004 | [Review depth follows the change](004-review-depth.md) | Proposed |
| 005 | [Measurable principles become tests, one at a time](005-principle-tests.md) | Proposed |
| 006 | [Reviewer roles per component](006-reviewer-roles.md) | Proposed |

## Files changed

- `docs/the-kind-system/decisions/2026.12.18/`: this release, six decisions, and `context/`.
- No core spec, design-token or code files are changed by this release. Applying the core spec edits waits until the release is accepted (see Open gaps).

## Figures

None.

## Human review record

| Touchpoint | Reviewer | Date | Outcome | Notes |
|---|---|---|---|---|
| 1 — Design System change review | pending | | | Governance change; needs an explicit confirmation from a named reviewer (§0.1). |

## Open gaps

- The core spec and README are not edited yet. The §0 rewrite and the registry section wait for acceptance.
- The merge check (decision 003) and the two principle tests (decision 005) are not implemented.
- The Figma and code work for #38 is not covered by this release. It needs its own release when the PR is raised, under decision 003.
- The source-of-truth paths for the pipeline, AI oversight and data components are unconfirmed.
- No design reviewer is named.
