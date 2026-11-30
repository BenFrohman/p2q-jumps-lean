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
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.Coprime.Lemmas

/-!
# Curve3936b1

Released under Apache-2.0 license as described in the file LICENSE.
# Curve 3936.b1: finite exclusion and denominator form

Proves that the only integral points on y² = x³ - x² - 12 with y² | Δ are none,
and that every rational point has x-denominator a square and y-denominator a cube.
The remaining step to trivial torsion is the argument that a point with denominator parameter d ≥ 2 cannot be torsion (via formal group or denominator growth under the group law).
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

theorem resultant_identity (x : ℤ) :
    (3 * x - 164) * (x ^ 3 - x ^ 2 - 12) + (-x ^ 2 + 55 * x - 18) * (3 * x ^ 2 - 2 * x) = 1968 := by
  ring

def deltaCandidates : List ℤ :=
  [-16, -8, -4, -2, -1, 0, 1, 2, 4, 8, 16]

/-- Kernel search: `n ^ 2 ∣ 62976` with `n < 251` forces `n ≤ 16`. -/
theorem sq_dvd_disc_natAbs_le : ∀ n : ℕ, n < 251 → n ^ 2 ∣ 62976 → n ≤ 16 := by
  decide +kernel

theorem no_integral_point_of_y_sq_dvd_disc (x y : ℤ)
    (hcurve : y ^ 2 = x ^ 3 - x ^ 2 - 12)
    (hdvd : y = 0 ∨ y ^ 2 ∣ (-62976 : ℤ)) : False := by
  have hy : y ^ 2 ≤ 256 := by
    rcases hdvd with rfl | h
    · norm_num
    · have h1 : y ^ 2 ∣ (62976 : ℤ) := (dvd_neg).1 h
      have h2 : y.natAbs ^ 2 ∣ 62976 := by
        have h3 : ((y.natAbs : ℤ)) ^ 2 ∣ 62976 := by rw [Int.natAbs_sq]; exact h1
        exact_mod_cast h3
      have h4 : y.natAbs ^ 2 ≤ 62976 := Nat.le_of_dvd (by norm_num) h2
      have h5 : y.natAbs < 251 := by nlinarith
      have h6 := sq_dvd_disc_natAbs_le _ h5 h2
      have h7 : y.natAbs ^ 2 ≤ 256 :=
        calc y.natAbs ^ 2 ≤ 16 ^ 2 := Nat.pow_le_pow_left h6 2
          _ = 256 := by norm_num
      have h8 : ((y.natAbs : ℤ)) ^ 2 ≤ 256 := by exact_mod_cast h7
      rwa [Int.natAbs_sq] at h8
  have hlo : 2 ≤ x := by
    by_contra hx
    push_neg at hx
    nlinarith [sq_nonneg y, mul_nonneg (sq_nonneg x) (show (0 : ℤ) ≤ 1 - x by linarith)]
  have hhi : x ≤ 7 := by
    by_contra hx
    push_neg at hx
    nlinarith [mul_nonneg (sq_nonneg x) (show (0 : ℤ) ≤ x - 8 by linarith),
      mul_nonneg (show (0 : ℤ) ≤ x - 8 by linarith) (show (0 : ℤ) ≤ x + 8 by linarith)]
  have hyb : -16 ≤ y ∧ y ≤ 16 := by constructor <;> nlinarith
  obtain ⟨hy1, hy2⟩ := hyb
  interval_cases x <;> interval_cases y <;> revert hdvd hcurve <;> decide

/-- If `u ^ 3 = v ^ 2` for naturals with `1 ≤ u`, then `u = d ^ 2` and `v = d ^ 3`. -/
theorem nat_cube_eq_sq_exists_pow {u v : ℕ} (hu : 1 ≤ u) (heq : u ^ 3 = v ^ 2) :
    ∃ d : ℕ, 1 ≤ d ∧ u = d ^ 2 ∧ v = d ^ 3 := by
  have hu0 : (u : ℚ) ≠ 0 := by exact_mod_cast (show u ≠ 0 by omega)
  set q : ℚ := (v : ℚ) / (u : ℚ) with hqdef
  have hq2 : q ^ 2 = (u : ℚ) := by
    rw [hqdef, div_pow]
    have : ((v : ℚ)) ^ 2 = (u : ℚ) ^ 3 := by exact_mod_cast heq.symm
    rw [this]; field_simp
  have hq_den : q.den = 1 := by
    have h1 : (q ^ 2).den = q.den ^ 2 := Rat.den_pow q 2
    rw [hq2, Rat.den_natCast] at h1
    have h2 : q.den ^ 2 = 1 := h1.symm
    exact (pow_eq_one_iff (by norm_num)).1 h2
  have hq_nonneg : 0 ≤ q := div_nonneg (Nat.cast_nonneg v) (Nat.cast_nonneg u)
  have hnum_nonneg : 0 ≤ q.num := Rat.num_nonneg.mpr hq_nonneg
  have hqd : q = ((q.num.toNat : ℕ) : ℚ) := by
    have h := Rat.num_div_den q
    rw [hq_den, Nat.cast_one, div_one] at h
    rw [← h]
    have : ((q.num.toNat : ℕ) : ℤ) = q.num := Int.toNat_of_nonneg hnum_nonneg
    exact_mod_cast this.symm
  set d := q.num.toNat
  have hu_eq : u = d ^ 2 := by
    have h : ((d : ℚ)) ^ 2 = (u : ℚ) := by rw [← hqd]; exact hq2
    exact_mod_cast h.symm
  have hv_eq : v = d ^ 3 := by
    have h : ((d : ℚ)) ^ 3 = (v : ℚ) := by
      rw [← hqd, pow_succ, hq2, hqdef]; field_simp
    exact_mod_cast h.symm
  refine ⟨d, ?_, hu_eq, hv_eq⟩
  rcases Nat.eq_zero_or_pos d with h | h
  · rw [h] at hu_eq; omega
  · exact h

