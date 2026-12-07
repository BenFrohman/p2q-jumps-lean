# Axiom status

The file Curve3936b1/ArithmeticCore.lean uses only the standard axioms
`propext`, `Classical.choice`, and `Quot.sound` (via `decide` and `ring`).
`#print axioms` was run with the pinned Mathlib (v4.26.0) on `Curve3936b1.nat_cube_eq_sq_imp_pow`,
`cubic_no_int_root`, `resultant_identity`, `dup_num_from_deriv`, `gcd_cubicN_den`,
`cubic_no_rat_root`, `sq_eq_cube_of_cleared`, `rat_den_square_cube`,
`Curve3936b1.DenominatorGrowth.doubling_x_formula` and `SexticJacobian.sextic_fourfold_hodge_numbers`:
each depends only on a subset of `propext`, `Classical.choice`, `Quot.sound`.
The official certificate is the CI kernel certificate, not this local run.

The height-growth and totient-collapse steps that would complete the
torsion argument are not present. `E(ℚ)_tors = {O}` is proved separately as `P2qJumps.Curve3936TorsionTrivial.torsion_trivial` (see `CURVE3936B1_STATUS.md`); its local `#print axioms` is `[propext, Classical.choice, Quot.sound]`. The official certificate is the CI kernel run.

Copyright (c) 2026 Benjamin Stanley Frohman. Apache License 2.0.
