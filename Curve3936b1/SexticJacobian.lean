/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Curve3936b1.SexticJacobian

Released under Apache-2.0 license as described in the file LICENSE.
-/

namespace SexticJacobian

open Polynomial

noncomputable def jacPoincare : Polynomial ℕ :=
  (1 + X + X ^ 2 + X ^ 3 + X ^ 4) ^ 6

noncomputable def hPrim (p : ℕ) : ℕ :=
  jacPoincare.coeff (24 - 6 * p)

noncomputable def hTotal (p : ℕ) : ℕ :=
  hPrim p + if p = 2 then 1 else 0

/-- Explicit expansion of `jacPoincare`, checked by `ring`. -/
theorem jacPoincare_expand : jacPoincare =
    1 + 6 * X + 21 * X ^ 2 + 56 * X ^ 3 + 126 * X ^ 4 + 246 * X ^ 5 + 426 * X ^ 6 +
      666 * X ^ 7 + 951 * X ^ 8 + 1246 * X ^ 9 + 1506 * X ^ 10 + 1686 * X ^ 11 +
      1751 * X ^ 12 + 1686 * X ^ 13 + 1506 * X ^ 14 + 1246 * X ^ 15 + 951 * X ^ 16 +
      666 * X ^ 17 + 426 * X ^ 18 + 246 * X ^ 19 + 126 * X ^ 20 + 56 * X ^ 21 + 21 * X ^ 22 +
      6 * X ^ 23 + X ^ 24 := by
  unfold jacPoincare
  ring

theorem sextic_fourfold_hodge_numbers :
    hTotal 4 = 1 ∧
    hTotal 3 = 426 ∧
    hPrim 2 = 1751 ∧
    hTotal 2 = 1752 := by
  unfold hTotal hPrim
  rw [jacPoincare_expand]
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [Polynomial.coeff_add, Polynomial.coeff_X_pow, Polynomial.coeff_X, Polynomial.coeff_one,
      Polynomial.coeff_ofNat_mul]

end SexticJacobian