/-- Every rational point has x-denominator a square and y-denominator a cube. -/
theorem rat_den_square_cube {x y : ℚ} (hcurve : y ^ 2 = x ^ 3 - x ^ 2 - 12) :
    ∃ d : ℕ, 1 ≤ d ∧ x.den = d ^ 2 ∧ y.den = d ^ 3 := by
  have hb : (0 : ℤ) < (x.den : ℤ) := Int.natCast_pos.mpr x.den_pos
  have he : (0 : ℤ) < (y.den : ℤ) := Int.natCast_pos.mpr y.den_pos
  have hab : IsCoprime x.num (x.den : ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one]; simpa [Int.gcd] using x.reduced
  have hce : IsCoprime y.num (y.den : ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one]; simpa [Int.gcd] using y.reduced
  have hx : x = ((x.num : ℚ)) / (((x.den : ℤ)) : ℚ) := by simpa using (Rat.num_div_den x).symm
  have hy : y = ((y.num : ℚ)) / (((y.den : ℤ)) : ℚ) := by simpa using (Rat.num_div_den y).symm
  have key : y.num ^ 2 * (x.den : ℤ) ^ 3 =
      (y.den : ℤ) ^ 2 * (x.num ^ 3 - x.num ^ 2 * (x.den : ℤ) - 12 * (x.den : ℤ) ^ 3) := by
    have hbq : (((x.den : ℤ)) : ℚ) ≠ 0 := by exact_mod_cast hb.ne'
    have heq : (((y.den : ℤ)) : ℚ) ≠ 0 := by exact_mod_cast he.ne'
    have h := hcurve
    rw [hx, hy] at h
    have h' : (((y.num ^ 2 * (x.den : ℤ) ^ 3 : ℤ)) : ℚ) =
        (((y.den : ℤ) ^ 2 * (x.num ^ 3 - x.num ^ 2 * (x.den : ℤ) - 12 * (x.den : ℤ) ^ 3) : ℤ) : ℚ) := by
      push_cast
      field_simp at h
      linear_combination h
    exact_mod_cast h'
  generalize x.num = a at key hab
  generalize y.num = c at key hce
  have h1 : (y.den : ℤ) ^ 2 ∣ (x.den : ℤ) ^ 3 := by
    have hd : (y.den : ℤ) ^ 2 ∣ (x.den : ℤ) ^ 3 * c ^ 2 := ⟨_, by rw [mul_comm, key]⟩
    exact (hce.symm.pow (m := 2) (n := 2)).dvd_of_dvd_mul_right hd
  have h2 : (x.den : ℤ) ^ 3 ∣ (y.den : ℤ) ^ 2 := by
    have hQ : IsCoprime (x.den : ℤ) (a ^ 3 - a ^ 2 * (x.den : ℤ) - 12 * (x.den : ℤ) ^ 3) := by
      have h0 : IsCoprime (x.den : ℤ) (a ^ 3) := hab.symm.pow_right
      have : a ^ 3 - a ^ 2 * (x.den : ℤ) - 12 * (x.den : ℤ) ^ 3 =
          a ^ 3 + (x.den : ℤ) * (-(a ^ 2) - 12 * (x.den : ℤ) ^ 2) := by ring
      rw [this]
      exact h0.add_mul_left_right _
    have hd : (x.den : ℤ) ^ 3 ∣ (y.den : ℤ) ^ 2 * (a ^ 3 - a ^ 2 * (x.den : ℤ) - 12 * (x.den : ℤ) ^ 3) :=
      ⟨c ^ 2, by rw [← key]; ring⟩
    exact hQ.pow_left.dvd_of_dvd_mul_right hd
  have h3 : (x.den : ℤ) ^ 3 = (y.den : ℤ) ^ 2 :=
    Int.dvd_antisymm (by positivity) (by positivity) h2 h1
  have h4 : x.den ^ 3 = y.den ^ 2 := by exact_mod_cast h3
  exact nat_cube_eq_sq_exists_pow x.den_pos h4

end Curve3936b1
