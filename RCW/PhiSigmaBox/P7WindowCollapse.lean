/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Data.Rat.Defs

/-!
# RCW.PhiSigmaBox.P7WindowCollapse

The arithmetic identity behind the p = 7 abundancy-window ceiling, and the ceiling
it gives for q ≥ 147. This module proves only the two statements below about the
rational function (57 (q+1) + 12) / (49 q + 12). It does not formalize the
abundancy interpretation of the numerator and denominator; residual cases R2, R3
and ω ≥ 4 remain open and are not addressed here.

The coefficient 899 = 29 · 31.
-/

namespace RCW.PhiSigmaBox.P7WindowCollapse

/-- `2816 (49 q + 12) = 2405 (57 (q + 1) + 12) + 899 (q - 147)`, for every integer `q`. -/
theorem p7_window_identity (q : ℤ) :
    2816 * (49 * q + 12) = 2405 * (57 * (q + 1) + 12) + 899 * (q - 147) := by
  ring

/-- For rational `q ≥ 147`, the ratio `(57 (q + 1) + 12) / (49 q + 12)` is at most `2816 / 2405`. -/
theorem p7_abundancy_window_upper (q : ℚ) (hq : 147 ≤ q) :
    (57 * (q + 1) + 12) / (49 * q + 12) ≤ 2816 / 2405 := by
  have hpos : 0 < 49 * q + 12 := by linarith
  rw [div_le_div_iff₀ hpos (by norm_num)]
  linarith

end RCW.PhiSigmaBox.P7WindowCollapse
