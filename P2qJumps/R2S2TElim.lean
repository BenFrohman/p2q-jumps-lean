/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import P2qJumps.R2S2T

/-!
# P2qJumps.R2S2TElim

Necessary conditions for the open shape `N = r₁^2 r₂^2 t` (pairwise distinct primes).
None of these is an emptiness proof; `R2S2TEmpty` stays open.

* `r2s2t_det_vanishes`: eliminating `t` and `q` from `N = n + 12`, the φ-jump and the σ-jump gives one
  polynomial relation `C₃ S^3 + C₂ S^2 + C₁ S + C₀ = 0` in `S = r₁ + r₂`, `P = r₁ r₂` and `p`.
  It is cubic in `S` (leading coefficient `2 P p^2`), not quadratic. The proof is an explicit
  integer linear combination of the three equations.
* `r2s2t_cubic_lock`: `r₁ r₂ ∣ L(p)` (restates `r2s2t_rs_dvd_L`).
* `r2s2t_two_adic_lock`: `p ≡ 3 (mod 4)` and `q ≡ 3 (mod 4)`, from the φ-jump modulo `8`.
-/

namespace P2qJumps

open Nat ArithmeticFunction
open scoped ArithmeticFunction.sigma

/-- The eliminant of the shape `r^2 s^2 t` as a polynomial in `S`, `P` and `p`. -/
def r2s2tEliminant (p P S : ℤ) : ℤ :=
  2 * P * p ^ 2 * S ^ 3 + p * (P ^ 2 * p - P ^ 2 + p ^ 3 - p ^ 2 - 12) * S ^ 2 +
    (-2 * P ^ 3 * p - P ^ 3 - 5 * P ^ 2 * p ^ 2 - P ^ 2 * p - 2 * P * p ^ 3 - P * p ^ 2 +
      12 * P + p ^ 4 - p ^ 3 - 12 * p) * S +
    (P + p) * (P ^ 3 + P ^ 2 * p + P ^ 2 + P * p ^ 2 + p ^ 3 - p ^ 2 - 12)

