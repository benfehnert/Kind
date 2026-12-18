# Clarifications (blocking fields for the primitives release)

- Touch target for ActionButton and CategoryCard. Default: the repo's `heights` minimums, from `apps/mobile/src/theme/tokens.js`. ActionButton has no explicit height; CategoryCard is 188 × 92 pt. The owner answered "Use the defaults".
- Badge seed for prototype testers (#35). Default: no new seed rows in this release. Current behaviour is kept, and rows are added when testers are named.
- The `#fff` to `colors.surface` fix (decision 005 of `2026.12.18`). Default: not in this release. It goes in its own PR, before the colour test lands.

Facts checked:
- `tokens.js` `heights`: `navIconBtn` 36 pt, `primaryBtn` 48 pt, `logBtn` 48 pt, `tabBar` 44 pt.
- `ActionButton.js` on `4ee6ef1` sets no height. `CategoryCard.js` is 188 × 92.
- `Badge.js` gains `surface` and `solid` variants. Its base padding is unchanged.
