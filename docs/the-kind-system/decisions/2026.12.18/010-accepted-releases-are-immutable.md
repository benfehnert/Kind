# 010. Accepted release folders are immutable

| Field | Value |
|---|---|
| Status | Accepted |
| Reviewed | Ben (owner), 2026-12-18, Touchpoint 1 |
| Release | [`2026.12.18`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | update skill (Must-not: no edits to Accepted folders), merge check (decision 003) |
| Supersedes | — |
| Superseded by | — |

## Context

The update skill already says an agent must not edit an `Accepted` release folder, except for the `Superseded by` back-link. Nothing enforces that. See `context/clarifications.md`, round 5 (Q4).

## Decision

- Once a release is `Accepted`, its folder cannot change, except for adding `Superseded by <version>/<NNN>` to a decision.
- CI fails any PR that edits an accepted folder beyond that line.

## Alternatives considered

- **Rely on the skill's instruction alone.** Rejected. It is advisory, and the record is meant to be auditable.

## Consequences

- **Docs.** None beyond the skill's existing rule.
- **Code.** The CI check is part of decision 003's merge check and is not implemented by this release.
- **Process.** A correction to an accepted release is a new release.

## Sources

- `context/clarifications.md`, round 5 (Q4).
- `docs/the-kind-system/skills/update-kind-system/SKILL.md`, must-not list.

## Open gaps

- How CI detects "the superseded line only" changes is not specified.