/-- The integer equations `E₀ = E₁ = E₂ = 0` of the shape `r^2 s^2 t` under both jumps. -/
lemma r2s2t_equations {p q r s t : ℕ} (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (hs : s.Prime) (ht : t.Prime) (hpq : p ≠ q) (hrs : r ≠ s) (hrt : r ≠ t) (hst : s ≠ t)
    (hJ : Jumps (p ^ 2 * q)) (hN : p ^ 2 * q + 12 = r ^ 2 * s ^ 2 * t) :
    ((r : ℤ) * s) ^ 2 * t - (p : ℤ) ^ 2 * q - 12 = 0 ∧
      (r : ℤ) * (r - 1) * s * (s - 1) * (t - 1) - p * (p - 1) * (q - 1) - 12 = 0 ∧
      ((r : ℤ) ^ 2 + r + 1) * (s ^ 2 + s + 1) * (t + 1) - (p ^ 2 + p + 1) * (q + 1) - 12 = 0 := by
  obtain ⟨hφN, hσN⟩ := totient_sigma_r2s2t hr hs ht hrs hrt hst
  obtain ⟨hφJ, hσJ⟩ := jumps_p2q_int hp hq hpq hJ
  have h0 : ((r ^ 2 * s ^ 2 * t : ℕ) : ℤ) = (p ^ 2 * q + 12 : ℕ) := by exact_mod_cast hN.symm
  push_cast at h0
  have hφeq : (φ (r ^ 2 * s ^ 2 * t) : ℤ) = φ (p ^ 2 * q + 12) := by rw [hN]
  have hσeq : (σ 1 (r ^ 2 * s ^ 2 * t) : ℤ) = σ 1 (p ^ 2 * q + 12) := by rw [hN]
  refine ⟨by linear_combination h0, by linarith, by linarith⟩

/-- **Elimination for `r^2 s^2 t` (necessary condition, not emptiness).** Under both jumps,
`N = r^2 s^2 t` forces `r2s2tEliminant p (r s) (r + s) = 0`, a cubic equation in `S = r + s`. -/
theorem r2s2t_det_vanishes {p q r s t : ℕ} (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (hs : s.Prime) (ht : t.Prime) (hpq : p ≠ q) (hrs : r ≠ s) (hrt : r ≠ t) (hst : s ≠ t)
    (hJ : Jumps (p ^ 2 * q)) (hN : p ^ 2 * q + 12 = r ^ 2 * s ^ 2 * t) :
    r2s2tEliminant p ((r : ℤ) * s) ((r : ℤ) + s) = 0 := by
  obtain ⟨e0, e1, e2⟩ := r2s2t_equations hp hq hr hs ht hpq hrs hrt hst hJ hN
  set P : ℤ := (p : ℤ)
  set R : ℤ := (r : ℤ)
  set S' : ℤ := (s : ℤ)
  unfold r2s2tEliminant
  linear_combination
    (-2 * P ^ 2 * R ^ 2 * S' - P ^ 2 * R ^ 2 - 2 * P ^ 2 * R * S' ^ 2 - P ^ 2 * R
      - P ^ 2 * S' ^ 2 - P ^ 2 * S' - P ^ 2 + 2 * P * R ^ 2 * S' ^ 2 + P * R ^ 2
      + 2 * P * R * S' + P * R + P * S' ^ 2 + P * S' + P + R ^ 2 * S' ^ 2 - R ^ 2 * S'
      - R * S' ^ 2 + R * S') * e0 +
    (P ^ 2 * R ^ 2 * S' + P ^ 2 * R ^ 2 + P ^ 2 * R * S' ^ 2 + P ^ 2 * R * S' + P ^ 2 * R
      + P ^ 2 * S' ^ 2 + P ^ 2 * S' + P ^ 2 - P * R ^ 2 * S' ^ 2 - R ^ 2 * S' ^ 2) * e1 +
    (P * R * S' * (P * R + P * S' - P - R * S')) * e2

/-- **Cubic lock for `r^2 s^2 t`.** `r s ∣ L(p) = p^3 - p^2 - 12` (from `r2s2t_rs_dvd_L`). -/
theorem r2s2t_cubic_lock {p q r s t : ℕ} (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (hs : s.Prime) (ht : t.Prime) (hpq : p ≠ q) (hrs : r ≠ s) (hrt : r ≠ t) (hst : s ≠ t)
    (hJ : Jumps (p ^ 2 * q)) (hN : p ^ 2 * q + 12 = r ^ 2 * s ^ 2 * t) :
    ((r * s : ℕ) : ℤ) ∣ (p : ℤ) ^ 3 - p ^ 2 - 12 := by
  have h := (r2s2t_rs_dvd_L hp hq hr hs ht hpq hrs hrt hst hJ hN).1
  unfold Lpoly at h
  exact h

private lemma odd_of_dvd_odd {a N : ℕ} (hN : Odd N) (h : a ∣ N) : Odd a := by
  obtain ⟨k, rfl⟩ := h
  exact (Nat.odd_mul.1 hN).1

/-- **2-adic lock for `r^2 s^2 t`.** Under both jumps, `N = r^2 s^2 t` forces
`p ≡ 3 (mod 4)` and `q ≡ 3 (mod 4)`: `(r-1)(s-1)(t-1)` is divisible by `8`, so the φ-jump gives
`p(p-1)(q-1) ≡ 4 (mod 8)`. -/
theorem r2s2t_two_adic_lock {p q r s t : ℕ} (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (hs : s.Prime) (ht : t.Prime) (hpq : p ≠ q) (hrs : r ≠ s) (hrt : r ≠ t) (hst : s ≠ t)
    (hJ : Jumps (p ^ 2 * q)) (hN : p ^ 2 * q + 12 = r ^ 2 * s ^ 2 * t) :
    p % 4 = 3 ∧ q % 4 = 3 := by
  obtain ⟨hp5, hq5, -, -, -⟩ := preamble hp hq hpq hJ
  obtain ⟨-, e1, -⟩ := r2s2t_equations hp hq hr hs ht hpq hrs hrt hst hJ hN
  have hpo : Odd p := hp.odd_of_ne_two (by omega)
  have hqo : Odd q := hq.odd_of_ne_two (by omega)
  have hNo : Odd (r ^ 2 * s ^ 2 * t) := by
    rw [← hN]
    exact (Nat.odd_mul.2 ⟨hpo.pow, hqo⟩).add_even (by decide)
  have hro : Odd r := odd_of_dvd_odd hNo ⟨r * s ^ 2 * t, by ring⟩
  have hso : Odd s := odd_of_dvd_odd hNo ⟨r ^ 2 * s * t, by ring⟩
  have hto : Odd t := odd_of_dvd_odd hNo ⟨r ^ 2 * s ^ 2, by ring⟩
  obtain ⟨a, ha⟩ := hro
  obtain ⟨b, hb⟩ := hso
  obtain ⟨c, hc⟩ := hto
  obtain ⟨u, hu⟩ := hpo
  obtain ⟨v, hv⟩ := hqo
  have key : (8 : ℤ) * ((r : ℤ) * s * a * b * c) = 4 * ((p : ℤ) * u * v) + 12 := by
    have hr' : (r : ℤ) = 2 * a + 1 := by exact_mod_cast ha
    have hs' : (s : ℤ) = 2 * b + 1 := by exact_mod_cast hb
    have ht' : (t : ℤ) = 2 * c + 1 := by exact_mod_cast hc
    have hp' : (p : ℤ) = 2 * u + 1 := by exact_mod_cast hu
    have hq' : (q : ℤ) = 2 * v + 1 := by exact_mod_cast hv
    have : (r : ℤ) * (r - 1) * s * (s - 1) * (t - 1) = 8 * ((r : ℤ) * s * a * b * c) := by
      rw [hr', hs', ht']; ring
    have h2 : (p : ℤ) * (p - 1) * (q - 1) = 4 * ((p : ℤ) * u * v) := by
      rw [hp', hq']; ring
    linarith
  -- so `p u v` is odd, hence `u` and `v` are odd
  have hodd : Odd ((p : ℤ) * u * v) := by
    rcases Int.even_or_odd ((p : ℤ) * u * v) with ⟨k, hk⟩ | h
    · exfalso; rw [hk] at key; omega
    · exact h
  have huv := Int.odd_mul.1 hodd
  have hu1 : Odd (u : ℤ) := (Int.odd_mul.1 huv.1).2
  have hv1 : Odd (v : ℤ) := huv.2
  obtain ⟨u', hu'⟩ := hu1
  obtain ⟨v', hv'⟩ := hv1
  constructor <;> omega

/-! ## Reduction of the cubic by `R = r s` (v1.5)

`r2s2tEliminant p R S = R · r2s2tReduced p R S + p · L(p) · (S^2 + S + 1)` identically, so with
`R ∣ L(p)` (the cubic lock) the cubic divides by `R`. -/

/-- The cubic after removing the factor `R`. -/
def r2s2tReduced (p R S : ℤ) : ℤ :=
  R ^ 3 - 2 * R ^ 2 * S * p - R ^ 2 * S + 2 * R ^ 2 * p + R ^ 2 + R * S ^ 2 * p ^ 2 -
    R * S ^ 2 * p - 5 * R * S * p ^ 2 - R * S * p + 2 * R * p ^ 2 + R * p + 2 * S ^ 3 * p ^ 2 -
    2 * S * p ^ 3 - S * p ^ 2 + 12 * S + 2 * p ^ 3 - p ^ 2 - 12

lemma r2s2tEliminant_split (p R S : ℤ) :
    r2s2tEliminant p R S = R * r2s2tReduced p R S + p * (p ^ 3 - p ^ 2 - 12) * (S ^ 2 + S + 1) := by
  unfold r2s2tEliminant r2s2tReduced; ring

/-- **Reduced cubic for `N = r^2 s^2 t`.** With `R = r s`, `S = r + s` and `L(p) = R K`,
`r2s2tReduced p R S + p K (S^2 + S + 1) = 0`. -/
theorem r2s2t_reduced_cubic {p q r s t : ℕ} (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (hs : s.Prime) (ht : t.Prime) (hpq : p ≠ q) (hrs : r ≠ s) (hrt : r ≠ t) (hst : s ≠ t)
    (hJ : Jumps (p ^ 2 * q)) (hN : p ^ 2 * q + 12 = r ^ 2 * s ^ 2 * t) :
    ∃ K : ℤ, (p : ℤ) ^ 3 - p ^ 2 - 12 = (r : ℤ) * s * K ∧
      r2s2tReduced p ((r : ℤ) * s) ((r : ℤ) + s) + p * K * (((r : ℤ) + s) ^ 2 + (r + s) + 1) = 0 := by
  obtain ⟨K, hK⟩ := r2s2t_cubic_lock hp hq hr hs ht hpq hrs hrt hst hJ hN
  push_cast at hK
  refine ⟨K, hK, ?_⟩
  have h0 := r2s2t_det_vanishes hp hq hr hs ht hpq hrs hrt hst hJ hN
  rw [r2s2tEliminant_split, hK] at h0
  have hR : ((r : ℤ) * s) ≠ 0 := mul_ne_zero (by exact_mod_cast hr.ne_zero) (by exact_mod_cast hs.ne_zero)
  have : ((r : ℤ) * s) * (r2s2tReduced p ((r : ℤ) * s) ((r : ℤ) + s) +
      p * K * (((r : ℤ) + s) ^ 2 + (r + s) + 1)) = 0 := by linear_combination h0
  exact (mul_eq_zero.1 this).resolve_left hR

end P2qJumps
