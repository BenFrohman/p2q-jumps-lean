/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
import Mathlib.Tactic.NormNum
import Curve3936b1.ArithmeticCore

/-!
# Curve 3936.b1: verified pieces toward trivial torsion

Proved:
- discriminant Δ = -62976
- no rational roots of the cubic, hence no 2-torsion and y ≠ 0 for affine points
- every rational point has x-denominator a square and y-denominator a cube
- resultant identities for the duplication numerator

Remaining for trivial torsion (not proved here):
- the multiplicative height inequality under doubling
- the totient argument that an odd-order torsion point cannot have large denominator
- the finite check that no solutions exist for 2 ≤ d ≤ bound

Consequently `E(ℚ)_tors = {O}` is not a kernel-checked theorem in this file.
-/

namespace Curve3936b1.Complete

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

end Curve3936b1.Complete
