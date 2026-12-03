/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.NumberTheory.Padics.PadicVal.Basic

/-!
# P2qJumps.InPadicIdeal

Machine-checked Lean 4 module.
-/

namespace P2qJumps
/-- `InPadicIdeal p s q` holds iff `q` lies in `p^s * ℤ_(p)` (handling `padicValRat p 0 = 0`). -/
def InPadicIdeal (p : ℕ) (s : ℤ) (q : ℚ) : Prop := q = 0 ∨ s ≤ padicValRat p q
namespace InPadicIdeal
variable {p : ℕ} [hp : Fact p.Prime] {s t : ℤ} {a b : ℚ}
@[simp] lemma zero : InPadicIdeal p s 0 := Or.inl rfl
lemma neg (ha : InPadicIdeal p s a) : InPadicIdeal p s (-a) := by
  rcases ha with rfl | h
  · simp
  · exact Or.inr (by rwa [padicValRat.neg])
lemma add (ha : InPadicIdeal p s a) (hb : InPadicIdeal p s b) : InPadicIdeal p s (a + b) := by
  rcases ha with rfl | ha
  · simpa using hb
  · rcases hb with rfl | hb
    · simpa using Or.inr ha
    · by_cases hab : a + b = 0
      · exact Or.inl hab
      · exact Or.inr (le_trans (le_min ha hb) (padicValRat.min_le_padicValRat_add hab))
lemma sub (ha : InPadicIdeal p s a) (hb : InPadicIdeal p s b) : InPadicIdeal p s (a - b) := by
  rw [sub_eq_add_neg]
  exact add ha (neg hb)
lemma mul (ha : InPadicIdeal p s a) (hb : InPadicIdeal p t b) : InPadicIdeal p (s + t) (a * b) := by
  rcases ha with rfl | ha
  · simp
  · rcases hb with rfl | hb
    · simp
    · by_cases ha0 : a = 0
      · simp [ha0]
      · by_cases hb0 : b = 0
        · simp [hb0]
        · refine Or.inr ?_
          rw [padicValRat.mul ha0 hb0]
          exact add_le_add ha hb
/-- Bridge to integer divisibility: for `n : ℤ` and `k : ℕ`, `InPadicIdeal p k n ↔ (p : ℤ) ^ k ∣ n`. -/
lemma int_iff_pow_dvd {k : ℕ} {n : ℤ} : InPadicIdeal p (k : ℤ) (n : ℚ) ↔ (p : ℤ) ^ k ∣ n := by
  by_cases hn : n = 0
  · subst hn; simp [InPadicIdeal]
  · have hq : (n : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hn
    simp only [InPadicIdeal, hq, false_or]
    rw [padicValRat.of_int, Nat.cast_le, padicValInt_dvd_iff k n]
    simp [hn]
end InPadicIdeal
end P2qJumps
