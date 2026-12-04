# percent

Use this package when a value is a percentage, such as a discount, a tax rate or a share, and you want to add, compare, scale and print it without tracking whether a `Double` holds 25 or 0.25. Start from `Percent`. Import `Percent Foundation Integration` only when you need locale-aware formatting through `Percent.description(locale:)`.

## Laws

- `Percent.rawValue` is in percentage points: `Percent(25)`, `25%` and the literal `25` all mean 25%. Only `Percent(fraction:)` takes a fraction, and `Percent.fraction` is always `Percent.rawValue / 100`.
- Values are not clamped. Negative values and values above 100% are valid.
- `+` and `-` add and subtract percentage points: 10% + 5.5% is 15.5%.
- `*` and `/` work on fractions: 50% × 50% is 25%, and 40% ÷ 200% is 20%.
- Equality, hashing and ordering follow `Percent.rawValue`.
- `Percent.of(_:)` scales a quantity by the fraction. When the result is floating point, the fractional part is kept: 50% of 201 is 100.5. When the result is an integer, the exact product is rounded once, to the nearest integer with halves away from zero: 12.5% of 200 is 25, 12.5% of 8 is 1, and 50% of 201 is 101.
- `Percent.description` is the raw value followed by `%`, with a trailing `.0` removed: `25%`, `12.5%`, `-0.125%`.
- `Percent.description(locale:)` formats `Percent.fraction` in the `NumberFormatter` percent style for the given locale, and returns `Percent.description` if the formatter produces nothing.
- `Percent.random(in:)` returns a value within the closed range, bounds included.
