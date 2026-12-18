# 002. Each release holds one decision, and each decision is its own pull request

| Field | Value |
|---|---|
| Status | Proposed |
| Reviewed | pending |
| Release | [`2026.12.18.2`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | `decisions/README.md` "Model"; decision 003 of `2026.12.18` |
| Supersedes | — |
| Superseded by | — |

## Context

`decisions/README.md` says "A release can hold several unrelated decisions", and `2026.12.18` holds ten. Decision 003 of `2026.12.18` already says one release per PR. The owner asked for one PR per decision, with reviewers added to each (grilling round 6, Q2; see `context/clarifications.md`).

## Decision

- A release holds exactly one decision.
- A decision is one pull request, and that pull request is one release. Its reviewers approve that pull request.
- The `2026.12.18` folder holds ten decisions. It is a legacy bundle. It is not split by this change, and the owner decides how to split it (see Open gaps).

Exact rule text for `decisions/README.md` "Model", replacing the bullet that begins "A **release** is":

> - **A release** is one folder, named for the date the Kind System changed. It holds exactly one decision and the context for it.

## Alternatives considered

- **Keep several decisions per release.** Rejected. It makes one review approve several unrelated choices.
- **Split `2026.12.18` now.** Not done here. It touches ten folders and needs the owner's direction on order and grouping.

## Consequences

- **Docs.** `decisions/README.md` "Model" is amended at acceptance, as above.
- **Code.** None.
- **Process.** A proposal that needs two decisions is two releases and two pull requests.

## Sources

- `context/clarifications.md`, round 6, Q2.
- `docs/the-kind-system/decisions/README.md`, "Model".
- `docs/the-kind-system/decisions/2026.12.18/003-one-release-per-pr.md`.

## Open gaps

- `2026.12.18` holds ten decisions. How to split it, and in what order, is not decided.
