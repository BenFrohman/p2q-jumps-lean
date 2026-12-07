# Trivial torsion of E : y^2 = x^3 - x^2 - 12 (LMFDB 3936.b1): inventory, route, status

Copyright (c) 2026 Benjamin Stanley Frohman. Apache License 2.0 (code), CC BY 4.0 (this note).
Updated 7 Dec 2026 (America/Chicago), branch `feat/curve3936b1-torsion`, starting from main `337d2e6`.

Target, on Mathlib's group law (`WeierstrassCurve.Affine.Point`):

    theorem torsion_trivial (P : E.toAffine.Point) (hP : IsOfFinAddOrder P) : P = 0

Nagell–Lutz is not in Mathlib, and it is not used.

## Inventory: already proved on main (all CI-certified, standard axioms)

* No rational 2-torsion: `Curve3936b1.cubic_no_rat_root`, `Curve3936Torsion.cubic_no_rat_root`
  (`x ^ 3 - x ^ 2 - 12 ≠ 0` for every rational `x`).
* Denominator form: `Curve3936b1.rat_den_square_cube` (`x.den = d ^ 2`, `y.den = d ^ 3`).
* Integral points: `Curve3936.no_point_y_zero_or_sq_dvd_delta`, `Curve3936.integral_point_y_dvd_1968`
  (only `(4, ±6)` have `y ∣ 1968`), `Curve3936.no_point_integral_doubling` (no integral point has
  an integral double), `Curve3936.dup_bezout_n`, `dup_bezout_m`.
* Height lower bound under doubling: `Curve3936Torsion.dup_height_core`,
  `dup_height_of_num_den`, `mulHeight_two_nsmul_ge`, constant `2 ^ 38 * 1968 ^ 2` (about 1.06e18).
* Corrected height box: `Curve3936b1.HeightBoxSquares.heightBox_squares` (`d ≤ 14`, `a ≤ 204`).
* NOT proved before this branch: the torsion statement, the link between Mathlib's `Point`
  addition and the duplication formula, and a constant small enough for a finite search.

## Route (no Nagell–Lutz, no formal group, no valuations)

Let `f(x) = (x^4 + 96 x - 48) / (4 (x^3 - x^2 - 12))` be the `x`-coordinate of `2P`, and
`H(x) = max |x.num| x.den`.

1. Doubling in Mathlib: for `Q = some x y` on `E`, `y ≠ 0` (no rational root of the cubic, so
   `y ≠ negY x y`), `Q + Q = some x' y'` with `x' = f(x)`
   (`add_self_of_Y_ne`, `addX`, `slope_of_Y_ne`).
2. Sharper constant: the same Sylvester argument as `dup_height_core` gives
   `H(x)^4 ≤ 57450000 * H(f(x))`, from `3649 * 1291008 / 82 < 57450000` and
   `352 * 1291008 / 15744 < 57450000` (module `P2qJumps.Curve3936DupHeight`).
3. Orbit argument: if `P ≠ 0` has finite order, `T = zmultiples P \ {0}` is finite and closed under
   doubling (`2Q ≠ 0` because `y ≠ 0`). Take `Q ∈ T` of maximal `H`. Then
   `H(Q)^4 ≤ 57450000 * H(2Q) ≤ 57450000 * H(Q)`, so `H(Q)^3 ≤ 57450000`, so `H ≤ 385` on all of `T`.
4. Finite check: with `x = a / d^2` in lowest terms (`rat_den_square_cube`), `H ≤ 385` gives
   `d ≤ 19`, `a ≤ 385`, and `a^3 - a^2 d^2 - 12 d^6` must be a perfect square. Kernel table:
   the only coprime solutions are `x = 4` (point `(4, ±6)`) and `x = 37/9` (point `(37/9, ±172/27)`).
5. Contradiction: `f(4) = 37/9` and `f(37/9) = 4148641/1065024` with `H = 4148641 > 385`.
   A point of `T` with `x = 4` has `2Q ∈ T` with `x = 37/9`, whose double `4Q ∈ T` has `H > 385`;
   a point with `x = 37/9` has `2Q ∈ T` with `H > 385`. Both contradict step 3.

Why not Nagell–Lutz (a): it needs `E_1(Q_p)` torsion-freeness (formal group or division
polynomials), which is far more work. Why not reduction mod primes (b): it needs injectivity of
reduction on torsion, the same machinery.

## Status (7 Dec 2026, America/Chicago)

Everything below compiled with single-module builds (`lake build <Module>`), and `#print axioms` shows
only `propext`, `Classical.choice`, `Quot.sound` locally. The certificate is the CI kernel run.

* [x] `P2qJumps/Curve3936DupHeight.lean`: `mulHeight_two_nsmul_ge_sharp` (constant 57450000).
* [x] `P2qJumps/Curve3936Box.lean`: `box_points` (kernel table, `d ≤ 19`, `a ≤ 385`).
* [x] `P2qJumps/Curve3936TorsionTrivial.lean`: `double_step`, `double_facts`, `box_x`,
  `height_dupX_box`, and `torsion_trivial (P : E.toAffine.Point) (hP : IsOfFinAddOrder P) : P = 0`.

Open, not claimed: the rank of `E(ℚ)`; torsion over number fields; other curves.
