# 001. The Kind System is the workflow layer, and the design system is a governed subset

| Field | Value |
|---|---|
| Status | Accepted |
| Reviewed | Ben (owner), 2026-12-18, Touchpoint 1 |
| Release | [`2026.12.18`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | §0 (purpose), README "What's here" |
| Supersedes | — |
| Superseded by | — |

## Context

The spec's opening says the Kind System governs "how Kind builds, reviews, and deploys features", and it also holds the design system's tokens and primitives. In the grilling session, the owner asked the Kind System to encode workflows and where each thing's source of truth lives. The design system should be one governed subset, not the Kind System itself. See `context/clarifications.md`.

## Decision

- The Kind System defines how Kind's things are built, reviewed and iterated, and where each thing's source of truth lives.
- The design system is a governed subset. It follows the Kind System's rules and is iterated on through them.
- Each governed component keeps its own decision trail, reviewers and domain actions, inside the same way of operating.

## Alternatives considered

- **Keep the design system as the whole Kind System.** Rejected. It would keep protocol and AI rules tied to a token document.
- **Split into separate governance documents with no shared rules.** Rejected. The owner wants one way of operating across components.

## Consequences

- **Docs.** §0 should say the Kind System is the workflow layer. The core spec is not edited by this release; the edit is applied when the release is accepted (see Open gaps).
- **Code.** None in this release.
- **Process.** Touchpoint 1 reviews this change.

## Sources

- `context/clarifications.md`, rounds 1 and 2.

## Open gaps

- The §0 wording and the README description are not yet written.
