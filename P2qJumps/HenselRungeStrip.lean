/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import P2qJumps.HenselStripRunge
import P2qJumps.Omega4Asymptotic

/-!
# A Runge strip of exponent \`3/5\` for \`L(p) = p^3 - p^2 - 12\`

\`no_sq_dvd_of_runge_strip_3_5\`: there are no natural numbers \`p, r\` with \`10^6 < r\`,
\`p < r\`, \`12 (r - p)^5 ≤ r^3\` and \`r^2 ∣ L(p)\`. No primality is needed.

Setup, as in \`P2qJumps/HenselStripRunge.lean\`. Put \`d = r - p ≥ 1\`. If \`r^2 ∣ L(p)\`, then
\`q r^2 = (3d^2 + 2d) r - (d^3 + d^2 + 12)\` for an integer \`q ≥ 1\`, and
\`y = 2 q r - (3d^2 + 2d)\` satisfies \`y^2 = Δ_q(d)\`. The identity
\`729 Δ_q(d) = A^2 - R\` holds with
\`A = 81d^2 + (54 - 18q) d - 2q(q+3)\` and
\`R = 4q (q^3 + 6q^2 + 9q + 8748 + 18d(q^2 - 9))\`, so \`(27y)^2 = A^2 - R\`.
For \`q ≥ 4\`, \`0 < R ≤ 2A - 2\` puts \`(27y)^2\` strictly between \`(A - 1)^2\` and \`A^2\`.
The hypothesis \`12 d^5 ≤ r^3\` gives that bound, because \`q r ≤ 3d^2 + 2d\`.
The cases \`q = 1, 2, 3\` are the existing \`tail_1\`, \`tail_2\`, \`tail_3\`.

The constant \`12\` is the one this argument gives; the constant \`4987\` does not arise.
Near \`r = 10^6\` the condition \`12 (r - p)^5 ≤ r^3\` covers a smaller range of \`d\` than the
narrow strip \`(r - p)^2 < 15 p\`; for large \`r\` it covers a larger range, since \`r^{3/5}\`
grows faster than \`r^{1/2}\`. Both proved strips are kept. \`R3VHenselStripWide\` is unchanged.
\`R3VRungeStripRemainder\` is the part of the wide strip not covered by the new condition,
and it implies \`R3VHenselStripWide\`.
-/

set_option maxHeartbeats 4000000

namespace P2qJumps

/-- The Runge identity \`729 Δ_q(d) = A^2 - R\`. -/
theorem runge_identity (d q : ℤ) :
    729 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * q * (d ^ 3 + d ^ 2 + 12)) =
      (81 * d ^ 2 + (54 - 18 * q) * d - 2 * q * (q + 3)) ^ 2 -
        4 * q * (q ^ 3 + 6 * q ^ 2 + 9 * q + 8748 + 18 * d * (q ^ 2 - 9)) := by
  ring

/-- Under \`q ≥ 4\`, \`d ≥ 1\`, \`r > 10^6\`, \`q r ≤ 3d^2 + 2d\` and \`12 d^5 ≤ r^3\`,
the correction \`R\` satisfies \`R ≤ 2A - 2\`, and \`A ≥ 1\`. -/
theorem runge_gap {d q r : ℤ} (hd : 1 ≤ d) (hq : 4 ≤ q) (hr : 10 ^ 6 < r)
    (hqr : q * r ≤ 3 * d ^ 2 + 2 * d) (hstrip : 12 * d ^ 5 ≤ r ^ 3) :
    4 * q * (q ^ 3 + 6 * q ^ 2 + 9 * q + 8748 + 18 * d * (q ^ 2 - 9)) ≤
        2 * (81 * d ^ 2 + (54 - 18 * q) * d - 2 * q * (q + 3)) - 2 ∧
      1 ≤ 81 * d ^ 2 + (54 - 18 * q) * d - 2 * q * (q + 3) := by
  have hr0 : 0 < r := by linarith
  have hq0 : 0 < q := by linarith
  have hd0 : 0 < d := by linarith
  have hdbig : 1000 ≤ d := by
    by_contra h
    push_neg at h
    have hdle : d ≤ 999 := by linarith
    have hsq : d ^ 2 ≤ 999 * d := by nlinarith
    nlinarith
  have hS : 3 * d + 2 ≤ 4 * d := by linarith
  have hcube : 12 * d ^ 2 * q ^ 3 ≤ (3 * d + 2) ^ 3 := by
    have h1 : (q * r) ^ 3 ≤ (3 * d ^ 2 + 2 * d) ^ 3 :=
      pow_le_pow_left₀ (by positivity) hqr 3
    have h3 : q ^ 3 * (12 * d ^ 5) ≤ q ^ 3 * r ^ 3 :=
      mul_le_mul_of_nonneg_left hstrip (by positivity)
    have h5 : d ^ 3 * (12 * d ^ 2 * q ^ 3) ≤ d ^ 3 * (3 * d + 2) ^ 3 := by
      calc d ^ 3 * (12 * d ^ 2 * q ^ 3) = q ^ 3 * (12 * d ^ 5) := by ring
        _ ≤ q ^ 3 * r ^ 3 := h3
        _ = (q * r) ^ 3 := by ring
        _ ≤ (3 * d ^ 2 + 2 * d) ^ 3 := h1
        _ = d ^ 3 * (3 * d + 2) ^ 3 := by ring
    exact le_of_mul_le_mul_left h5 (by positivity)
  have hS3 : (3 * d + 2) ^ 3 ≤ 64 * d ^ 3 := by
    have := pow_le_pow_left₀ (by linarith : (0 : ℤ) ≤ 3 * d + 2) hS 3
    calc (3 * d + 2) ^ 3 ≤ (4 * d) ^ 3 := this
      _ = 64 * d ^ 3 := by ring
  have h72 : 72 * d * q ^ 3 ≤ 162 * d ^ 2 + 324 * d + 264 := by
    have h6 : 72 * d ^ 2 * q ^ 3 ≤ 6 * (3 * d + 2) ^ 3 := by nlinarith [hcube]
    have hexp : 6 * (3 * d + 2) ^ 3 = 162 * d ^ 3 + 324 * d ^ 2 + 216 * d + 48 := by ring
    have h7 : d * (72 * d * q ^ 3) ≤ d * (162 * d ^ 2 + 324 * d + 264) := by
      have : 72 * d ^ 2 * q ^ 3 ≤ 162 * d ^ 3 + 324 * d ^ 2 + 216 * d + 48 := by
        linarith [h6, hexp]
      nlinarith [this, hd]
    exact le_of_mul_le_mul_left h7 hd0
  have hq3 : 3 * q ^ 3 ≤ 16 * d := by
    have h : 12 * d ^ 2 * q ^ 3 ≤ 64 * d ^ 3 := le_trans hcube hS3
    have h' : d ^ 2 * (12 * q ^ 3) ≤ d ^ 2 * (64 * d) := by nlinarith [h]
    have := le_of_mul_le_mul_left h' (by positivity : (0 : ℤ) < d ^ 2)
    linarith
  have hq4 : 4 * q ^ 4 ≤ 22 * d * q := by nlinarith [hq3, hq0]
  have hq3b : 24 * q ^ 3 ≤ 128 * d := by nlinarith [hq3]
  have hq2 : 40 * q ^ 2 ≤ 40 * q ^ 3 := by
    have : q ^ 2 ≤ q ^ 3 := by nlinarith [hq0, sq_nonneg q]
    nlinarith
  have hlin : 35004 * q ≤ 36 * d * q := by nlinarith [hdbig, hq0]
  have hpos : 2448 * d ≤ 612 * d * q := by nlinarith [hd0, hq]
  have hdltr : d ≤ r := by
    by_contra h
    push_neg at h
    have hlt : r ^ 3 < d ^ 3 := pow_lt_pow_left₀ h (by linarith) (by norm_num)
    have : 12 * d ^ 5 ≤ d ^ 3 := le_trans hstrip (le_of_lt hlt)
    nlinarith [hd, sq_nonneg d]
  constructor
  · nlinarith [h72, hq4, hq3b, hq2, hlin, hpos, hdbig, hq, hd]
  · have htight2 : 2 * (q * r) ≤ 7 * d ^ 2 := by nlinarith [hqr, hdbig]
    have hqd3 : 2 * (q * d) ≤ 7 * d ^ 2 := by
      have : 2 * (q * d) * r ≤ 7 * d ^ 2 * r := by nlinarith [htight2, hdltr, hd0]
      exact le_of_mul_le_mul_right this hr0
    nlinarith [hqd3, hd, hq, sq_nonneg d, sq_nonneg q]

/-- **Runge strip of exponent \`3/5\`.** If \`p < r\`, \`10^6 < r\` and
\`12 (r - p)^5 ≤ r^3\`, then \`r^2 ∤ L(p)\`.
The constant \`12\` is the one this argument gives. Near \`r = 10^6\` this covers a smaller
range of \`r - p\` than \`narrow_hensel_strip_empty_nat\`; for large \`r\` it covers a larger
range. It does not replace the narrow strip. -/
theorem no_sq_dvd_of_runge_strip_3_5 (p r : ℕ) (hpr : p < r) (hr : 10 ^ 6 < r)
    (hstrip : 12 * (r - p) ^ 5 ≤ r ^ 3) : ¬ ((r : ℤ) ^ 2 ∣ Lpoly p) := by
  intro hdiv
  set d : ℕ := r - p with hddef
  have hd1 : 1 ≤ d := by omega
  have hpd : p + d = r := by omega
  have hD1 : (1 : ℤ) ≤ (d : ℤ) := by exact_mod_cast hd1
  have hR6 : (10 : ℤ) ^ 6 < (r : ℤ) := by exact_mod_cast hr
  have hpD : (p : ℤ) = (r : ℤ) - d := by
    have : (p : ℤ) + d = r := by exact_mod_cast hpd
    linarith
  have hstripZ : 12 * (d : ℤ) ^ 5 ≤ (r : ℤ) ^ 3 := by exact_mod_cast hstrip
  have hdiv' : (r : ℤ) ^ 2 ∣ Lpoly ((r : ℤ) - d) := by rw [← hpD]; exact hdiv
  have hL : Lpoly ((r : ℤ) - d) = (r : ℤ) ^ 2 * ((r : ℤ) - 3 * d - 1) +
      ((3 * (d : ℤ) ^ 2 + 2 * d) * r - ((d : ℤ) ^ 3 + d ^ 2 + 12)) := by
    unfold Lpoly; ring
  obtain ⟨q, hq⟩ : (r : ℤ) ^ 2 ∣ (3 * (d : ℤ) ^ 2 + 2 * d) * r - ((d : ℤ) ^ 3 + d ^ 2 + 12) := by
    have := dvd_sub hdiv' (dvd_mul_right ((r : ℤ) ^ 2) ((r : ℤ) - 3 * d - 1))
    rw [hL] at this
    simpa using this
  have hrem_pos : 0 < (3 * (d : ℤ) ^ 2 + 2 * d) * r - ((d : ℤ) ^ 3 + d ^ 2 + 12) := by
    have hRbig : (d : ℤ) ≤ (r : ℤ) := by
      have : d ≤ r := Nat.sub_le r p
      exact_mod_cast this
    have hlow : (3 * (d : ℤ) ^ 2 + 2 * d) * (d : ℤ) ≤ (3 * (d : ℤ) ^ 2 + 2 * d) * r :=
      mul_le_mul_of_nonneg_left hRbig (by positivity)
    rcases Nat.eq_or_lt_of_le hd1 with h1 | h2
    · have hd' : (d : ℤ) = 1 := by exact_mod_cast h1.symm
      rw [hd']
      nlinarith
    · have hd2 : (2 : ℤ) ≤ (d : ℤ) := by exact_mod_cast h2
      nlinarith [hlow, hd2, mul_nonneg (show (0 : ℤ) ≤ (d : ℤ) by linarith)
        (show (0 : ℤ) ≤ (d : ℤ) * d by positivity)]
  have hq' : (3 * (d : ℤ) ^ 2 + 2 * d) * r - ((d : ℤ) ^ 3 + d ^ 2 + 12) = q * (r : ℤ) ^ 2 := by
    rw [hq, mul_comm]
  have hq1 : 1 ≤ q := by
    by_contra h
    push_neg at h
    have hq0 : q ≤ 0 := by linarith
    have : q * (r : ℤ) ^ 2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hq0 (sq_nonneg _)
    rw [← hq'] at this
    linarith
  have hrpos : (0 : ℤ) < r := by linarith
  have hstrict : q * (r : ℤ) < 3 * (d : ℤ) ^ 2 + 2 * d := by
    have h1 : q * (r : ℤ) ^ 2 < (3 * (d : ℤ) ^ 2 + 2 * d) * r := by
      rw [← hq']
      have : (0 : ℤ) < (d : ℤ) ^ 3 + d ^ 2 + 12 := by positivity
      linarith
    have h2 : (q * (r : ℤ)) * r < (3 * (d : ℤ) ^ 2 + 2 * d) * r := by nlinarith [h1]
    exact lt_of_mul_lt_mul_right h2 (le_of_lt hrpos)
  have hqr : q * (r : ℤ) ≤ 3 * (d : ℤ) ^ 2 + 2 * d := le_of_lt hstrict
  have hy : (2 * q * (r : ℤ) - (3 * (d : ℤ) ^ 2 + 2 * d)) ^ 2 =
      (3 * (d : ℤ) ^ 2 + 2 * d) ^ 2 - 4 * q * ((d : ℤ) ^ 3 + d ^ 2 + 12) := by
    linear_combination (-4 * q) * hq'
  have hbig : q * 10 ^ 6 < 3 * (d : ℤ) ^ 2 + 2 * d := by
    have : q * 10 ^ 6 < q * (r : ℤ) := mul_lt_mul_of_pos_left hR6 (by linarith)
    linarith
  by_cases hq3 : q ≤ 3
  · have hqcases : q = 1 ∨ q = 2 ∨ q = 3 := by omega
    rcases hqcases with rfl | rfl | rfl
    · exact HenselRunge.tail_1 d _ (by linarith) (by simpa using hbig) hy
    · exact HenselRunge.tail_2 d _ (by linarith) (by simpa using hbig) hy
    · exact HenselRunge.tail_3 d _ (by linarith) (by simpa using hbig) hy
  · have hq4 : 4 ≤ q := by omega
    obtain ⟨hgap, hA1⟩ := runge_gap hD1 hq4 hR6 hqr hstripZ
    have h27 : (27 * (2 * q * (r : ℤ) - (3 * (d : ℤ) ^ 2 + 2 * d))) ^ 2 =
        (81 * (d : ℤ) ^ 2 + (54 - 18 * q) * d - 2 * q * (q + 3)) ^ 2 -
          4 * q * (q ^ 3 + 6 * q ^ 2 + 9 * q + 8748 + 18 * (d : ℤ) * (q ^ 2 - 9)) := by
      rw [show (27 * (2 * q * (r : ℤ) - (3 * (d : ℤ) ^ 2 + 2 * d))) ^ 2 =
          729 * (2 * q * (r : ℤ) - (3 * (d : ℤ) ^ 2 + 2 * d)) ^ 2 by ring, hy]
      linear_combination runge_identity (d : ℤ) q
    have hRpos : 0 < 4 * q * (q ^ 3 + 6 * q ^ 2 + 9 * q + 8748 + 18 * (d : ℤ) * (q ^ 2 - 9)) := by
      have hinner : 0 < q ^ 3 + 6 * q ^ 2 + 9 * q + 8748 + 18 * (d : ℤ) * (q ^ 2 - 9) := by
        have hqd : 0 ≤ 18 * (d : ℤ) * (q ^ 2 - 9) :=
          mul_nonneg (by positivity) (by nlinarith)
        nlinarith [hq4, hqd, sq_nonneg q]
      exact mul_pos (by linarith) hinner
    refine HenselRunge.no_sq_between
      (a := 81 * (d : ℤ) ^ 2 + (54 - 18 * q) * d - 2 * q * (q + 3) - 1)
      (z := 27 * (2 * q * (r : ℤ) - (3 * (d : ℤ) ^ 2 + 2 * d))) (by linarith [hA1]) ?_ ?_
    · rw [h27]; nlinarith [hgap]
    · rw [h27]
      have hsq : (81 * (d : ℤ) ^ 2 + (54 - 18 * q) * d - 2 * q * (q + 3) - 1 + 1) ^ 2 =
          (81 * (d : ℤ) ^ 2 + (54 - 18 * q) * d - 2 * q * (q + 3)) ^ 2 := by ring
      rw [hsq]
      linarith [hRpos]

/-- **Remaining gap after the \`3/5\` Runge strip.** The part of the wide strip
\`15 p ≤ (r - p)^2\` on which \`r^3 < 12 (r - p)^5\`. This is a smaller region than
\`R3VHenselStripWide\`. It is an open hypothesis. -/
def R3VRungeStripRemainder : Prop :=
  ∀ p r : ℕ, p.Prime → r.Prime → 10000 < p → p < r → 10 ^ 6 < r →
    15 * p ≤ (r - p) ^ 2 → r ^ 3 < 12 * (r - p) ^ 5 → ¬ ((r : ℤ) ^ 2 ∣ Lpoly p)

/-- The remaining gap implies the wide strip: on the wide strip, either the \`3/5\`
condition holds, and \`no_sq_dvd_of_runge_strip_3_5\` applies, or the remainder applies. -/
theorem r3VHenselStripWide_of_runge_remainder (h : R3VRungeStripRemainder) :
    R3VHenselStripWide := by
  intro p r hp hr hp4 hpr hr6 hwide
  by_cases hs : 12 * (r - p) ^ 5 ≤ r ^ 3
  · exact no_sq_dvd_of_runge_strip_3_5 p r hpr hr6 hs
  · exact h p r hp hr hp4 hpr hr6 hwide (lt_of_not_ge hs)

end P2qJumps
