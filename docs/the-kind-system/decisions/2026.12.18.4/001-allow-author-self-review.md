# 001. Authors may approve Kind System release pull requests

| Field | Value |
|---|---|
| Status | Proposed |
| Reviewed | pending |
| Release | [`2026.12.18.4`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | Section 0.1 Touchpoint 1; decision 011 of `2026.12.18`; decision 009 of `2026.12.18` |
| Supersedes | — |
| Superseded by | — |

## Context

Touchpoint 1 currently requires a reviewer who is not the change's author. The owner asked for author self-review in the PR-based process (grilling round 7; see `context/clarifications.md`). The owner's answer is "Allow self-review".

## Decision

- For a Kind System release pull request, meaning a change under `docs/the-kind-system/`, the author may give the approving review.
- A self-approved release records that in its review table, with the reviewer named as the author and the note "self-review".
- Code changes under `apps/` keep Touchpoint 1's rule. The reviewer must not be the author.
- This amends Touchpoint 1 in Section 0.1, the rule in decision 011 of `2026.12.18`, and the reviewer rule in decision 009 of `2026.12.18`, for Kind System release pull requests only.

Exact rule text for Section 0.1, Touchpoint 1, to add after its current sentence:

> For a Kind System release pull request (a change under `docs/the-kind-system/`), the author may give the approving review. The release's review record must then say "self-review".

## Alternatives considered

- **Keep the rule that the reviewer is not the author.** Not chosen. The owner asked for self-review.
- **Allow self-review for all changes, including code.** Not chosen. Touchpoint 1 covers code merges to the design system, and the owner's answer was scoped to Kind System releases.

## Consequences

- **Docs.** Section 0.1 changes at acceptance of this release. That is a governance change to a touchpoint, and it needs an explicit confirmation.
- **Code.** None.
- **Process.** A Kind System release PR may be approved by its author, and the review record must say so.

## Sources

- `context/clarifications.md`, round 7, Q1.
- `docs/the-kind-system/the-kind-system.md`, Section 0.1, Touchpoint 1.

## Open gaps

- Whether "self-review" in the record is enough for an auditable trail, given the goal in `2026.12.18` decision 007, is not decided.
- The scope reading in `context/clarifications.md` is the agent's, and the owner has not yet confirmed it.
