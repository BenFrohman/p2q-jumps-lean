/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.Coprime.Lemmas

/-!
# Curve3936b1Complete

Released under Apache-2.0 license as described in the file LICENSE.
# Curve 3936.b1: verified pieces toward trivial torsion

Proved:
- discriminant Δ = -62976
- no rational roots of the cubic, hence no 2-torsion and y ≠ 0 for affine points
- every rational point has x-denominator a square and y-denominator a cube
  (`Curve3936b1.rat_den_square_cube` in `Curve3936b1.lean`)
- resultant identities for the duplication numerator

Remaining for trivial torsion:
- the multiplicative height inequality under doubling
- the totient argument that an odd-order torsion point cannot have large denominator
- the finite check that no solutions exist for 2 ≤ d ≤ bound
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

theorem cubic_no_rat_root (x : ℚ) : x ^ 3 - x ^ 2 - 12 ≠ 0 := by
  intro h0
  have hb : (0 : ℤ) < (x.den : ℤ) := Int.natCast_pos.mpr x.den_pos
  have hab : IsCoprime x.num (x.den : ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one]
    simpa [Int.gcd] using x.reduced
  have hx : x = ((x.num : ℚ)) / (((x.den : ℤ)) : ℚ) := by
    simpa using (Rat.num_div_den x).symm
  generalize x.num = a at hx hab
  generalize (x.den : ℤ) = b at hx hab hb
  subst hx
  have hbq : (b : ℚ) ≠ 0 := by exact_mod_cast hb.ne'
  have hq : ((a ^ 3 - a ^ 2 * b - 12 * b ^ 3 : ℤ) : ℚ)
      = (((a : ℚ) / b) ^ 3 - ((a : ℚ) / b) ^ 2 - 12) * (b : ℚ) ^ 3 := by
    push_cast
    field_simp
  rw [h0, zero_mul] at hq
  have hz : a ^ 3 - a ^ 2 * b - 12 * b ^ 3 = 0 := by exact_mod_cast hq
  have hdvd : b ∣ a ^ 3 := ⟨a ^ 2 + 12 * b ^ 2, by linear_combination hz⟩
  have hunit : IsUnit b := (hab.symm.pow_right (n := 3)).isUnit_of_dvd' (dvd_refl b) hdvd
  have hb1 : b = 1 := by
    rcases Int.isUnit_iff.1 hunit with h | h
    · exact h
    · omega
  rw [hb1] at hz
  have hlo : 3 ≤ a ∨ a ≤ 2 := by omega
  rcases hlo with h | h
  · nlinarith [mul_nonneg (sq_nonneg a) (show (0 : ℤ) ≤ a - 3 by linarith)]
  · rcases (show a ≤ 1 ∨ a = 2 by omega) with h' | h'
    · nlinarith [mul_nonneg (sq_nonneg a) (show (0 : ℤ) ≤ 1 - a by linarith)]
    · subst h'; norm_num at hz

theorem resultant_identity (x : ℤ) :
    (3 * x - 164) * (x ^ 3 - x ^ 2 - 12) + (-x ^ 2 + 55 * x - 18) * (3 * x ^ 2 - 2 * x) = 1968 := by
  ring

theorem dup_num_from_deriv (x : ℤ) :
    x ^ 4 + 96 * x - 48 = (3 * x ^ 2 - 2 * x) ^ 2 - 4 * (2 * x - 1) * (x ^ 3 - x ^ 2 - 12) := by
  ring

end Curve3936b1.Complete
