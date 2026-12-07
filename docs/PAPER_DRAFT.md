# Formalization of Named Spans, Combinatorial Hodge Numbers, and Arithmetic Exclusions

## Abstract

We record Lean 4 formalizations of named algebraic spans for the Hodge conjecture in degree 2 on fourfolds, combinatorial computations of Hodge numbers for a smooth sextic fourfold via the Jacobian ring, and arithmetic exclusions for rational points on the elliptic curve y² = x³ - x² - 12, including trivial rational torsion of that curve. The general fourfold statement and the Clemens conjecture for d ≥ 12 on a quintic threefold remain open.

## Unconditional Formalizations

- Named spans (projective fourspace, Klein quadric, product of planes, planeSpan) with cl = id, so the Hodge inclusion holds by rfl.
- Sextic Jacobian-ring dimensions: in Lean (`SexticJacobian.sextic_fourfold_hodge_numbers`, Curve3936b1/SexticJacobian.lean) hTotal 4 = 1, hTotal 3 = 426, hPrim 2 = 1751, hTotal 2 = 1752, from the coefficients of (1 + X + X² + X³ + X⁴)⁶ (expanded by `ring`). The value b_4 = 2606 is not a Lean statement in this repository.
- Curve3936b1 (y² = x³ - x² - 12, LMFDB 3936.b1), each kernel-checked with axioms propext, Classical.choice, Quot.sound:
  - no rational root of x³ - x² - 12, so no rational 2-torsion (`Curve3936b1.cubic_no_rat_root`);
  - no integral point with y = 0 or y² ∣ Δ = -62976 (`Curve3936b1.no_integral_point_of_y_sq_dvd_disc`);
  - every rational point has x.den = d², y.den = d³ for some d ≥ 1 (`Curve3936b1.rat_den_square_cube`);
  - doubling formula ((3x² - 2x)/(2y))² + 1 - 2x = (x⁴ + 96x - 48)/(4y²) for y ≠ 0 on the curve (`Curve3936b1.DenominatorGrowth.doubling_x_formula`); it uses the curve equation, and without it the cleared identity is false;
  - resultant identity (3x - 164)(x³ - x² - 12) + (-x² + 55x - 18)(3x² - 2x) = 1968 (`resultant_identity`);
  - for x = a/u (u > 0), |a⁴ + 96au³ - 48u⁴| ≤ 145·max(|a|,|u|)⁴ and |4u(a³ - a²u - 12u³)| ≤ 56·max(|a|,|u|)⁴ (`P2qJumps.Curve3936HeightDuplication.dup_upper_bounds`);
  - for a nonsingular point (x, y), max(|x.num|, x.den)⁴ ≤ H(x(2P)) · 2³⁸ · 1968², where H(q) = max(|q.num|, q.den) and x(2P) = (x⁴ + 96x - 48)/(4y²) (`P2qJumps.Curve3936Torsion.mulHeight_two_nsmul_ge`);
  - for 1 ≤ d ≤ 14 and d² < a ≤ 204, a³ - a²d² - 12d⁶ is a perfect square exactly for (d, a) ∈ {(1,4), (2,16), (3,36), (3,37), (4,64), (5,100), (6,144), (6,148), (7,196)} (`Curve3936b1.HeightBoxSquares.heightBox_squares`).
- Disproved (kernel-checked): the earlier height-box claim that a³ - a²d² - 12d⁶ is never a square in that box (`Curve3936b1.HeightBoxSquares.heightBox_original_claim_false`, counterexample (d, a) = (1, 4), 36 = 6²), and the claim that no rational point has 2 ≤ d ≤ 14 (`P2qJumps.Curve3936Height.exists_rational_point_den_three`, the point (37/9, 172/27) = 2·(4, -6) has d = 3).

## Trivial torsion (Lean)

`P2qJumps.Curve3936TorsionTrivial.torsion_trivial` proves `E(ℚ)_tors = {O}` on Mathlib's `WeierstrassCurve.Affine.Point` for `y² = x³ - x² - 12` (local `#print axioms`: `propext`, `Classical.choice`, `Quot.sound`; official certificate: the CI kernel run). The proof uses the doubling height bound `H(x)⁴ ≤ 57450000 · H(x(2P))` (`Curve3936DupHeight.mulHeight_two_nsmul_ge_sharp`), which forces `H ≤ 385` on the nonzero multiples of a torsion point, and the finite box of `Curve3936Box` (only `x = 4` and `x = 37/9`), whose doubles have height above 385. It does not use Nagell–Lutz.

## New Findings

The height bounds under the duplication map and the associated resultant identities for the duplication polynomials are formalizations of classical estimates for this specific curve. The finite box d ≤ 14, d² < a ≤ 204 contains rational points (for example (4, 6) and (37/9, 172/27)), so it does not exclude torsion points by itself. That `E(ℚ)_tors = {O}` is proved in Lean by the argument of the previous section, not by this box alone (the box is used with the doubling height bound).

The tabulated Gromov–Witten and instanton numbers for the quintic threefold up to degree 13 (and the degree 14 data from the conversation) are recorded as computed data. They do not close the Clemens conjecture for d ≥ 12.

## Open Frontiers

- general_fourfold for unspecified D with codim = 2
- Clemens conjecture for d ≥ 12 (singular at d = 12)

Copyright (c) 2026 Benjamin Stanley Frohman. Apache License 2.0.
