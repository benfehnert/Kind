# 004. Review depth follows the change

| Field | Value |
|---|---|
| Status | Accepted |
| Reviewed | Ben (owner), 2026-12-18, Touchpoint 1 |
| Release | [`2026.12.18`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | §0.1 touchpoints, release review record |
| Supersedes | — |
| Superseded by | — |

## Context

Every release currently lists Touchpoints 1 to 3 as `pending`. For a single token or primitive change that is three review slots. See `context/clarifications.md`, round 1 (Q2) and round 2 (Q7).

## Decision

- A token or primitive change needs one named reviewer, under Touchpoint 1.
- Touchpoint 2 (visual) is added only when the change is visual.
- Touchpoint 3 (new component or pattern) is added only when the change introduces a new component or pattern.

## Alternatives considered

- **Keep all three touchpoints on every release.** Rejected. It makes the review record noise for small changes.

## Consequences

- **Docs.** The release review record lists only the touchpoints the change needs.
- **Code.** None.
- **Process.** The `update-kind-system` skill chooses the touchpoints per change.

## Sources

- `context/clarifications.md`, rounds 1 and 2.

## Open gaps

- The rule for what counts as "visual" is not written down. Review decides case by case until it is.
