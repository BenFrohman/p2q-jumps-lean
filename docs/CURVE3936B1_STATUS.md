# Status of the model y² = x³ - x² - 12

## Proved

Kernel-checked (lake build, axioms propext / Classical.choice / Quot.sound only):

- Resultant identity equal to 1968.
- No integral point with y = 0 or y² ∣ Δ (`Curve3936b1.no_integral_point_of_y_sq_dvd_disc`,
  `P2qJumps.Curve3936.no_point_y_zero_or_sq_dvd_delta`).
- Denominator form: every rational point has x.den = d² and y.den = d³
  (`Curve3936b1.rat_den_square_cube`).
- Absence of rational roots of the cubic, so no 2-torsion (`cubic_no_rat_root`).
- Doubling formula for x on the curve (`Curve3936b1.DenominatorGrowth.doubling_x_formula`): for
  y ≠ 0 and y² = x³ - x² - 12 over ℚ, ((3x² - 2x)/(2y))² + 1 - 2x = (x⁴ + 96x - 48)/(4y²). It
  needs the curve hypothesis: the cleared-denominator identity
  240 - 480x - 40xy² + 20x² - 60x³ + 40x⁴ + 20y² = 0 is true only modulo y² = x³ - x² - 12 (it is
  not a polynomial identity in x, y), so it is proved by `linear_combination (16 - 32 * x) * hcurve`.
  The earlier attempt that closed this goal with plain `ring` could not succeed and is not claimed.
- Integer identity x⁴ + 96x - 48 = (3x² - 2x)² - 4(2x - 1)(x³ - x² - 12)
  (`Curve3936b1.dup_num_from_deriv`) and the Jacobian-ring dimension counts
  (`SexticJacobian.sextic_fourfold_hodge_numbers`).
- Doubling height inequality max(|x.num|, x.den)⁴ ≤ H(x(2P)) · 2³⁸ · 1968²
  (`P2qJumps.Curve3936Torsion.mulHeight_two_nsmul_ge`).

## Module status (single-module builds, current Mathlib `v4.26.0`)

| Module | Status |
|---|---|
| `Curve3936b1/ArithmeticCore.lean` | builds; uses `Rat.den_natCast` (the old name `Rat.natCast_den` does not exist) |
| `Curve3936b1/DenominatorForm.lean` | builds |
| `Curve3936b1/DenominatorGrowth.lean` | builds; statement requires the curve equation as a hypothesis |
| `Curve3936b1/SexticJacobian.lean` | builds; `#print axioms` shows only propext, Classical.choice, Quot.sound |

None of these modules proves E(ℚ)_tors = {O}. Nagell–Lutz is not in Mathlib and is not formalized here.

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
