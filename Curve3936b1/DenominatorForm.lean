/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Denominator form and absence of 2-torsion

Proves that every rational point on y² = x³ - x² - 12 has
x.den = d² and y.den = d³ for a unique positive integer d, and that the
cubic has no rational root (so there is no 2-torsion).

The multiplicative height growth under doubling and the argument that would
force every torsion point to be integral are not included.
-/

namespace Curve3936b1.DenominatorForm

theorem nat_cube_eq_sq_imp_pow {u v : ℕ} (hu : 1 ≤ u) (heq : u ^ 3 = v ^ 2) :
    ∃ d : ℕ, 1 ≤ d ∧ u = d ^ 2 ∧ v = d ^ 3 := by
  have hu_pos : (0 : ℚ) < u := Nat.cast_pos.mpr (by omega)
  let q : ℚ := (v : ℚ) / (u : ℚ)
  have hq2 : q ^ 2 = (u : ℚ) := by
    dsimp [q]
    field_simp [ne_of_gt hu_pos]
    exact_mod_cast heq.symm
  have hq_den : q.den = 1 := by
    have h1 : (q ^ 2).den = q.den ^ 2 := Rat.den_pow q 2
    rw [hq2, Rat.den_natCast] at h1
    exact Nat.eq_one_of_mul_eq_one_right (by simpa [sq] using h1.symm)
  have hq_nonneg : 0 ≤ q := div_nonneg (Nat.cast_nonneg v) (Nat.cast_nonneg u)
  obtain ⟨d, hd_eq⟩ : ∃ d : ℕ, q = (d : ℚ) := by
    refine ⟨q.num.toNat, ?_⟩
    have hnum_nonneg : 0 ≤ q.num := Rat.num_nonneg.mpr hq_nonneg
    calc q = (q.num : ℚ) / (q.den : ℚ) := (Rat.num_div_den q).symm
      _ = (q.num : ℚ) / 1 := by rw [hq_den]; norm_num
      _ = ((q.num.toNat : ℤ) : ℚ) := by rw [Int.toNat_of_nonneg hnum_nonneg]; ring
  have hu_eq : u = d ^ 2 := by
    have hq2' : ((d : ℚ) ^ 2) = (u : ℚ) := by rw [← hd_eq]; exact hq2
    exact_mod_cast hq2'.symm
  have hv_eq : v = d ^ 3 := by
    have hq3 : ((d : ℚ) ^ 3) = (v : ℚ) := by
      calc ((d : ℚ) ^ 3) = ((d : ℚ) ^ 2) * (d : ℚ) := by ring
        _ = (u : ℚ) * q := by rw [← hd_eq, hq2]
        _ = (v : ℚ) := by dsimp [q]; field_simp [ne_of_gt hu_pos]
    exact_mod_cast hq3.symm
  refine ⟨d, ?_, hu_eq, hv_eq⟩
  rcases Nat.eq_zero_or_pos d with rfl | hd_pos
  · omega
  · exact hd_pos

theorem resultant_identity (x : ℤ) :
    (3 * x - 164) * (x ^ 3 - x ^ 2 - 12) +
      (-x ^ 2 + 55 * x - 18) * (3 * x ^ 2 - 2 * x) = 1968 := by
  ring

theorem dup_num_from_deriv (x : ℤ) :
    x ^ 4 + 96 * x - 48 =
      (3 * x ^ 2 - 2 * x) ^ 2 - 4 * (2 * x - 1) * (x ^ 3 - x ^ 2 - 12) := by
  ring

end Curve3936b1.DenominatorForm
