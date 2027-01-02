/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import P2qJumps.R3S
import Mathlib.Data.Int.ModEq

/-!
# Linear Hensel case for `L(p) = p^3 - p^2 - 12`

Two elementary lemmas.

* `Lpoly_sub_mod_sq`: with `d = r - p`,
  `L(r - d) ≡ (3d^2 + 2d) r - (d^3 + d^2 + 12) [ZMOD r^2]`.
* `no_sq_dvd_of_small_diff`: if `p < r` and `3 (r - p)^2 + 2 (r - p) < r`, then
  `r^2 ∤ L(p)`.

Scope. The hypothesis `3 d^2 + 2 d < r` forces `d = r - p` to be small compared with `r`,
so this covers a smaller region than the narrow Hensel strip
`narrow_hensel_strip_empty_nat` (`P2qJumps/HenselStripRunge.lean`, which assumes
`(r - p)^2 < 15 p` and `10^6 < r`). Nothing here changes `R3VHenselStripWide`, the
reductions in `P2qJumps/Omega4Asymptotic.lean`, or the narrow-strip proof, and nothing here
closes the wide strip.
-/

namespace P2qJumps

/-- With `d = r - p`, `L(r - d) ≡ (3d^2 + 2d) r - (d^3 + d^2 + 12) [ZMOD r^2]`, because
`L(r - d) = r^2 (r - 3d - 1) + (3d^2 + 2d) r - (d^3 + d^2 + 12)`. -/
lemma Lpoly_sub_mod_sq (r d : ℤ) :
    Lpoly (r - d) ≡ (3 * d ^ 2 + 2 * d) * r - (d ^ 3 + d ^ 2 + 12) [ZMOD r ^ 2] := by
  rw [Int.modEq_iff_dvd]
  exact ⟨-(r - 3 * d - 1), by unfold Lpoly; ring⟩

/-- **Linear case.** If `p < r` and `3 (r - p)^2 + 2 (r - p) < r`, then `r^2 ∤ L(p)`.
The hypothesis describes a smaller region than the narrow Hensel strip. -/
lemma no_sq_dvd_of_small_diff (p r : ℕ) (hpr : p < r)
    (hd : 3 * (r - p) ^ 2 + 2 * (r - p) < r) : ¬ ((r : ℤ) ^ 2 ∣ Lpoly p) := by
  intro hdvd
  set d : ℕ := r - p with hdn
  have hd1 : 1 ≤ d := by omega
  have hpd : p + d = r := by omega
  -- integer versions
  have hD1 : (1 : ℤ) ≤ (d : ℤ) := by exact_mod_cast hd1
  have hpD : (p : ℤ) = (r : ℤ) - d := by
    have : (p : ℤ) + d = r := by exact_mod_cast hpd
    linarith
  have hsmall : 3 * (d : ℤ) ^ 2 + 2 * d < (r : ℤ) := by exact_mod_cast hd
  have hR6 : 6 ≤ (r : ℤ) := by nlinarith
  -- r^2 divides A
  have hmod := Lpoly_sub_mod_sq (r : ℤ) (d : ℤ)
  rw [← hpD] at hmod
  have hdvd' : (r : ℤ) ^ 2 ∣ Lpoly p := hdvd
  have hA : (r : ℤ) ^ 2 ∣ (3 * (d : ℤ) ^ 2 + 2 * (d : ℤ)) * (r : ℤ) - ((d : ℤ) ^ 3 + (d : ℤ) ^ 2 + 12) :=
    Int.modEq_zero_iff_dvd.mp (hmod.symm.trans (Int.modEq_zero_iff_dvd.mpr hdvd'))
  set A : ℤ := (3 * (d : ℤ) ^ 2 + 2 * (d : ℤ)) * (r : ℤ) - ((d : ℤ) ^ 3 + (d : ℤ) ^ 2 + 12) with hAdef
  -- bounds on A
  have hlin0 : 0 ≤ 3 * (d : ℤ) ^ 2 + 2 * (d : ℤ) := by positivity
  have hlow : 0 ≤ (3 * (d : ℤ) ^ 2 + 2 * (d : ℤ)) * (r : ℤ) := mul_nonneg hlin0 (by linarith)
  have hupp : (3 * (d : ℤ) ^ 2 + 2 * (d : ℤ)) * (r : ℤ) < (r : ℤ) ^ 2 := by nlinarith
  have hcube_pos : 0 < (d : ℤ) ^ 3 + (d : ℤ) ^ 2 + 12 := by positivity
  have hD2 : 3 * (d : ℤ) ^ 2 < (r : ℤ) := by nlinarith
  have hDp : (d : ℤ) + 1 < (r : ℤ) := by nlinarith
  have hcube_lt : (d : ℤ) ^ 3 + (d : ℤ) ^ 2 + 12 < (r : ℤ) ^ 2 := by
    nlinarith [mul_lt_mul_of_pos_right hD2 (show (0 : ℤ) < (d : ℤ) + 1 by linarith),
      mul_lt_mul_of_pos_left hDp (show (0 : ℤ) < (r : ℤ) by linarith)]
  have hlo : -(r : ℤ) ^ 2 < A := by rw [hAdef]; linarith
  have hhi : A < (r : ℤ) ^ 2 := by rw [hAdef]; linarith
  have hA0 : A = 0 := Int.eq_zero_of_abs_lt_dvd hA (abs_lt.mpr ⟨hlo, hhi⟩)
  -- A = 0 gives the contradiction
  have heq : (d : ℤ) ^ 3 + (d : ℤ) ^ 2 + 12 = (3 * (d : ℤ) ^ 2 + 2 * (d : ℤ)) * (r : ℤ) := by
    rw [hAdef] at hA0; linarith
  have hgt : (3 * (d : ℤ) ^ 2 + 2 * (d : ℤ)) ^ 2 < (3 * (d : ℤ) ^ 2 + 2 * (d : ℤ)) * (r : ℤ) := by nlinarith
  nlinarith [sq_nonneg ((d : ℤ) ^ 2), sq_nonneg (d : ℤ)]

end P2qJumps
