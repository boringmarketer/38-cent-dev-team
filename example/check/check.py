"""Hidden check for the example job. Runs from inside the project folder."""
import os
import sys

sys.path.insert(0, os.getcwd())
from prorate import prorate_cents

CASES = [
    # price, days left, days in month, expected cents
    (2499, 5, 30, 416),    # 416.5 exactly, so it rounds to the even cent
    (2505, 5, 30, 418),    # 417.5 exactly, so it rounds to the even cent
    (1000, 1, 30, 33),     # 33.33...
    (2000, 1, 30, 67),     # 66.67...
    (2499, 0, 30, 0),
    (2499, 30, 30, 2499),
    (10**18 + 3, 10, 30, 333333333333333334),  # floats lose digits at this size
]
BAD = [(-1, 5, 30), (2499, -1, 30), (2499, 31, 30), (2499, 0, 0)]

failures = []
for price, left, month, expected in CASES:
    got = prorate_cents(price, left, month)
    if got != expected:
        failures.append(f"prorate_cents({price}, {left}, {month}) returned {got}, expected {expected}")
for args in BAD:
    try:
        prorate_cents(*args)
        failures.append(f"prorate_cents{args} should raise ValueError")
    except ValueError:
        pass

print("\n".join(failures) or f"{len(CASES) + len(BAD)} checks passed")
sys.exit(1 if failures else 0)
