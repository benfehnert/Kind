# 012. The Kind System's principles change rarely; everything else changes through ordinary review

| Field | Value |
|---|---|
| Status | Proposed |
| Reviewed | pending |
| Release | [`2026.12.18.5`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | §0.1 (touchpoints 1–3), §2.2 (Rules 2.2.1–2.2.3), registry (decision 002), decision 003, `update-kind-system` skill |
| Supersedes | — |
| Superseded by | — |
| Amends | 003 of `2026.12.18` (Accepted): the one-release-per-PR rule applies to governance changes only, not to every registered component change |

## Context

Today every change to the design system goes through a new CalVer release and the approval process. Adding one component triggers Rule 2.2.3 and Touchpoint 3 (a scheduled review session), and the full approve flow. The owner's reading is that the Kind System should be a relatively stable set of principles that every sub-document follows. Small changes should not need the governance review. Facts such as where the website is hosted do not belong in the principles at all. See decision 001 of `2026.12.18` and `../2026.12.18/context/clarifications.md`.

## Decision

**Three layers, each with its own change path:**

1. **Principles (the Kind System spec).** The purpose and scope in §0, the rules that bind machines (Rule 0.2.1), the touchpoints table, the gate rules in §3 and §4, and the reviewer roles in 006. A change to any of these needs a new release under this process and an explicit approval from the named governance reviewer (Touchpoint 1, Ben). Nothing else in the repo may contradict these.
2. **Conventions.** How sub-documents are written, the registry format (002), and the merge checks (003, 005). Changed through an ordinary pull request. The merge checks verify structure; they do not require a release.
3. **Components and implementation facts.** Design system entries, tokens, primitives, the stack (including where each surface is hosted), and `implementation-status.md`. Changed through an ordinary pull request with the reviewer for that component (006). Each component keeps its own decision trail; a decision trail entry is required when a component's rule changes, not for every edit.

**What counts as a big workflow change.** A change to layer 1. Everything else is layer 2 or 3.

**New components.** A new component is a registry entry (002) with a reviewer (006) and a trail entry, reviewed in an ordinary pull request. Touchpoint 3 and its scheduled session are removed for design-system components. Rule 2.2.3 is replaced by this decision.

**Stack and infrastructure facts.** The stack is a layer 3 fact. The current hosting line in §5 and in the implementation table moves to `implementation-status.md` (or the relevant component entry). The constitution does not name providers or hosts.

**Out of scope, unchanged.** Touchpoints 4–10, the AI Oversight Gate (§3), the exploration pipeline (§4), IRB and DPO sign-off, and the data-protection rules. Those come from requirements outside Kind (BRANY, the DPO, research ethics), and this release does not loosen them.

**Approval skills.** `approve-kind-system` is retired by decision 011. `update-kind-system` is used only for layer 1 changes. Layer 2 and 3 changes are made directly through a pull request.

## Alternatives considered

- **Keep one process for everything.** Rejected. It is the current problem: the smallest component change requires the full approve flow.
- **Drop governance entirely for the design system.** Rejected. Rule 2.1 (no code may contradict the design system) still needs a reviewer, which 006 provides.
- **Move the whole spec into several documents.** Rejected here. The owner wants one way of operating; this decision keeps one spec with a smaller principles section.

## Consequences

- **Docs.** §0 states the three layers. §2.2 is rewritten to match. The hosting line moves out of §5. The core spec edits apply when this release is accepted, not before.
- **Code.** None in this release. The merge checks that enforce layer 2 are part of decision 003's implementation.
- **Process.** Governance changes need the release process and Ben's approval (Touchpoint 1). Layer 2 and 3 changes need the normal pull request review and the component's reviewer.

## Sources

- `../2026.12.18/context/clarifications.md` (round 6 and later).
- Decisions 001, 002, 003, 006, and 011 of `2026.12.18`.

## Open gaps

- The reviewer for layer 1 changes is Ben, as named in the release's touchpoint table. Confirm his role and that he can review governance changes.
- The definition of "governance change" in the update skill has to be written to match this decision before the skill is simplified.
- Which existing §5 and implementation rows move out, and where they go, is not yet listed.
