# 009. A reviewer's sign-off is a GitHub PR review

| Field | Value |
|---|---|
| Status | Accepted |
| Reviewed | Ben (owner), 2026-12-18, Touchpoint 1 |
| Release | [`2026.12.18`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | release review record (`RELEASE.md`), Human review record |
| Supersedes | — |
| Superseded by | — |

## Context

Each release has a human review table in `RELEASE.md`, which anyone with write access could edit. Nothing outside the file records who signed off. See `context/clarifications.md`, round 5 (Q3).

## Decision

- A reviewer's approval is a GitHub PR review on the release's PR, from a named account that is not an author.
- `RELEASE.md`'s review table copies the reviewer, date and outcome from that GitHub review.
- If the table and the GitHub review disagree, the GitHub review governs and the table is corrected.

## Alternatives considered

- **Keep sign-off only in `RELEASE.md`.** Rejected. Anyone who can edit the file can edit the sign-off.

## Consequences

- **Docs.** The Human review record section says the GitHub review is the source of truth.
- **Code.** The merge check (decision 003) reads the PR's approvals. Not implemented by this release.
- **Process.** `/approve-kind-system` records decisions on the PR, and the reviewer approves on GitHub.

## Sources

- `context/clarifications.md`, round 5 (Q3).

## Open gaps

- Whether the approving review must come from a specific role (see decision 006) is not yet enforced.
