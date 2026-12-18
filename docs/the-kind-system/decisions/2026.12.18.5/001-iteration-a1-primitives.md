# 001. Shared primitives and icons for the Iteration A1 screens

| Field | Value |
|---|---|
| Status | Proposed |
| Reviewed | pending |
| Release | [`2026.12.18.5`](RELEASE.md) |
| Author(s) | Grady Ng with Claude Haiku 5.5 (Claude Code) |
| Sections / rules affected | `design-tokens.md` (primitives and icons); decision 003 of `2026.12.18` (one release per PR) |
| Supersedes | — |
| Superseded by | — |

## Context

Iteration A1 needs four shared pieces that do not yet exist in `components/primitives/`: ExplorationCard, CategoryCard, ActionButton (moved out of `MessageReactions.js`), and a compact FilterChip (`ChipRow` with `compact`). It also needs `Badge` pill variants and three icons. Decision #32 on the map set these. See `context/clarifications.md`.

## Decision

Add these to `apps/mobile/src/components/primitives/` and `components/icons/ProtoIcons.js`, as on `feat/iteration-a1-primitives` commit `4ee6ef1`:

- **ExplorationCard** (new). `ExplorationCard({ behaviour, outcome, question, matches = [], explorers, weeks, onPress })`. Uses `Badge` variants `surface` and `solid`, and the new icons. Match chips are sample content.
- **CategoryCard** (new). `CategoryCard({ title, count, glyph, onPress })`. 188 × 92 pt. Title in `colors.text`.
- **ActionButton** (moved). `ActionButton({ type, Icon, label, count, selected, onToggle, disabled })`, extracted from `MessageReactions.js`, which now imports it.
- **Badge** (changed). Adds `surface` and `solid` variants. Existing variants and padding are unchanged.
- **ChipRow** (changed). Adds a `compact` prop, default `false`. With it, the chip's minimum height is 29 pt.
- **Icons** (added). `PeopleIcon`, `CalendarIcon` and `ArrowIcon`, as react-native-svg components taking `{ size, color }`.

Touch targets (default, from `tokens.js` `heights`):
- ActionButton: `heights.navIconBtn` (36 pt) minimum, as the nearest token. The iOS guideline is 44 pt, and this gap is recorded below.
- CategoryCard: 188 × 92 pt, which is above every `heights` minimum.

Touchpoints: 2 (visual change) and 3 (new components). Reviewers are `pending`.

## Alternatives considered

- **Use `heights.logBtn` (48 pt) for ActionButton.** Not chosen here. It would change the look of the reaction buttons without a design decision.
- **Keep ActionButton inside `MessageReactions.js`.** Rejected. The screens need it directly, and the move is what the Figma reuses.

## Consequences

- **Docs.** `design-tokens.md` gains rows for the new primitives and icons, applied at acceptance, as in `2026.12.18`.
- **Code.** The primitives are on `feat/iteration-a1-primitives` (`4ee6ef1`). Nothing is merged until this release is accepted.
- **Process.** PR is one release, one decision.

## Sources

- `context/clarifications.md`.
- `feat/iteration-a1-primitives` commit `4ee6ef1`, files listed above.
- `apps/mobile/src/theme/tokens.js`, `heights`.

## Open gaps

- ActionButton's touch target is 36 pt by default. The iOS guideline is 44 pt. Accept the default, or raise it before acceptance.
- Badge seed rows for prototype testers are not in this release (see `context/clarifications.md`).
- The `#fff` fix is a separate change.
