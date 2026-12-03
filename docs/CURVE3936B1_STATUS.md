# Status of the model y² = x³ - x² - 12

## Proved

Kernel-checked (lake build, axioms propext / Classical.choice / Quot.sound only):

- Resultant identity equal to 1968.
- No integral point with y = 0 or y² ∣ Δ (`Curve3936b1.no_integral_point_of_y_sq_dvd_disc`,
  `P2qJumps.Curve3936.no_point_y_zero_or_sq_dvd_delta`).
- Denominator form: every rational point has x.den = d² and y.den = d³
  (`Curve3936b1.rat_den_square_cube`).
- Absence of rational roots of the cubic, so no 2-torsion (`cubic_no_rat_root`).
- Doubling height inequality max(|x.num|, x.den)⁴ ≤ H(x(2P)) · 2³⁸ · 1968²
  (`P2qJumps.Curve3936Torsion.mulHeight_two_nsmul_ge`).

## Not proved: the height box statement is false

`Curve3936b1/HeightBox.lean` originally stated `heightBoxCheck = true`, i.e. that a³ - a²d² - 12d⁶ is never a
square for 1 ≤ d ≤ 14 and d² < a ≤ 204. This is false: (d, a) = (1, 4) gives 36 = 6² (the integral
point (4, 6)), and (3, 37) gives 29584 = 172² (the point x = 37/9 = x(2·(4,6))). Further cases:
(2,16), (3,36), (4,64), (5,100), (6,144), (6,148), (7,196). That statement is replaced by the true `heightBoxCheck_false` plus an explicit counterexample; it is not
claimed.

## Open

The argument that every torsion point satisfies max(|x.num|, x.den) ≤ 204
(via the height-difference constant or via denominator growth under doubling)
is not formalized. The statement E(ℚ)_tors = {O} remains open in this repository.

Copyright (c) 2026 Benjamin Stanley Frohman. Apache License 2.0.
