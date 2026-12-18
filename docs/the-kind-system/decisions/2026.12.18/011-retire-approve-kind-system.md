# 011. A release is accepted by its pull request's review, and /approve-kind-system is retired

| Field | Value |
|---|---|
| Status | Accepted |
| Reviewed | Ben (owner), 2026-12-18, Touchpoint 1 |
| Release | [`2026.12.18`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | README "Approving a change"; `skills/approve-kind-system/`; decision 009 of `2026.12.18` |
| Supersedes | — |
| Superseded by | — |

## Context

`approve-kind-system` records a named reviewer's Accept or Reject on each decision in a release. Decision 009 of `2026.12.18` makes a GitHub PR review the sign-off, so the skill duplicates the approval. The owner asked whether the skill is needed (grilling round 6, Q1; see `context/clarifications.md`).

## Decision

- A release becomes `Accepted` only when a named human, who is not one of its authors, approves the release's pull request on GitHub. The approving review is the sign-off.
- `RELEASE.md`'s review table mirrors that review. If they disagree, the GitHub review governs.
- `/approve-kind-system` is retired. Its folder is removed in the pull request that accepts this release.
- This amends decision 009 of this release. The release is `Proposed`, so the amendment is applied when it is accepted.

Exact rule text for the README "Approving a change" section, to replace its current body:

> A release becomes `Accepted` only when a named human, who isn't one of its authors, approves its pull request on GitHub. That approving review is the sign-off. `RELEASE.md`'s review record copies it, and the GitHub review governs if they differ.

## Alternatives considered

- **Keep `/approve-kind-system` as a second record.** Rejected. Two records of one approval can disagree, and the owner asked for it to go.
- **Keep it only for releases with several decisions.** Rejected. Under decision 002 of `2026.12.18.2`, every release has one decision.

## Consequences

- **Docs.** README "Approving a change" is rewritten to the text above, applied at acceptance. Core-doc edits wait for acceptance, as in `2026.12.18`.
- **Code.** `docs/the-kind-system/skills/approve-kind-system/` is removed at acceptance. Not removed by this release.
- **Process.** The reviewer approves the release PR on GitHub. Touchpoint 1 is the reviewer's approval.

## Sources

- `context/clarifications.md`, round 6, Q1.
- `docs/the-kind-system/decisions/2026.12.18/009-review-sign-off-on-github.md`.
- `docs/the-kind-system/README.md`, "Approving a change".

## Open gaps

- Whether the approving review must come from a particular role is still decided by decision 006 of `2026.12.18`, which is not yet enforced.
