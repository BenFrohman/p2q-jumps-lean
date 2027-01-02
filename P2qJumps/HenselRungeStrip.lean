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
  set D : ℤ := (d : ℤ) with hD
  set R : ℤ := (r : ℤ) with hR
  have hD1 : 1 ≤ D := by exact_mod_cast hd1
  have hR : (10 : ℤ) ^ 6 < R := by exact_mod_cast hr
  have hpD : (p : ℤ) = R - D := by
    have : (p : ℤ) + D = R := by exact_mod_cast hpd
    linarith
  have hstripZ : 12 * D ^ 5 ≤ R ^ 3 := by exact_mod_cast hstrip
  have hdiv' : R ^ 2 ∣ Lpoly (R - D) := by rw [← hpD]; exact hdiv
  have hL : Lpoly (R - D) = R ^ 2 * (R - 3 * D - 1) +
      ((3 * D ^ 2 + 2 * D) * R - (D ^ 3 + D ^ 2 + 12)) := by
    unfold Lpoly; ring
  obtain ⟨q, hq⟩ : R ^ 2 ∣ (3 * D ^ 2 + 2 * D) * R - (D ^ 3 + D ^ 2 + 12) := by
    have := dvd_sub hdiv' (dvd_mul_right (R ^ 2) (R - 3 * D - 1))
    rw [hL] at this
    simpa using this
  -- remainder positive, so \`q ≥ 1\`
  have hrem_pos : 0 < (3 * D ^ 2 + 2 * D) * R - (D ^ 3 + D ^ 2 + 12) := by
    have hRbig : D + 1 ≤ R := by
      have : d + 1 ≤ r := by omega
      exact_mod_cast this
    have hlow : (3 * D ^ 2 + 2 * D) * (D + 1) ≤ (3 * D ^ 2 + 2 * D) * R :=
      mul_le_mul_of_nonneg_left hRbig (by positivity)
    have hpoly : (3 * D ^ 2 + 2 * D) * (D + 1) - (D ^ 3 + D ^ 2 + 12) =
        2 * D ^ 3 + 4 * D ^ 2 + 2 * D - 12 := by ring
    have hDbig : 2 ≤ D ∨ D = 1 := by omega
    rcases hDbig with h2 | h1
    · nlinarith [hlow, hpoly, h2]
    · -- D = 1, remainder = 5 R - 14 > 0
      rw [h1] at hR ⊢
      nlinarith
  have hq1 : 1 ≤ q := by
    by_contra h
    push_neg at h
    have : q * R ^ 2 ≤ 0 := by
      have : q ≤ 0 := by linarith
      nlinarith [sq_nonneg R]
    nlinarith [hq, hrem_pos]
  have hqr : q * R ≤ 3 * D ^ 2 + 2 * D := by
    have hRpos : 0 < R := by linarith
    have : q * R * R ≤ (3 * D ^ 2 + 2 * D) * R := by
      have : q * R ^ 2 ≤ (3 * D ^ 2 + 2 * D) * R := by
        rw [hq]; nlinarith [show (0 : ℤ) ≤ D ^ 3 + D ^ 2 + 12 by positivity]
      nlinarith [this]
    exact le_of_mul_le_mul_right this hRpos
  have hy : (2 * q * R - (3 * D ^ 2 + 2 * D)) ^ 2 =
      (3 * D ^ 2 + 2 * D) ^ 2 - 4 * q * (D ^ 3 + D ^ 2 + 12) := by
    linear_combination (-4 * q) * hq
  have hbig : q * 10 ^ 6 < 3 * D ^ 2 + 2 * D := by
    have hlt : q * 10 ^ 6 < q * R := by nlinarith [hq1, hR]
    have hle : q * R ≤ 3 * D ^ 2 + 2 * D := hqr
    -- q R ≤ 3d^2+2d, but equality possible? remainder = q R^2 = (3d^2+2d) R - positive < (3d^2+2d) R
    have hstrict : q * R ^ 2 < (3 * D ^ 2 + 2 * D) * R := by
      rw [hq]
      nlinarith [show (0 : ℤ) < D ^ 3 + D ^ 2 + 12 by positivity]
    have hRpos : 0 < R := by linarith
    have : q * R < 3 * D ^ 2 + 2 * D := by
      have : (q * R) * R < (3 * D ^ 2 + 2 * D) * R := by nlinarith [hstrict]
      exact lt_of_mul_lt_mul_right this (le_of_lt hRpos)
    linarith
  by_cases hq3 : q ≤ 3
  · have hqcases : q = 1 ∨ q = 2 ∨ q = 3 := by omega
    rcases hqcases with rfl | rfl | rfl
    · exact HenselRunge.tail_1 D _ (by linarith) (by simpa using hbig) hy
    · exact HenselRunge.tail_2 D _ (by linarith) (by simpa using hbig) hy
    · exact HenselRunge.tail_3 D _ (by linarith) (by simpa using hbig) hy
  · have hq4 : 4 ≤ q := by omega
    obtain ⟨hgap, hA1⟩ := runge_gap hD1 hq4 hR hqr hstripZ
    set y : ℤ := 2 * q * R - (3 * D ^ 2 + 2 * D) with hydef
    set A : ℤ := 81 * D ^ 2 + (54 - 18 * q) * D - 2 * q * (q + 3) with hA
    set Rc : ℤ := 4 * q * (q ^ 3 + 6 * q ^ 2 + 9 * q + 8748 + 18 * D * (q ^ 2 - 9)) with hRc
    have hid := runge_identity D q
    have h27 : (27 * y) ^ 2 = A ^ 2 - Rc := by
      rw [hA, hRc, ← hid, hydef, hy]
      ring
    have hRpos : 0 < Rc := by
      rw [hRc]
      have hq0 : 0 < q := by linarith
      have hinner : 0 < q ^ 3 + 6 * q ^ 2 + 9 * q + 8748 + 18 * D * (q ^ 2 - 9) := by
        have : 0 ≤ 18 * D * (q ^ 2 - 9) := mul_nonneg (by nlinarith) (by nlinarith)
        nlinarith [hq4, this]
      positivity
    have hA0 : 0 ≤ A - 1 := by linarith [hA1]
    refine HenselRunge.no_sq_between (a := A - 1) (z := 27 * y) hA0 ?_ ?_
    · rw [h27]
      nlinarith [hgap, hA]
    · rw [h27]
      have : (A - 1 + 1) ^ 2 = A ^ 2 := by ring
      rw [this]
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
  · exact no_sq_dvd_of_runge_strip_3_5 hpr hr6 hs
  · exact h p r hp hr hp4 hpr hr6 hwide (lt_of_not_ge hs)

end P2qJumps
