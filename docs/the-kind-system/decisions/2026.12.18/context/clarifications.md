# Clarifications (grilling rounds)

Round 1 (scope and review):
- Q1 scope. Asked: design system plus decision trail, with pipeline and AI oversight moved to their own documents? The user reframed it: the Kind System encodes workflows and where the source of truth lives. The design system is a governed subset. Each component keeps its own decision trail.
- Q2 review depth. The user did not answer directly. Re-asked in Q7: yes, one named reviewer by default, and visual or new-pattern touchpoints only when the change needs them.
- Q3 one release per change, or per PR. Answer: one release per PR.
- Q4 merge check. Answer: a merge should check the release.

Round 2 (registry and checks):
- Q5 registry. Answer: yes. One registry in the core doc, with source-of-truth path, trail path and reviewer roles per component.
- Q6 merge check scope. Answer: yes. Structural checks first (release exists, lists changed registered paths, reviewer is not an author, status recorded). Principle checks later, as tests, one measurable principle at a time.
- Q7 review depth. Answer: yes.

Round 3 (principle tests):
- Q8 hard-coded colours. Answer: yes. Baseline the existing literals in a list. Fail on new ones. Clear the list over time.
- Q9 primitive literals. Answer: yes. Replace the three `#fff` literals in `Badge`, `Buttons` and `ChipRow` with `colors.surface`, which has the same value.
- Q10 contrast rule. Answer: yes. Add a WCAG AA text contrast rule to the design-system subset, with a test over the theme's text and background pairs.

Round 4 (reviewer roles):
- Q11 reviewer roles. Answer: yes. Protocol and data components keep their roles from 2026.09.29.1 (Protocol Review Board, Kind-readiness owner, DPO sign-off). The design system gets a design reviewer, with the Kind-readiness owner as fallback.

Round 5 (auditable record, after the owner said the audience is "an auditable record"):
- Facts checked: the repository is public. `context/prompt.md` was already published in PR #44. No `kind-system/*` tags exist. Commit `8194b27` is unsigned.
- Q1 public record scope. Answer: yes. Keep decision-bearing messages, strip anything personal, drop raw transcripts. (Decision 007.)
- Q2 release proof. Answer: yes. Signed `kind-system/<version>` tags on acceptance, verified by CI. (Decision 008.)
- Q3 sign-off location. Answer: yes. The GitHub PR review is the source of truth; `RELEASE.md` mirrors it. (Decision 009.)
- Q4 immutability. Answer: yes. CI fails edits to accepted folders beyond the `Superseded by` line. (Decision 010.)

Facts checked while grilling (on `origin/ios-build`, `40bcb92`, and the working branch):
- 147 hex literals across 35 files outside `apps/mobile/src/theme/`.
- Primitives with literals: `Badge.js`, `Buttons.js`, `ChipRow.js`. Each uses `#fff`.
- The spec (`the-kind-system.md`) had no contrast or WCAG rule before this release.
- Latest accepted release: `2026.09.30`.

Round 6 (approval retirement and one decision per PR, asked after the release was merged; the owner said "Accept all three" and then "Move into 2026.12.18"):
- Q1 Retire `/approve-kind-system`? Answer: yes. The PR review replaces it entirely. (Decision 011 of this release.)
- Q2 Split release 2026.12.18 into one PR per decision? Answer: yes, in principle. This release does not split itself. The split is parked, and the owner has not yet decided how to do it. (See `2026.12.18.2`.)
- Q3 Run `/update-kind-system` as the single entry point? Answer: yes. (Decision 003 of `2026.12.18.3`.)
