/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Finite exclusion for the model y² = x³ - x² - 12

Proves that no integral point on the curve satisfies y = 0 or y² | -62976.
The resultant identity (3x - 164)(x³ - x² - 12) + (-x² + 55x - 18)(3x² - 2x) = 1968
is recorded. The group-law argument that would control denominators of non-integral
points is not included; that step remains open.
-/

namespace Curve3936b1

theorem resultant_identity (x : ℤ) :
    (3 * x - 164) * (x ^ 3 - x ^ 2 - 12) +
      (-x ^ 2 + 55 * x - 18) * (3 * x ^ 2 - 2 * x) = 1968 := by
  ring

def deltaCandidates : List ℤ :=
  [-16, -8, -4, -2, -1, 0, 1, 2, 4, 8, 16]

theorem no_integral_point_in_box (x y : ℤ)
    (hcurve : y ^ 2 = x ^ 3 - x ^ 2 - 12)
    (hy : y ∈ deltaCandidates) : False := by
  have hy2 : 0 ≤ y ^ 2 ∧ y ^ 2 ≤ 256 := by
    have hcheck : deltaCandidates.all (fun z => decide (0 ≤ z ^ 2 ∧ z ^ 2 ≤ 256)) = true := by
      decide
    rw [List.all_eq_true] at hcheck
    exact of_decide_eq_true (hcheck y hy)
  have hx : -6 ≤ x ∧ x ≤ 6 := by
    constructor
    · by_contra hlt
      have : x ≤ -7 := by omega
      nlinarith [hy2.1]
    · by_contra hgt
      have : 7 ≤ x := by omega
      nlinarith [hy2.2]
  have hxmem : x ∈ (List.range 13).map (fun n : ℕ => (n : ℤ) - 6) := by
    rw [List.mem_map]
    refine ⟨(x + 6).toNat, List.mem_range.mpr ?_, ?_⟩ <;> omega
  have hbox :
      ((List.range 13).map (fun n : ℕ => (n : ℤ) - 6)).all (fun a =>
        deltaCandidates.all (fun b => decide (b ^ 2 ≠ a ^ 3 - a ^ 2 - 12))) = true := by
    decide
  rw [List.all_eq_true] at hbox
  have hrow := hbox x hxmem
  rw [List.all_eq_true] at hrow
  exact of_decide_eq_true (hrow y hy) hcurve


/-- If `y^2 ∣ 62976` and `y < 251`, then `y` is in `{0,1,2,4,8,16}`. -/
theorem sq_dvd_62976_lt : ∀ y : ℕ, y < 251 → y ^ 2 ∣ 62976 →
    y = 0 ∨ y = 1 ∨ y = 2 ∨ y = 4 ∨ y = 8 ∨ y = 16 := by
  decide +kernel

theorem sq_dvd_62976 (y : ℕ) (h : y ^ 2 ∣ 62976) :
    y = 0 ∨ y = 1 ∨ y = 2 ∨ y = 4 ∨ y = 8 ∨ y = 16 := by
  have hle : y ^ 2 ≤ 62976 := Nat.le_of_dvd (by norm_num) h
  have hy : y < 251 := by
    by_contra hc
    push_neg at hc
    nlinarith
  exact sq_dvd_62976_lt y hy h

/-- Membership in the Nagell–Lutz candidate list. -/
theorem mem_deltaCandidates_of_sq_dvd (y : ℤ)
    (h : y = 0 ∨ y ^ 2 ∣ (62976 : ℤ)) : y ∈ deltaCandidates := by
  rcases h with rfl | hd
  · decide
  · have hn : y.natAbs ^ 2 ∣ 62976 := by
      have hZ : ((y.natAbs : ℤ) ^ 2) ∣ (62976 : ℤ) := by
        rw [Int.natAbs_pow_two]
        exact hd
      exact_mod_cast hZ
    rcases sq_dvd_62976 y.natAbs hn with h0 | h1 | h2 | h4 | h8 | h16
    · simp [Int.natAbs_eq_zero.mp h0, deltaCandidates]
    · rcases Int.natAbs_eq_iff.mp h1 with h | h <;> simp [h, deltaCandidates]
    · rcases Int.natAbs_eq_iff.mp h2 with h | h <;> simp [h, deltaCandidates]
    · rcases Int.natAbs_eq_iff.mp h4 with h | h <;> simp [h, deltaCandidates]
    · rcases Int.natAbs_eq_iff.mp h8 with h | h <;> simp [h, deltaCandidates]
    · rcases Int.natAbs_eq_iff.mp h16 with h | h <;> simp [h, deltaCandidates]

/-- No integral point of the model has `y = 0` or `y^2 ∣ Δ = -62976`. -/
theorem no_integral_point_of_y_sq_dvd_disc (x y : ℤ)
    (hcurve : y ^ 2 = x ^ 3 - x ^ 2 - 12)
    (hdvd : y = 0 ∨ y ^ 2 ∣ (-62976 : ℤ)) : False := by
  have hpos : y = 0 ∨ y ^ 2 ∣ (62976 : ℤ) := by
    rcases hdvd with h | h
    · exact Or.inl h
    · exact Or.inr ((Int.dvd_neg).1 h)
  exact no_integral_point_in_box x y hcurve (mem_deltaCandidates_of_sq_dvd y hpos)

end Curve3936b1
