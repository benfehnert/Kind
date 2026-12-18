# 008. Accepted releases are signed tags, verified by CI

| Field | Value |
|---|---|
| Status | Accepted |
| Reviewed | Ben (owner), 2026-12-18, Touchpoint 1 |
| Release | [`2026.12.18`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | release tagging (README "Approving a change", update skill step 7), merge check (decision 003) |
| Supersedes | — |
| Superseded by | — |

## Context

Each release names a git tag `kind-system/<version>`, but no tag exists yet and the commits are not signed. Nothing proves a release is unchanged since acceptance. See `context/clarifications.md`, round 5 (Q2).

## Decision

- When a release is accepted, its `kind-system/<version>` tag is created as a signed tag.
- CI verifies the tag's signature for every accepted release and fails if the tag is missing or invalid.
- Existing unsigned commits are not rewritten.

## Alternatives considered

- **Unsigned tags.** Rejected. An unsigned tag proves nothing about who created it.
- **Rewrite history to sign earlier commits.** Rejected. It would change the record it is meant to protect.

## Consequences

- **Docs.** The README's "After it's committed, tag it" line becomes "tag it with a signed tag".
- **Code.** The CI check is part of decision 003's merge check and is not implemented by this release.
- **Process.** The approving reviewer or a maintainer creates the signed tag. An agent does not create tags.

## Sources

- `context/clarifications.md`, round 5 (Q2).
- Repository state checked 2026-12-18: no `kind-system/*` tags exist, and commit `8194b27` is unsigned.

## Open gaps

- Which key or signing identity is used for release tags is not chosen.
