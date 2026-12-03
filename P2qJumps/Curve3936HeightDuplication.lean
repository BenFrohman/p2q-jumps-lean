/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# P2qJumps.Curve3936HeightDuplication

Machine-checked Lean 4 module.
-/

namespace P2qJumps.Curve3936HeightDuplication

def multHeight (x : ℚ) : ℕ := max x.num.natAbs x.den

def dupNum (a u : ℤ) : ℤ := a ^ 4 + 96 * a * u ^ 3 - 48 * u ^ 4
def dupDen (a u : ℤ) : ℤ := 4 * u * (a ^ 3 - a ^ 2 * u - 12 * u ^ 3)

theorem dup_upper_bounds (a u : ℤ) :
    |dupNum a u| ≤ 145 * (max |a| |u|) ^ 4 ∧
    |dupDen a u| ≤ 56 * (max |a| |u|) ^ 4 := by
  set M := max |a| |u|
  have ha : |a| ≤ M := le_max_left _ _
  have hu : |u| ≤ M := le_max_right _ _
  have hM0 : 0 ≤ M := le_trans (abs_nonneg a) ha
  have mono : ∀ i j : ℕ, -(M ^ (i + j)) ≤ a ^ i * u ^ j ∧ a ^ i * u ^ j ≤ M ^ (i + j) := by
    intro i j
    apply abs_le.mp
    rw [abs_mul, abs_pow, abs_pow, pow_add]
    exact mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) ha _) (pow_le_pow_left₀ (abs_nonneg _) hu _)
      (by positivity) (pow_nonneg hM0 _)
  obtain ⟨m40a, m40b⟩ := mono 4 0
  obtain ⟨m13a, m13b⟩ := mono 1 3
  obtain ⟨m04a, m04b⟩ := mono 0 4
  obtain ⟨m31a, m31b⟩ := mono 3 1
  obtain ⟨m22a, m22b⟩ := mono 2 2
  simp only [pow_zero, mul_one, one_mul, pow_one] at m40a m40b m13a m13b m04a m04b m31a m31b m22a m22b
  norm_num at m40a m40b m13a m13b m04a m04b m31a m31b m22a m22b
  unfold dupNum dupDen
  constructor
  · rw [abs_le]; constructor <;> linarith
  · rw [abs_le]; constructor <;> nlinarith

end P2qJumps.Curve3936HeightDuplication
