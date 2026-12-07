# Claimed effective height constant for y² = x³ - x² - 12

## Claimed bound

From the duplication formula and the resultant identity equal to 1968, the difference between the canonical height and half the naive height of the x-coordinate satisfies

| ĥ(P) - (1/2) h(x(P)) | < 2.66.

For a torsion point this forces h(x(P)) < 5.32, hence the reduced denominator d of x = a/d² satisfies d ≤ 14.

## Status

This bound is a classical estimate. It has not been formalized in Lean in this repository. The exclusion of integral points with y = 0 or y² ∣ Δ (the Nagell–Lutz candidates) is proved in Curve3936b1/FiniteExclusion.lean; integral points do exist, for example (4, 6). The statement that no rational point with 2 ≤ d ≤ 14 exists is false: (37/9, 172/27) = 2·(4, -6) is a rational point with d = 3 (kernel-checked, `P2qJumps.Curve3936Height.exists_rational_point_den_three`). Excluding *torsion* points with 2 ≤ d ≤ 14 (for example from the doubling inequality `P2qJumps.Curve3936Torsion.mulHeight_two_nsmul_ge` plus a finite search) remains open.

Update: this classical constant is not what the Lean proof uses. `E(ℚ)_tors = {O}` is proved in `P2qJumps.Curve3936TorsionTrivial.torsion_trivial` by a different route (doubling height bound with constant 57450000, so `H ≤ 385`, plus a finite box); see `CURVE3936B1_STATUS.md`. The claimed bound `2.66`, `d ≤ 14` above is still not formalized.

Copyright (c) 2026 Benjamin Stanley Frohman. Apache License 2.0.
