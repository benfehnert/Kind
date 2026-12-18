# 003. One release per PR, checked at merge

| Field | Value |
|---|---|
| Status | Accepted |
| Reviewed | Ben (owner), 2026-12-18, Touchpoint 1 |
| Release | [`2026.12.18`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | Process (§0), `update-kind-system` skill |
| Supersedes | — |
| Superseded by | — |

## Context

Each decision currently gets its own release folder. The owner asked for one release per PR, and for a merge check on the release. See `context/clarifications.md`, round 1 (Q3 and Q4) and round 2 (Q6).

## Decision

- A PR that changes a registered component's source of truth carries exactly one release folder. Decisions inside it are numbered as now.
- A merge check verifies the structure only:
  - a release folder exists in the PR;
  - it lists every changed path under a registered component;
  - its reviewer is not one of its authors;
  - its status is recorded.
- Principle checks are not part of this check. They arrive as tests, one measurable principle at a time (decision 005).

## Alternatives considered

- **Keep one release per decision.** Rejected. It multiplies review records for one change.
- **Check principles in the same merge check now.** Rejected. Most principles are not yet measurable.

## Consequences

- **Docs.** The `update-kind-system` skill's write step changes from one release per decision to one per PR.
- **Code.** The merge check is not implemented by this release. Its implementation is a follow-up.
- **Process.** CI reads the registry from decision 002.

## Sources

- `context/clarifications.md`, rounds 1 and 2.

## Open gaps

- The merge check is not implemented. Its CI job and its failure message are to be written.
