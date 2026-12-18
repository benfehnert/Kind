# 007. The public record keeps decision-bearing inputs and nothing else

| Field | Value |
|---|---|
| Status | Accepted |
| Reviewed | Ben (owner), 2026-12-18, Touchpoint 1 |
| Release | [`2026.12.18`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | release `context/` convention (update skill, Write step 5.3) |
| Supersedes | — |
| Superseded by | — |

## Context

The repository is public. `context/prompt.md` in this release holds the user's messages word for word, and it is already published in PR #44. The owner asked for an auditable record of how decisions were made. In grilling round 5 the owner accepted this recommendation: keep the decision-bearing messages, strip anything personal, and drop raw session transcripts. See `context/clarifications.md`, round 5 (Q1).

## Decision

- A release's `context/` folder holds the user's decision-bearing messages, quoted, and the questions and answers that settled each decision.
- Anything personal is removed. The release notes what was removed, and why, without reproducing it.
- Raw session transcripts are never committed to the record.
- The update skill's rule to save inputs "verbatim" is narrowed to this scope.

## Alternatives considered

- **Publish full transcripts.** Rejected. They carry incidental personal and tool output.
- **Summarise everything.** Rejected. The record would lose the wording that decided each question.

## Consequences

- **Docs.** The update skill's Write step 5.3 is amended to match this scope.
- **Code.** None.
- **Process.** A reviewer checks the `context/` folder against this rule.

## Sources

- `context/clarifications.md`, round 5 (Q1).

## Open gaps

- What counts as "personal" is not defined. Review decides case by case until it is.
