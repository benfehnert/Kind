# 003. /update-kind-system is the single entry point, and its pull request carries the context

| Field | Value |
|---|---|
| Status | Proposed |
| Reviewed | pending |
| Release | [`2026.12.18.3`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | `skills/update-kind-system/SKILL.md` steps 5 and 8; `decisions/README.md` "Proposing a change" |
| Supersedes | — |
| Superseded by | — |

## Context

Today a change is proposed with `/update-kind-system` and approved with `/approve-kind-system`. The owner asked for `/update-kind-system` to guide the author through the change, to produce one PR per decision, and to draft a PR description that already carries the context (grilling round 6, Q3; see `context/clarifications.md`).

## Decision

- `/update-kind-system` is the single entry point for a change to The Kind System. It:
  1. asks for every blocking field in the delta checklist, in one batch;
  2. writes one release folder with one decision (decision 002 of this release);
  3. drafts the pull request body from the release's `context/` and decision file. The body states what changed, why, the sources, the open gaps, and which touchpoints need which reviewer.
- Reviewers for each decision come from the component registry (decision 002 of `2026.12.18`) and the touchpoint rules (decision 004 of `2026.12.18`).
- Enforcement of reviewers through `CODEOWNERS` is not decided by this release (see Open gaps).

## Alternatives considered

- **Keep `/update-kind-system` as the writer and a separate skill for approval.** Rejected. Approval now happens on the pull request (decision 001 of this release).
- **Let the PR body be written by hand.** Rejected. The owner asked for the context to be in place already.

## Consequences

- **Docs.** `skills/update-kind-system/SKILL.md` step 8 changes from "review with `/approve-kind-system`" to "open the pull request; its review is the sign-off". Applied at acceptance.
- **Code.** None in this release. The skill change is applied at acceptance.
- **Process.** One PR per decision, with reviewers requested for that decision.

## Sources

- `context/clarifications.md`, round 6, Q3.
- `docs/the-kind-system/skills/update-kind-system/SKILL.md`, steps 5 and 8.
- `docs/the-kind-system/decisions/2026.12.18/002-component-registry.md` and `004-review-depth.md`.

## Open gaps

- Whether reviewers are enforced by `CODEOWNERS` in the repository, or by a check in CI, is not yet decided.
