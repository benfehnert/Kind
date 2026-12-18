# Release 2026.12.18

| Field | Value |
|---|---|
| Version | `2026.12.18` |
| Date | 2026-12-18 |
| Status | Proposed |
| Previous version | [`2026.09.30`](../2026.09.30/RELEASE.md) |
| Git tag | `kind-system/2026.12.18` — *not yet created* |
| Codebase at authoring | branch `docs/kind-system-workflow-2026-12-18`, based on `origin/main` at `bc4dd75` |
| Authored by | Grady Ng with Claude Haiku 5.5 (Claude Code) |

## Summary

Changes how the Kind System is scoped and how its releases work. The Kind System becomes the workflow layer: it defines how Kind's things are built, reviewed and iterated, and where each thing's source of truth lives. The design system is one governed subset. Each component keeps its own decision trail. One release covers one PR. A merge check verifies the release's structure. Measurable principles become tests, starting with two. The public record keeps only decision-bearing inputs. Accepted releases are signed tags, sign-off is a GitHub PR review, and accepted folders are immutable. The grilling sessions that produced this are in `context/`.

## Decisions

| # | Decision | Status |
|---|---|---|
| 001 | [The Kind System is the workflow layer, and the design system is a governed subset](001-workflow-scope.md) | Proposed |
| 002 | [A registry of governed components](002-component-registry.md) | Proposed |
| 003 | [One release per PR, checked at merge](003-one-release-per-pr.md) | Proposed |
| 004 | [Review depth follows the change](004-review-depth.md) | Proposed |
| 005 | [Measurable principles become tests, one at a time](005-principle-tests.md) | Proposed |
| 006 | [Reviewer roles per component](006-reviewer-roles.md) | Proposed |
| 007 | [The public record keeps decision-bearing inputs and nothing else](007-public-record-scope.md) | Proposed |
| 008 | [Accepted releases are signed tags, verified by CI](008-signed-release-tags.md) | Proposed |
| 009 | [A reviewer's sign-off is a GitHub PR review](009-review-sign-off-on-github.md) | Proposed |
| 010 | [Accepted release folders are immutable](010-accepted-releases-are-immutable.md) | Proposed |
| 011 | [A release is accepted by its pull request's review, and /approve-kind-system is retired](011-retire-approve-kind-system.md) | Proposed |

## Files changed

- `docs/the-kind-system/decisions/2026.12.18/`: this release, eleven decisions, and `context/`. Decision 011 was moved here from the `2026.12.18.1` proposal.
- No core spec, design-token or code files are changed by this release. Applying the core spec edits waits until the release is accepted (see Open gaps).

## Figures

None.

## Human review record

| Touchpoint | Reviewer | Date | Outcome | Notes |
|---|---|---|---|---|
| 1 — Design System change review | pending | | | Governance change; needs an explicit confirmation from a named reviewer (§0.1). |

## Open gaps

- The core spec and README are not edited yet. The §0 rewrite and the registry section wait for acceptance.
- The merge check (decision 003, extended by decisions 008 to 010) and the two principle tests (decision 005) are not implemented.
- The signing identity for release tags is not chosen (decision 008).
- The Figma and code work for #38 is not covered by this release. It needs its own release when the PR is raised, under decision 003.
- The source-of-truth paths for the pipeline, AI oversight and data components are unconfirmed.
- No design reviewer is named.
- Decision 011 retires `/approve-kind-system` once this release is accepted. The skill's folder is removed in the pull request that accepts it.
- `2026.12.18` is not split into one release per decision. That split is parked (see `context/clarifications.md`, round 6).
