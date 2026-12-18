# 005. Measurable principles become tests, one at a time

| Field | Value |
|---|---|
| Status | Accepted |
| Reviewed | Ben (owner), 2026-12-18, Touchpoint 1 |
| Release | [`2026.12.18`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | design-system subset: `design-tokens.md`, a new contrast rule |
| Supersedes | — |
| Superseded by | — |

## Context

The owner asked how the automated workflow maps to design-system principles, and whether principles can be operationalised as tests. Two first candidates are measurable: colours come from the theme, and text is readable against its background. See `context/clarifications.md`, round 3 (Q8, Q9, Q10).

## Decision

1. **No hard-coded colours outside the theme.** A test fails on any new hex literal outside `apps/mobile/src/theme/`. The 147 existing occurrences in 35 files are baselined in a list, and the list is cleared over time.
2. **Primitives use theme tokens.** The three `#fff` literals in `Badge`, `Buttons` and `ChipRow` become `colors.surface`, which has the same value. This is done before test 1 lands.
3. **WCAG AA text contrast.** A new rule in the design-system subset. A test checks the theme's text and background pairs against WCAG AA.

## Alternatives considered

- **Make the no-literals test strict from day one.** Rejected. It would fail on 147 existing occurrences.
- **Leave principles as review items only.** Rejected for these two. Both can be checked by a script.

## Consequences

- **Docs.** `design-tokens.md` gets the contrast rule. The core spec lists the baseline and its owner.
- **Code.** The three primitive literals are replaced. The two tests and the baseline list are to be written. None of this is in this release's PR.
- **Process.** Each new test is a separate decision, so each is reviewed on its own.

## Sources

- `context/clarifications.md`, round 3.
- Literal counts: `find` and `grep` over `apps/mobile/src`, excluding `theme/` and `assets/`, on `feat/iteration-a1-primitives`.

## Open gaps

- The contrast threshold for large text and the list of text-and-background pairs are not chosen yet.
- The baseline list does not exist yet.
