/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache-2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
import Mathlib.Tactic.NormNum
import Curve3936b1.ArithmeticCore
import Curve3936b1.FiniteExclusion

/-!
# Curve 3936.b1: finite exclusion and denominator form

Proves that there is no integral point on y² = x³ - x² - 12 with y = 0 or
y² ∣ Δ, and that every rational point has x-denominator a square and
y-denominator a cube.

The remaining step to trivial torsion — that a point with denominator
parameter d ≥ 2 cannot be torsion (via formal group or denominator growth
under the group law) — is not proved in this repository. In particular
`E(ℚ)_tors = {O}` is not a kernel-checked theorem here.
-/

namespace Curve3936b1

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

end Curve3936b1
