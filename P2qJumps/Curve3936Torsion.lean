/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Curve3936b1.ArithmeticCore

/-!
# P2qJumps.Curve3936Torsion

Machine-checked Lean 4 module.
-/

namespace P2qJumps.Curve3936Torsion

def E : WeierstrassCurve ℚ where
  a₁ := 0
  a₂ := -1
  a₃ := 0
  a₄ := 0
  a₆ := -12

theorem E_disc : E.Δ = -62976 := by
  simp [E, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
        WeierstrassCurve.b₆, WeierstrassCurve.b₈]
  norm_num

theorem resultant_identity (x : ℤ) :
    (3 * x - 164) * (x ^ 3 - x ^ 2 - 12) + (-x ^ 2 + 55 * x - 18) * (3 * x ^ 2 - 2 * x) = 1968 := by
  ring

/-- No rational roots of the cubic, so no rational 2-torsion. -/
theorem cubic_no_rat_root (x : ℚ) : x ^ 3 - x ^ 2 - 12 ≠ 0 :=
  Curve3936b1.cubic_no_rat_root x

/-
Open, not proved in this file (the statements are recorded so the intended
remaining work is not lost).

1. Multiplicative height growth under doubling. The intended inequality, for a
nonsingular affine point `(x, y)` on `E`, was

  `(max x.num.natAbs x.den) ^ 4
      ≤ max ((x ^ 4 + 96 * x - 48) / (4 * y ^ 2)).num.natAbs
          ((x ^ 4 + 96 * x - 48) / (4 * y ^ 2)).den
        * (2 ^ 38 * 1968 ^ 2)`.

  An upper bound of the same shape for the homogeneous duplication numerator
  and denominator is proved in `P2qJumps.Curve3936HeightDuplication.dup_upper_bounds`.
  The displayed reduced-denominator form is not kernel-checked here.

2. Trivial torsion. The statement `E(ℚ)_tors = {O}` remains open in this
repository: it would need the height inequality (or an equivalent denominator
growth argument), a totient bound on odd-order torsion, and a finite search.
It is not recorded as a theorem, and in particular is not proved by `True`.
-/

end P2qJumps.Curve3936Torsion
