/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.Data.Int.Sqrt
import Mathlib.Tactic.NormNum

/-!
# Multiplicative height box check

The original intended claim was that for all 1 ≤ d ≤ 14 and all a with d² < a ≤ 204,
the integer a³ - a² d² - 12 d⁶ is never a square. That claim is FALSE: (d, a) = (1, 4) gives
4³ - 4²·1 - 12 = 36 = 6². So `heightBoxCheck = true` is not provable, and `decide` on it fails.

This file therefore proves the true statement `heightBoxCheck = false`, together with the explicit
counterexample. The claimed height bound max(|x.num|, x.den) ≤ 204 is NOT established by this
finite check, and the argument that every torsion point satisfies it is not included.
-/

namespace Curve3936b1.HeightBox

def heightBoxCheck : Bool :=
  (List.range 14).all fun i =>
    let d : ℤ := (i : ℤ) + 1
    let d2 : ℤ := d * d
    let d6 : ℤ := d2 * d2 * d2
    (List.range 205).all fun j =>
      let a : ℤ := (j : ℤ)
      if a ≤ d2 then
        true
      else
        let rhs : ℤ := a ^ 3 - a ^ 2 * d2 - 12 * d6
        let s : ℤ := Int.sqrt rhs
        decide (s * s ≠ rhs)

/-- The explicit counterexample to the original claim: (d, a) = (1, 4) gives 36 = 6². -/
theorem heightBox_counterexample : (4 : ℤ) ^ 3 - 4 ^ 2 * (1 * 1) - 12 * ((1 * 1) * (1 * 1) * (1 * 1)) = 6 * 6 := by
  norm_num

/-- The finite check fails (the original claim `heightBoxCheck = true` is false). -/
theorem heightBoxCheck_false : heightBoxCheck = false := by
  decide +kernel

end Curve3936b1.HeightBox
