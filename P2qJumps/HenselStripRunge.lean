/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.Tactic
import P2qJumps.R3S

/-!
# The narrow Hensel strip for `N = r^3 V`: Runge squeeze

`narrow_hensel_strip_empty`: there are no integers `p, r` with `10^6 < r`, `p < r`,
`(r - p)^2 < 15 p` and `r^2 ∣ L(p) = p^3 - p^2 - 12` (no primality needed).

Proof (Runge's method). Put `d = r - p`. Since
`L(r - d) = r^3 - (3d+1) r^2 + (3d^2+2d) r - (d^3+d^2+12)`, `r^2 ∣ L(p)` gives an integer `m`
with `m r^2 = (3d^2+2d) r - (d^3+d^2+12)`. The strip hypothesis forces `1 ≤ m ≤ 44` and
`m * 10^6 < 3d^2+2d`. Then `y = 2mr - (3d^2+2d)` satisfies
`y^2 = Δ_m(d) = (3d^2+2d)^2 - 4m(d^3+d^2+12)`, and for each `m` the number `9 Δ_m(d)` lies
strictly between `a^2` and `(a+1)^2` for an explicit integer quadratic `a = a_m(d)`
(Ben's `Q_m = 9d^2 + (6-2m)d + b_m`, `b_m = ((36-36m)-(6-2m)^2)/18` rounded down, or `Q_m - 1`).
So `3|y|` would lie strictly between consecutive integers. No finite search is needed: the
range `d ≤ 4492` where Ben's squeeze could fail is excluded by `m * 10^6 < 3d^2+2d` for
`m ≤ 44`, and `m = 45` is excluded by the strip.

The hypothesis `(r - p)^2 < 15 p` is **assumed**, not proved; the wide part of the strip
(`(r-p)^2 ≥ 15 p`) is untouched by this file.

Residual status (1 Dec 2026). The informal name `regime2_narrow_hensel_strip_empty` is not a
Lean declaration; the theorems below are `narrow_hensel_strip_empty` and
`narrow_hensel_strip_empty_nat`. Both take the strip bound as a hypothesis `hstrip`; the bound
is not derived from the jump equations. The wide strip, Regime 2, and the full residual stay
open. Python/PARI sweeps (Runge cutoff `d ≤ 4492`, brute force over primes `p ≤ 2 * 10^6`, and
the author's `p = 7`, `k = 6, 7, 8` zero-hit runs) are evidence only and are not used by any
theorem in this file.
-/

namespace P2qJumps.HenselRunge

/-- No integer square strictly between consecutive squares. -/
theorem no_sq_between {a z : ℤ} (ha : 0 ≤ a) (h1 : a ^ 2 < z ^ 2) (h2 : z ^ 2 < (a + 1) ^ 2) :
    False := by
  have k1 : |a| < |z| := sq_lt_sq.mp h1
  have k2 : |z| < |a + 1| := sq_lt_sq.mp h2
  rw [abs_of_nonneg ha] at k1
  rw [abs_of_nonneg (show (0 : ℤ) ≤ a + 1 by linarith)] at k2
  linarith [Int.add_one_le_of_lt k1]

theorem tail_1 (d y : ℤ) (hd0 : 0 < d) (hd : 1 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 1 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (578 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 1 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 578 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (4) * d + (-1)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_2 (d y : ℤ) (hd0 : 0 < d) (hd : 2 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 2 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (817 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 2 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 817 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (2) * d + (-3)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_3 (d y : ℤ) (hd0 : 0 < d) (hd : 3 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 3 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (1000 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 3 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 1000 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (0) * d + (-5)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_4 (d y : ℤ) (hd0 : 0 < d) (hd : 4 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 4 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (1155 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 4 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 1155 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-2) * d + (-7)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_5 (d y : ℤ) (hd0 : 0 < d) (hd : 5 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 5 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (1291 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 5 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 1291 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-4) * d + (-9)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_6 (d y : ℤ) (hd0 : 0 < d) (hd : 6 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 6 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (1414 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 6 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 1414 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-6) * d + (-13)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_7 (d y : ℤ) (hd0 : 0 < d) (hd : 7 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 7 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (1528 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 7 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 1528 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-8) * d + (-16)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_8 (d y : ℤ) (hd0 : 0 < d) (hd : 8 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 8 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (1633 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 8 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 1633 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-10) * d + (-20)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_9 (d y : ℤ) (hd0 : 0 < d) (hd : 9 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 9 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (1732 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 9 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 1732 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-12) * d + (-25)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_10 (d y : ℤ) (hd0 : 0 < d) (hd : 10 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 10 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (1826 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 10 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 1826 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-14) * d + (-29)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_11 (d y : ℤ) (hd0 : 0 < d) (hd : 11 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 11 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (1915 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 11 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 1915 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-16) * d + (-35)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_12 (d y : ℤ) (hd0 : 0 < d) (hd : 12 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 12 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2000 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 12 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 2000 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-18) * d + (-41)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_13 (d y : ℤ) (hd0 : 0 < d) (hd : 13 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 13 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2082 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 13 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 2082 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-20) * d + (-47)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_14 (d y : ℤ) (hd0 : 0 < d) (hd : 14 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 14 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2160 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 14 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 2160 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-22) * d + (-53)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_15 (d y : ℤ) (hd0 : 0 < d) (hd : 15 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 15 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2236 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 15 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 2236 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-24) * d + (-61)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_16 (d y : ℤ) (hd0 : 0 < d) (hd : 16 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 16 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2310 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 16 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 2310 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-26) * d + (-68)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_17 (d y : ℤ) (hd0 : 0 < d) (hd : 17 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 17 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2381 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 17 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 2381 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-28) * d + (-76)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_18 (d y : ℤ) (hd0 : 0 < d) (hd : 18 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 18 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2450 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 18 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 2450 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-30) * d + (-85)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_19 (d y : ℤ) (hd0 : 0 < d) (hd : 19 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 19 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2517 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 19 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  rcases le_or_gt d 2978 with hs | hs
  · have hl : 0 ≤ d - 2517 := by linarith
    have hu : 0 ≤ 2978 - d := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-32) * d + (-94)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
  · have hl : 0 ≤ d - 2979 := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-32) * d + (-93)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_20 (d y : ℤ) (hd0 : 0 < d) (hd : 20 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 20 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2582 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 20 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 2582 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-34) * d + (-103)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_21 (d y : ℤ) (hd0 : 0 < d) (hd : 21 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 21 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2646 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 21 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 2646 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-36) * d + (-113)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_22 (d y : ℤ) (hd0 : 0 < d) (hd : 22 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 22 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2708 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 22 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 2708 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-38) * d + (-123)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_23 (d y : ℤ) (hd0 : 0 < d) (hd : 23 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 23 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2769 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 23 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  rcases le_or_gt d 5322 with hs | hs
  · have hl : 0 ≤ d - 2769 := by linarith
    have hu : 0 ≤ 5322 - d := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-40) * d + (-134)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
  · have hl : 0 ≤ d - 5323 := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-40) * d + (-133)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_24 (d y : ℤ) (hd0 : 0 < d) (hd : 24 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 24 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2829 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 24 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 2829 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-42) * d + (-145)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_25 (d y : ℤ) (hd0 : 0 < d) (hd : 25 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 25 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2887 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 25 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 2887 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-44) * d + (-156)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_26 (d y : ℤ) (hd0 : 0 < d) (hd : 26 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 26 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (2944 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 26 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 2944 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-46) * d + (-168)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_27 (d y : ℤ) (hd0 : 0 < d) (hd : 27 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 27 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3000 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 27 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 3000 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-48) * d + (-181)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_28 (d y : ℤ) (hd0 : 0 < d) (hd : 28 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 28 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3055 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 28 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  rcases le_or_gt d 9652 with hs | hs
  · have hl : 0 ≤ d - 3055 := by linarith
    have hu : 0 ≤ 9652 - d := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-50) * d + (-194)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
  · have hl : 0 ≤ d - 9653 := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-50) * d + (-193)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_29 (d y : ℤ) (hd0 : 0 < d) (hd : 29 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 29 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3109 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 29 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 3109 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-52) * d + (-207)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_30 (d y : ℤ) (hd0 : 0 < d) (hd : 30 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 30 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3162 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 30 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 3162 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-54) * d + (-221)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_31 (d y : ℤ) (hd0 : 0 < d) (hd : 31 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 31 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3215 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 31 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 3215 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-56) * d + (-235)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_32 (d y : ℤ) (hd0 : 0 < d) (hd : 32 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 32 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3266 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 32 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  rcases le_or_gt d 14444 with hs | hs
  · have hl : 0 ≤ d - 3266 := by linarith
    have hu : 0 ≤ 14444 - d := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-58) * d + (-250)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
  · have hl : 0 ≤ d - 14445 := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-58) * d + (-249)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_33 (d y : ℤ) (hd0 : 0 < d) (hd : 33 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 33 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3317 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 33 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 3317 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-60) * d + (-265)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_34 (d y : ℤ) (hd0 : 0 < d) (hd : 34 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 34 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3367 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 34 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  rcases le_or_gt d 4342 with hs | hs
  · have hl : 0 ≤ d - 3367 := by linarith
    have hu : 0 ≤ 4342 - d := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-62) * d + (-281)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
  · have hl : 0 ≤ d - 4343 := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-62) * d + (-280)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_35 (d y : ℤ) (hd0 : 0 < d) (hd : 35 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 35 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3416 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 35 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  rcases le_or_gt d 4738 with hs | hs
  · have hl : 0 ≤ d - 3416 := by linarith
    have hu : 0 ≤ 4738 - d := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-64) * d + (-297)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
  · have hl : 0 ≤ d - 4739 := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-64) * d + (-296)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_36 (d y : ℤ) (hd0 : 0 < d) (hd : 36 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 36 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3464 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 36 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 3464 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-66) * d + (-313)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_37 (d y : ℤ) (hd0 : 0 < d) (hd : 37 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 37 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3512 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 37 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  rcases le_or_gt d 22374 with hs | hs
  · have hl : 0 ≤ d - 3512 := by linarith
    have hu : 0 ≤ 22374 - d := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-68) * d + (-330)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
  · have hl : 0 ≤ d - 22375 := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-68) * d + (-329)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_38 (d y : ℤ) (hd0 : 0 < d) (hd : 38 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 38 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3559 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 38 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 3559 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-70) * d + (-347)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_39 (d y : ℤ) (hd0 : 0 < d) (hd : 39 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 39 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3606 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 39 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 3606 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-72) * d + (-365)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_40 (d y : ℤ) (hd0 : 0 < d) (hd : 40 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 40 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3652 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 40 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  rcases le_or_gt d 4051 with hs | hs
  · have hl : 0 ≤ d - 3652 := by linarith
    have hu : 0 ≤ 4051 - d := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-74) * d + (-384)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
  · have hl : 0 ≤ d - 4052 := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-74) * d + (-383)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_41 (d y : ℤ) (hd0 : 0 < d) (hd : 41 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 41 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3697 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 41 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  rcases le_or_gt d 30478 with hs | hs
  · have hl : 0 ≤ d - 3697 := by linarith
    have hu : 0 ≤ 30478 - d := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-76) * d + (-402)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
  · have hl : 0 ≤ d - 30479 := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-76) * d + (-401)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_42 (d y : ℤ) (hd0 : 0 < d) (hd : 42 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 42 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3742 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 42 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  have hl : 0 ≤ d - 3742 := by linarith
  refine no_sq_between (a := 9 * d ^ 2 + (-78) * d + (-421)) (z := 3 * y) ?_ ?_ ?_
  · nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]
  · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_43 (d y : ℤ) (hd0 : 0 < d) (hd : 43 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 43 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3786 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 43 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  rcases le_or_gt d 8803 with hs | hs
  · have hl : 0 ≤ d - 3786 := by linarith
    have hu : 0 ≤ 8803 - d := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-80) * d + (-441)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
  · have hl : 0 ≤ d - 8804 := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-80) * d + (-440)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]

theorem tail_44 (d y : ℤ) (hd0 : 0 < d) (hd : 44 * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * 44 * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : (3830 : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * 44 * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
  rcases le_or_gt d 9433 with hs | hs
  · have hl : 0 ≤ d - 3830 := by linarith
    have hu : 0 ≤ 9433 - d := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-82) * d + (-461)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
    · rw [h9]; nlinarith [mul_nonneg hl hl, mul_nonneg hl hu, hu]
  · have hl : 0 ≤ d - 9434 := by linarith
    refine no_sq_between (a := 9 * d ^ 2 + (-82) * d + (-460)) (z := 3 * y) ?_ ?_ ?_
    · nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]
    · rw [h9]; nlinarith [mul_nonneg hl hl]

/-- **Narrow Hensel strip.** No integers `p, r` with `10^6 < r`, `p < r`,
`(r - p)^2 < 15 p` and `r^2 ∣ p^3 - p^2 - 12`.
The bound `(r - p)^2 < 15 p` is the hypothesis `hstrip`; it is assumed, not derived.
This is the theorem referred to informally as `regime2_narrow_hensel_strip_empty`
(that name is not a declaration). The wide strip and Regime 2 remain open. -/
theorem narrow_hensel_strip_empty (p r : ℤ) (hr : 10 ^ 6 < r) (hpr : p < r)
    (hstrip : (r - p) ^ 2 < 15 * p) (hdiv : r ^ 2 ∣ Lpoly p) : False := by
  obtain ⟨d, rfl⟩ : ∃ d, p = r - d := ⟨r - p, by ring⟩
  have hd0 : 0 < d := by linarith
  have hs : d ^ 2 < 15 * (r - d) := by simpa using hstrip
  have hr0 : 0 < r := by linarith
  have hL : Lpoly (r - d) = r ^ 2 * (r - 3 * d - 1) +
      ((3 * d ^ 2 + 2 * d) * r - (d ^ 3 + d ^ 2 + 12)) := by
    unfold Lpoly; ring
  obtain ⟨m, hm⟩ : r ^ 2 ∣ (3 * d ^ 2 + 2 * d) * r - (d ^ 3 + d ^ 2 + 12) := by
    have := dvd_sub hdiv (dvd_mul_right (r ^ 2) (r - 3 * d - 1))
    rw [hL] at this
    simpa using this
  have hC : 0 < d ^ 3 + d ^ 2 + 12 := by positivity
  -- `m ≤ 44`
  have hB : 3 * d ^ 2 + 2 * d < 45 * r := by nlinarith
  have hm44 : m ≤ 44 := by
    by_contra h
    push_neg at h
    have : 45 * r ^ 2 ≤ r ^ 2 * m := by nlinarith
    nlinarith
  -- `1 ≤ m`
  have hm1 : 1 ≤ m := by
    by_contra h
    push_neg at h
    have hle : (3 * d ^ 2 + 2 * d) * r ≤ d ^ 3 + d ^ 2 + 12 := by nlinarith
    rcases le_or_gt d 4 with h4 | h4
    · interval_cases d <;> nlinarith
    · have : d ^ 3 < 15 * d * r := by nlinarith
      nlinarith
  -- `m * 10^6 < 3d^2 + 2d`
  have hmr : m * r < 3 * d ^ 2 + 2 * d := by
    by_contra h
    push_neg at h
    nlinarith
  have hbig : m * 10 ^ 6 < 3 * d ^ 2 + 2 * d := by nlinarith
  have hy : (2 * m * r - (3 * d ^ 2 + 2 * d)) ^ 2 =
      (3 * d ^ 2 + 2 * d) ^ 2 - 4 * m * (d ^ 3 + d ^ 2 + 12) := by
    linear_combination (-4 * m) * hm
  interval_cases m
  · exact tail_1 d _ hd0 hbig hy
  · exact tail_2 d _ hd0 hbig hy
  · exact tail_3 d _ hd0 hbig hy
  · exact tail_4 d _ hd0 hbig hy
  · exact tail_5 d _ hd0 hbig hy
  · exact tail_6 d _ hd0 hbig hy
  · exact tail_7 d _ hd0 hbig hy
  · exact tail_8 d _ hd0 hbig hy
  · exact tail_9 d _ hd0 hbig hy
  · exact tail_10 d _ hd0 hbig hy
  · exact tail_11 d _ hd0 hbig hy
  · exact tail_12 d _ hd0 hbig hy
  · exact tail_13 d _ hd0 hbig hy
  · exact tail_14 d _ hd0 hbig hy
  · exact tail_15 d _ hd0 hbig hy
  · exact tail_16 d _ hd0 hbig hy
  · exact tail_17 d _ hd0 hbig hy
  · exact tail_18 d _ hd0 hbig hy
  · exact tail_19 d _ hd0 hbig hy
  · exact tail_20 d _ hd0 hbig hy
  · exact tail_21 d _ hd0 hbig hy
  · exact tail_22 d _ hd0 hbig hy
  · exact tail_23 d _ hd0 hbig hy
  · exact tail_24 d _ hd0 hbig hy
  · exact tail_25 d _ hd0 hbig hy
  · exact tail_26 d _ hd0 hbig hy
  · exact tail_27 d _ hd0 hbig hy
  · exact tail_28 d _ hd0 hbig hy
  · exact tail_29 d _ hd0 hbig hy
  · exact tail_30 d _ hd0 hbig hy
  · exact tail_31 d _ hd0 hbig hy
  · exact tail_32 d _ hd0 hbig hy
  · exact tail_33 d _ hd0 hbig hy
  · exact tail_34 d _ hd0 hbig hy
  · exact tail_35 d _ hd0 hbig hy
  · exact tail_36 d _ hd0 hbig hy
  · exact tail_37 d _ hd0 hbig hy
  · exact tail_38 d _ hd0 hbig hy
  · exact tail_39 d _ hd0 hbig hy
  · exact tail_40 d _ hd0 hbig hy
  · exact tail_41 d _ hd0 hbig hy
  · exact tail_42 d _ hd0 hbig hy
  · exact tail_43 d _ hd0 hbig hy
  · exact tail_44 d _ hd0 hbig hy

/-- The narrow strip in the natural-number form used by `R3VHenselStrip`.
As in `narrow_hensel_strip_empty`, `hstrip` assumes `(r - p)^2 < 15 p`; the bound is not derived. -/
theorem narrow_hensel_strip_empty_nat {p r : ℕ} (hr : 10 ^ 6 < r) (hpr : p < r)
    (hstrip : (r - p) ^ 2 < 15 * p) : ¬ ((r : ℤ) ^ 2 ∣ Lpoly p) := by
  intro h
  refine narrow_hensel_strip_empty p r (by exact_mod_cast hr) (by exact_mod_cast hpr) ?_ h
  have : ((r - p : ℕ) : ℤ) = (r : ℤ) - p := by push_cast [hpr.le]; ring
  rw [← this]
  exact_mod_cast hstrip

end P2qJumps.HenselRunge
