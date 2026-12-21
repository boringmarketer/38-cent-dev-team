# Prorated seat price

A customer adds a seat partway through a 30 day billing month and pays only for the days left.

## Names
- File: `prorate.py`
- Function: `prorate_cents(price_cents: int, days_left: int, days_in_month: int) -> int`

## Rules
1. The charge is price_cents x days_left / days_in_month, worked out exactly.
2. Round once, at the very end, to the nearest whole cent. An exact half cent rounds to the even cent. Never round a step in the middle.
3. Use exact math, not floats.

## Edge cases
- 0 days left returns 0.
- All days left returns the full price.
- Raise ValueError if the price is negative, days_in_month is under 1, or days_left is under 0 or more than days_in_month.
