/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
import Mathlib.Data.Int.GCD
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Curve 3936.b1: curve data and Nagell–Lutz candidates

The curve `E : y² = x³ - x² - 12`, its discriminant `Δ = -62976`, the resultant identity and
the list of Nagell–Lutz candidates for `y² ∣ Δ`. The finite exclusion over that list is proved in
`P2qJumps.Curve3936Finite` (`no_point_y_zero_or_sq_dvd_delta`). The denominator-form statement
that was here with `sorry` is recorded as unfinished in `NOTES/curve3936b1-unfinished.md`.
-/

namespace P2qJumps.Curve3936b1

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

def deltaCandidates : List ℤ :=
  [-16, -8, -4, -2, -1, 0, 1, 2, 4, 8, 16]

end P2qJumps.Curve3936b1
