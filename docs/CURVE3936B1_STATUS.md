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

## Height box: the original statement was false; corrected version proved

The original `Curve3936b1/HeightBox.lean` stated `heightBoxCheck = true`, i.e. that a³ - a²d² - 12d⁶
is never a square for 1 ≤ d ≤ 14 and d² < a ≤ 204. That is false; it is kept unchanged as
`historical/Curve3936b1/HeightBox.lean.orig` (see `historical/README.md`).

Kernel-checked replacement (`Curve3936b1.HeightBoxSquares.heightBox_squares`): in that range the value
is a perfect square exactly for (d, a) ∈ {(1,4), (2,16), (3,36), (3,37), (4,64), (5,100), (6,144),
(6,148), (7,196)}.

Disproofs, kernel-checked:
- `Curve3936b1.HeightBoxSquares.heightBox_original_claim_false`: the original height-box claim is
  false ((d, a) = (1, 4), 36 = 6²).
- `P2qJumps.Curve3936Height.exists_rational_point_den_three`: (37/9, 172/27) lies on the curve with
  x.den = 3², y.den = 3³, so "no rational point with 2 ≤ d ≤ 14" is false. The Bool
  `noRationalPointWithDenLe14` does not test points and does not encode that claim.

## Open

The argument that every torsion point satisfies max(|x.num|, x.den) ≤ 204
(via the height-difference constant or via denominator growth under doubling)
is not formalized. The statement E(ℚ)_tors = {O} remains open in this repository.

Copyright (c) 2026 Benjamin Stanley Frohman. Apache License 2.0.
