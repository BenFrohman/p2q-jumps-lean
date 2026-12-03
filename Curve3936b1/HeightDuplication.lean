/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.Data.Int.GCD
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Curve3936b1.HeightDuplication

Released under Apache-2.0 license as described in the file LICENSE.
-/

namespace Curve3936b1.HeightDuplication

def multHeight (x : ℚ) : ℕ :=
  max x.num.natAbs x.den

theorem multHeight_pos (x : ℚ) : 1 ≤ multHeight x :=
  le_max_of_le_right x.pos

def dupNum (a u : ℤ) : ℤ :=
  a ^ 4 + 96 * a * u ^ 3 - 48 * u ^ 4

def dupDen (a u : ℤ) : ℤ :=
  4 * u * (a ^ 3 - a ^ 2 * u - 12 * u ^ 3)

def sylvesterP1 (a u : ℤ) : ℤ := -12 * a ^ 2 * u + 8 * a * u ^ 2 + 4 * u ^ 3
def sylvesterQ1 (a u : ℤ) : ℤ := 3 * a ^ 3 + a ^ 2 * u + 324 * u ^ 3

def sylvesterP2 (a u : ℤ) : ℤ := 82 * a ^ 3 - 60 * a ^ 2 * u + 12 * a * u ^ 2 - 864 * u ^ 3
def sylvesterQ2 (a u : ℤ) : ℤ := 15 * a ^ 3 + 12 * a ^ 2 * u - 1740 * a * u ^ 2 + 864 * u ^ 3

theorem dup_sylvester_u7 (a u : ℤ) :
    sylvesterP1 a u * dupNum a u + sylvesterQ1 a u * dupDen a u = -15744 * u ^ 7 := by
  unfold sylvesterP1 sylvesterQ1 dupNum dupDen
  ring

theorem dup_sylvester_a7 (a u : ℤ) :
    sylvesterP2 a u * dupNum a u + sylvesterQ2 a u * dupDen a u = 82 * a ^ 7 := by
  unfold sylvesterP2 sylvesterQ2 dupNum dupDen
  ring

-- This file contains only the definitions and the two Sylvester identities above. The height
-- bounds under doubling are `P2qJumps.Curve3936HeightDuplication.dup_upper_bounds` (upper) and
-- `P2qJumps.Curve3936Torsion.mulHeight_two_nsmul_ge` (lower).

end Curve3936b1.HeightDuplication
