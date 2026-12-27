/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import P2qJumps.H3TwoAdic
import P2qJumps.Omega4
import P2qJumps.ThmEShapes
import P2qJumps.HenselStripRunge

/-!
# P2qJumps.H3TwoAdicSharp

Sharp 2-adic, mod-4, and mass-budget reductions for hypothesis H3 (`R(N) ≠ ∅` and `j(N) ≥ 3`)
at `n = p^2 q`, `N = p^2 q + 12`:

* **Sharp 2-adic divisibility (Theorem A):** `2^{j(N)} ∣ T(p)`, improving `2^{j(N) - 1} ∣ T(p)`
  in `P2qJumps.H3TwoAdic`. This closes H3 for all `p ≡ 3 (mod 8)`, hence for all
  `p ≢ 7 (mod 8)` (`H3_of_mod8_ne7`, `conjecture3_iff_tail8`).
* **Mod-4 congruences (Lemma C):** for `p ≡ 3 (mod 4)` under H3, `q ≡ 3 (mod 4)`,
  `N ≡ 3 (mod 4)`, and `16 ∣ σ₁(N)`.
* **Shape forcing for `p ≡ 15 (mod 16)` (Theorem D):** every counterexample to H3 with
  `p ≡ 15 (mod 16)` has `N = r^2 s t u` with `r, s, t, u` pairwise distinct primes all
  `≡ 3 (mod 4)`.
* **Mass-budget-Cauchy-Schwarz inequality and `p ≡ 15 (mod 16)` closure:** combining
  Theorem D (`j = 3`) with the exact rational inequality `NC(p, r, j)` forces `h = r - p ≤ 18`
  even with `r ∣ h^3 + h^2 + 12` and `r ≡ 3 (mod 4)`, which has no prime solution with
  `p ≡ 15 (mod 16)`. This proves H3 for all `p ≡ 15 (mod 16)` (`H3_of_mod16_eq15`), hence for
  all `p ≢ 7 (mod 16)` (`H3_of_mod16_ne7`, `conjecture3_iff_tail16`).
* **Cubic repeated-prime obstruction (Theorem F):** under H3, `N = r^3 V` (`V` squarefree,
  `gcd(r, V) = 1`) forces `15 ≤ ω(V)` and `2^{15} ∣ T(p)`, using `hensel_r_le_1e6` and
  `HenselRunge.narrow_hensel_strip_empty_nat`.

H3 for `p ≡ 7 (mod 16)` remains open in general (the remaining shapes are `p = 7, N = 47^2 V`,
`N = r^2 s^2 V`, and `N = r^3 V` with `j ≥ 15`).
-/

namespace P2qJumps

open Nat P2qStructural ArithmeticFunction Finset
open scoped ArithmeticFunction.sigma

/-! ## Section 1: Sharp 2-adic divisibility (Theorem A) and `p ≢ 7 (mod 8)` -/

/-- In an H3 configuration, `ω_odd(N) ≥ j(N) + 1` (`N` is odd and `R(N)` is disjoint from the
primes of exponent `1`). -/
theorem simpleCount_succ_le_omegaOdd {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hR : (repPrimes (p ^ 2 * q + 12)).Nonempty) :
    simpleCount (p ^ 2 * q + 12) + 1 ≤ omegaOdd (p ^ 2 * q + 12) := by
  obtain ⟨-, -, hodd, -, -⟩ := preamble hp hq hpq hJ
  set N := p ^ 2 * q + 12 with hNdef
  have h2 : ∀ ℓ ∈ N.primeFactors, ℓ ≠ 2 := fun ℓ hℓ h => by
    subst h
    exact (Nat.not_even_iff_odd.2 hodd) (even_iff_two_dvd.2 (Nat.dvd_of_mem_primeFactors hℓ))
  have hdisj : Disjoint (repPrimes N) (N.primeFactors.filter (fun r => N.factorization r = 1)) := by
    rw [Finset.disjoint_left]
    intro a ha hb
    have k1 := (Finset.mem_filter.1 ha).2
    have k2 := (Finset.mem_filter.1 hb).2
    omega
  have hsub : repPrimes N ∪ N.primeFactors.filter (fun r => N.factorization r = 1) ⊆
      N.primeFactors.filter (fun ℓ => ℓ ≠ 2) := by
    intro a ha
    rcases Finset.mem_union.1 ha with h | h
    · have hm := (Finset.mem_filter.1 h).1
      exact Finset.mem_filter.2 ⟨hm, h2 a hm⟩
    · have hm := (Finset.mem_filter.1 h).1
      exact Finset.mem_filter.2 ⟨hm, h2 a hm⟩
  have hcard : (repPrimes N).card + simpleCount N ≤ omegaOdd N := by
    unfold simpleCount omegaOdd
    rw [← Finset.card_union_of_disjoint hdisj]
    exact Finset.card_le_card hsub
  have hR1 : 0 < (repPrimes N).card := Finset.card_pos.2 hR
  omega

/-- **Sharp two-adic condition for H3 (Theorem A).** If `R(N) ≠ ∅` then `2^{j(N)} ∣ T(p)`. -/
theorem H3_twoAdic_sharp {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hR : (repPrimes (p ^ 2 * q + 12)).Nonempty) :
    (2 : ℤ) ^ simpleCount (p ^ 2 * q + 12) ∣ T p := by
  obtain ⟨hp5, -, hodd, -, -⟩ := preamble hp hq hpq hJ
  have hω := simpleCount_succ_le_omegaOdd hp hq hpq hJ hR
  have hG := P2qStructural.lemmaG (⟨hp, hq, hpq, hJ.1, hJ.2⟩ : Jump p q)
  set N := p ^ 2 * q + 12 with hNdef
  set j := simpleCount N with hjdef
  have hN : N ≠ 0 := by omega
  have h2 : ∀ ℓ ∈ N.primeFactors, ℓ ≠ 2 := fun ℓ hℓ h => by
    subst h
    exact (Nat.not_even_iff_odd.2 hodd) (even_iff_two_dvd.2 (Nat.dvd_of_mem_primeFactors hℓ))
  have hφ : (2 : ℤ) ^ (j + 1) ∣ (Nat.totient N : ℤ) := by
    have := (pow_dvd_pow 2 hω).trans (two_pow_dvd_totient N hN)
    exact_mod_cast Int.natCast_dvd_natCast.2 this
  have hle2 : j ≤ oddExpCount N := by
    rw [hjdef]
    unfold simpleCount oddExpCount
    apply Finset.card_le_card
    intro ℓ hℓ
    have := Finset.mem_filter.1 hℓ
    exact Finset.mem_filter.2 ⟨this.1, h2 ℓ this.1, by rw [this.2]; decide⟩
  have hσ : (2 : ℤ) ^ j ∣ (σ 1 N : ℤ) := by
    have := (pow_dvd_pow 2 hle2).trans (two_pow_dvd_sigma N hN)
    exact_mod_cast Int.natCast_dvd_natCast.2 this
  obtain ⟨k, hk⟩ := hp.odd_of_ne_two (by omega)
  have hkZ : (p : ℤ) = 2 * k + 1 := by exact_mod_cast hk
  have h2a : (2 : ℤ) ∣ (p : ℤ) * ((p : ℤ) - 1) := by
    rw [hkZ]; exact ⟨(2 * (k : ℤ) + 1) * k, by ring⟩
  have h1 : (2 : ℤ) ^ (j + 1) ∣ (p : ℤ) * ((p : ℤ) - 1) * (σ 1 N : ℤ) := by
    rw [pow_succ, mul_comm ((2 : ℤ) ^ j) 2]
    exact mul_dvd_mul h2a hσ
  have h1' : (2 : ℤ) ^ (j + 1) ∣ ((p : ℤ) ^ 2 + p + 1) * (Nat.totient N : ℤ) :=
    dvd_mul_of_dvd_right hφ _
  have h3 : (2 : ℤ) ^ (j + 1) ∣ 2 * T p := by
    rw [← hG]; exact dvd_sub h1 h1'
  rw [pow_succ, mul_comm] at h3
  exact (mul_dvd_mul_iff_left (by norm_num : (2 : ℤ) ≠ 0)).1 h3

/-- **H3 for `p ≡ 3 (mod 8)`.** -/
theorem H3_of_mod8_eq3 {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (h8 : p % 8 = 3) :
    ¬ ((repPrimes (p ^ 2 * q + 12)).Nonempty ∧ 3 ≤ simpleCount (p ^ 2 * q + 12)) := by
  rintro ⟨hR, hj⟩
  have hdvd := H3_twoAdic_sharp hp hq hpq hJ hR
  have h8T : (8 : ℤ) ∣ T p := by
    have : (2 : ℤ) ^ 3 ∣ T p := (pow_dvd_pow 2 hj).trans hdvd
    simpa using this
  have h3 : (p : ℤ) ≡ 3 [ZMOD 8] := by
    rw [Int.ModEq]; omega
  have hT : T p ≡ 3 ^ 4 - 13 * 3 - 6 [ZMOD 8] := by
    unfold T
    exact ((h3.pow 4).sub (h3.mul_left 13)).sub (Int.ModEq.refl 6)
  rw [Int.ModEq] at hT
  have h0 : T p % 8 = 0 := Int.emod_eq_zero_of_dvd h8T
  rw [h0] at hT
  norm_num at hT

/-- **H3 for every `p ≢ 7 (mod 8)`** (combines `H3_of_mod4` and `H3_of_mod8_eq3`). -/
theorem H3_of_mod8_ne7 {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (h8 : p % 8 ≠ 7) :
    ¬ ((repPrimes (p ^ 2 * q + 12)).Nonempty ∧ 3 ≤ simpleCount (p ^ 2 * q + 12)) := by
  obtain ⟨hp5, -, -, -, -⟩ := preamble hp hq hpq hJ
  have hpodd : p % 2 = 1 := Nat.odd_iff.1 (hp.odd_of_ne_two (by omega))
  rcases (show p % 4 = 1 ∨ p % 8 = 3 by omega) with h | h
  · exact H3_of_mod4 hp hq hpq hJ h
  · exact H3_of_mod8_eq3 hp hq hpq hJ h


/-! ## Section 2: Extra 2-adic factors, Lemma C (mod 4), and Theorem D (`p ≡ 15 (mod 16)`) -/

/-- If a product over `S` has `2 ∣ f ℓ` for all `ℓ ∈ P ⊆ S` and `4 ∣ f ℓ₀` for some `ℓ₀ ∈ P`,
then `2^{|P| + 1} ∣ ∏_{ℓ ∈ S} f ℓ`. -/
private lemma two_pow_succ_dvd_prod {S : Finset ℕ} (P : Finset ℕ) (hPS : P ⊆ S) (f : ℕ → ℕ)
    (h2 : ∀ ℓ ∈ P, 2 ∣ f ℓ) {ℓ₀ : ℕ} (hℓ₀ : ℓ₀ ∈ P) (h4 : 4 ∣ f ℓ₀) :
    2 ^ (P.card + 1) ∣ ∏ ℓ ∈ S, f ℓ := by
  have h1 : ∏ ℓ ∈ P, f ℓ ∣ ∏ ℓ ∈ S, f ℓ := Finset.prod_dvd_prod_of_subset P S f hPS
  refine dvd_trans ?_ h1
  rw [← Finset.mul_prod_erase P f hℓ₀]
  have hcard : P.card = (P.erase ℓ₀).card + 1 := (Finset.card_erase_add_one hℓ₀).symm
  rw [hcard, pow_succ, pow_succ]
  have hrest : 2 ^ (P.erase ℓ₀).card ∣ ∏ ℓ ∈ P.erase ℓ₀, f ℓ := by
    calc 2 ^ (P.erase ℓ₀).card
        = ∏ _ℓ ∈ P.erase ℓ₀, 2 := by rw [Finset.prod_const]
      _ ∣ ∏ ℓ ∈ P.erase ℓ₀, f ℓ :=
          Finset.prod_dvd_prod_of_dvd _ _ (fun ℓ hℓ => h2 ℓ (Finset.mem_of_mem_erase hℓ))
  have h4' : 2 * 2 ∣ f ℓ₀ := by simpa using h4
  calc 2 ^ (P.erase ℓ₀).card * 2 * 2
      = (2 * 2) * 2 ^ (P.erase ℓ₀).card := by ring
    _ ∣ f ℓ₀ * ∏ ℓ ∈ P.erase ℓ₀, f ℓ := mul_dvd_mul h4' hrest

/-- If `N ≠ 0` has an odd prime factor `ℓ₀ ≡ 1 (mod 4)`, then `2^{ω_odd(N) + 1} ∣ φ(N)`. -/
lemma two_pow_omegaOdd_succ_dvd_totient {N ℓ₀ : ℕ} (hN : N ≠ 0)
    (hℓ₀ : ℓ₀ ∈ N.primeFactors) (hmod : ℓ₀ % 4 = 1) :
    2 ^ (omegaOdd N + 1) ∣ Nat.totient N := by
  rw [Nat.totient_eq_prod_factorization hN, Finsupp.prod, Nat.support_factorization]
  set P := N.primeFactors.filter (fun ℓ => ℓ ≠ 2)
  have hPsub : P ⊆ N.primeFactors := Finset.filter_subset _ _
  have hℓ₀P : ℓ₀ ∈ P := Finset.mem_filter.2 ⟨hℓ₀, by omega⟩
  have h2 : ∀ ℓ ∈ P, 2 ∣ ℓ ^ (N.factorization ℓ - 1) * (ℓ - 1) := by
    intro ℓ hℓ
    have hℓm := (Finset.mem_filter.1 hℓ).1
    have hℓ2 := (Finset.mem_filter.1 hℓ).2
    have hp := Nat.prime_of_mem_primeFactors hℓm
    obtain ⟨k, hk⟩ := hp.odd_of_ne_two hℓ2
    exact dvd_mul_of_dvd_right ⟨k, by omega⟩ _
  have h4 : 4 ∣ ℓ₀ ^ (N.factorization ℓ₀ - 1) * (ℓ₀ - 1) :=
    dvd_mul_of_dvd_right (by omega : 4 ∣ ℓ₀ - 1) _
  exact two_pow_succ_dvd_prod P hPsub _ h2 hℓ₀P h4

/-- For a prime `ℓ ≡ 3 (mod 4)` and odd `e`, `4 ∣ σ₁(ℓ^e)`. -/
lemma four_dvd_sigma_prime_pow {ℓ e : ℕ} (hprime : ℓ.Prime) (hℓ : ℓ % 4 = 3) (he : Odd e) :
    4 ∣ σ 1 (ℓ ^ e) := by
  rw [sigma_one_apply, Nat.divisors_prime_pow hprime, Finset.sum_map, Function.Embedding.coeFn_mk]
  obtain ⟨m, rfl⟩ := he
  induction m with
  | zero =>
    simp [Finset.sum_range_succ]
    omega
  | succ m ih =>
    have hsplit : 2 * (m + 1) + 1 + 1 = (2 * m + 1 + 1) + 2 := by ring
    rw [hsplit, Finset.sum_range_succ, Finset.sum_range_succ]
    have hpair : 4 ∣ ℓ ^ (2 * m + 2) + ℓ ^ (2 * m + 3) := by
      have : ℓ ^ (2 * m + 2) + ℓ ^ (2 * m + 3) = ℓ ^ (2 * m + 2) * (1 + ℓ) := by ring
      rw [this]
      exact dvd_mul_of_dvd_right (by omega : 4 ∣ 1 + ℓ) _
    have hre : 2 * m + 1 + 1 = 2 * m + 2 := by ring
    rw [add_assoc]
    exact dvd_add ih (by simpa [hre] using hpair)

/-- If `N ≠ 0` has an odd-exponent prime factor `ℓ₀ ≡ 3 (mod 4)`, then
`2^{oddExpCount N + 1} ∣ σ₁(N)`. -/
lemma two_pow_oddExpCount_succ_dvd_sigma {N ℓ₀ : ℕ} (hN : N ≠ 0)
    (hℓ₀ : ℓ₀ ∈ N.primeFactors) (he : Odd (N.factorization ℓ₀)) (hmod : ℓ₀ % 4 = 3) :
    2 ^ (oddExpCount N + 1) ∣ σ 1 N := by
  rw [isMultiplicative_sigma.multiplicative_factorization (σ 1) hN, Finsupp.prod,
    Nat.support_factorization]
  set P := N.primeFactors.filter (fun ℓ => ℓ ≠ 2 ∧ Odd (N.factorization ℓ))
  have hPsub : P ⊆ N.primeFactors := Finset.filter_subset _ _
  have hℓ₀P : ℓ₀ ∈ P := Finset.mem_filter.2 ⟨hℓ₀, by omega, he⟩
  have h2 : ∀ ℓ ∈ P, 2 ∣ σ 1 (ℓ ^ N.factorization ℓ) := by
    intro ℓ hℓ
    have hmem := Finset.mem_filter.1 hℓ
    exact two_dvd_sigma_prime_pow (Nat.prime_of_mem_primeFactors hmem.1) hmem.2.1 hmem.2.2
  have h4 : 4 ∣ σ 1 (ℓ₀ ^ N.factorization ℓ₀) :=
    four_dvd_sigma_prime_pow (Nat.prime_of_mem_primeFactors hℓ₀) hmod he
  exact two_pow_succ_dvd_prod P hPsub _ h2 hℓ₀P h4

/-- If every prime factor `ℓ` of odd `N ≠ 0` has either even exponent or `ℓ ≡ 1 (mod 4)`,
then `N ≡ 1 (mod 4)`. -/
private lemma mod4_eq_one_of_all_odd_exp_mod4_eq1 {N : ℕ} (hN : N ≠ 0) (hodd : Odd N)
    (h : ∀ ℓ ∈ N.primeFactors, Odd (N.factorization ℓ) → ℓ % 4 = 1) : N % 4 = 1 := by
  have hprod : N = ∏ ℓ ∈ N.primeFactors, ℓ ^ N.factorization ℓ := by
    have := Nat.factorization_prod_pow_eq_self hN
    rw [Finsupp.prod] at this
    exact this.symm
  rw [hprod]
  have hterm : ∀ ℓ ∈ N.primeFactors, (ℓ ^ N.factorization ℓ) % 4 = 1 := by
    intro ℓ hℓ
    have hℓodd : ℓ % 2 = 1 := by
      have hp := Nat.prime_of_mem_primeFactors hℓ
      have hne2 : ℓ ≠ 2 := by
        rintro rfl
        exact (Nat.not_even_iff_odd.2 hodd) (even_iff_two_dvd.2 (Nat.dvd_of_mem_primeFactors hℓ))
      exact Nat.odd_iff.1 (hp.odd_of_ne_two hne2)
    rcases Nat.even_or_odd (N.factorization ℓ) with ⟨k, hk⟩ | hodd_e
    · rw [hk, ← two_mul, pow_mul, Nat.pow_mod]
      have hsq : (ℓ ^ 2) % 4 = 1 := by
        rcases (show ℓ % 4 = 1 ∨ ℓ % 4 = 3 by omega) with h1 | h3
        · rw [Nat.pow_mod, h1]
        · rw [Nat.pow_mod, h3]
      rw [hsq, one_pow]; norm_num
    · rw [Nat.pow_mod, h ℓ hℓ hodd_e, one_pow]; norm_num
  clear hprod h
  suffices ∀ S : Finset ℕ, (∀ ℓ ∈ S, (ℓ ^ N.factorization ℓ) % 4 = 1) →
      (∏ ℓ ∈ S, ℓ ^ N.factorization ℓ) % 4 = 1 from this _ hterm
  intro S
  induction S using Finset.induction with
  | empty => intro _; simp
  | @insert a s ha ih =>
    intro hs
    rw [Finset.prod_insert ha, Nat.mul_mod, hs a (Finset.mem_insert_self a s),
      ih (fun ℓ hℓ => hs ℓ (Finset.mem_insert_of_mem hℓ))]

/-- **Lemma C (mod-4 congruences for `p ≡ 3 (mod 4)` under H3).**
If `p ≡ 3 (mod 4)`, `R(N) ≠ ∅`, and `j(N) ≥ 3`, then:
(i) `q ≡ 3 (mod 4)`, (ii) `N ≡ 3 (mod 4)`, and (iii) `16 ∣ σ₁(N)`. -/
theorem H3_mod4_congruences {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hp4 : p % 4 = 3)
    (hR : (repPrimes (p ^ 2 * q + 12)).Nonempty) (hj : 3 ≤ simpleCount (p ^ 2 * q + 12)) :
    q % 4 = 3 ∧ (p ^ 2 * q + 12) % 4 = 3 ∧ 16 ∣ σ 1 (p ^ 2 * q + 12) := by
  obtain ⟨hp5, hq5, hodd, -, -⟩ := preamble hp hq hpq hJ
  obtain ⟨j1, -⟩ := jumps_p2q_int hp hq hpq hJ
  set N := p ^ 2 * q + 12 with hNdef
  have hN : N ≠ 0 := by omega
  have hω4 : 4 ≤ omegaOdd N := by
    have := simpleCount_succ_le_omegaOdd hp hq hpq hJ hR
    rw [← hNdef] at this
    omega
  have h16φ : 16 ∣ Nat.totient N := by
    have := (pow_dvd_pow 2 hω4).trans (two_pow_dvd_totient N hN)
    simpa using this
  have hqodd : q % 2 = 1 := Nat.odd_iff.1 (hq.odd_of_ne_two (by omega))
  have hq4 : q % 4 = 3 := by
    by_contra hqne
    have hq1 : q % 4 = 1 := by omega
    have h8φ : (8 : ℤ) ∣ (Nat.totient N : ℤ) := by
      exact_mod_cast (show 8 ∣ Nat.totient N from dvd_trans (by norm_num) h16φ)
    have h8a : (8 : ℤ) ∣ (p : ℤ) * ((p : ℤ) - 1) * ((q : ℤ) - 1) := by
      have h2p : (2 : ℤ) ∣ (p : ℤ) - 1 := by omega
      have h4q : (4 : ℤ) ∣ (q : ℤ) - 1 := by omega
      obtain ⟨kp, hkp⟩ := h2p
      obtain ⟨kq, hkq⟩ := h4q
      exact ⟨(p : ℤ) * kp * kq, by rw [hkp, hkq]; ring⟩
    have h8c : (8 : ℤ) ∣ 12 := by
      have : (12 : ℤ) = (Nat.totient N : ℤ) - (p : ℤ) * ((p : ℤ) - 1) * ((q : ℤ) - 1) := by
        rw [j1]; ring
      rw [this]
      exact dvd_sub h8φ h8a
    norm_num at h8c
  have hN4 : N % 4 = 3 := by
    have hp2 : p ^ 2 % 4 = 1 := by rw [Nat.pow_mod, hp4]
    have hmul : (p ^ 2 * q) % 4 = 3 := by rw [Nat.mul_mod, hp2, hq4]
    rw [hNdef, Nat.add_mod, hmul]
  have h2_ne : ∀ ℓ ∈ N.primeFactors, ℓ ≠ 2 := fun ℓ hℓ h => by
    subst h
    exact (Nat.not_even_iff_odd.2 hodd) (even_iff_two_dvd.2 (Nat.dvd_of_mem_primeFactors hℓ))
  have hoddExp_ge3 : 3 ≤ oddExpCount N := by
    have hle : simpleCount N ≤ oddExpCount N := by
      unfold simpleCount oddExpCount
      apply Finset.card_le_card
      intro ℓ hℓ
      have hm := Finset.mem_filter.1 hℓ
      exact Finset.mem_filter.2 ⟨hm.1, h2_ne ℓ hm.1, by rw [hm.2]; decide⟩
    omega
  have h16σ : 16 ∣ σ 1 N := by
    by_cases h4o : 4 ≤ oddExpCount N
    · have := (pow_dvd_pow 2 h4o).trans (two_pow_dvd_sigma N hN)
      simpa using this
    · have hex : ∃ ℓ₀ ∈ N.primeFactors, Odd (N.factorization ℓ₀) ∧ ℓ₀ % 4 = 3 := by
        by_contra hall
        push_neg at hall
        have h1 : N % 4 = 1 := mod4_eq_one_of_all_odd_exp_mod4_eq1 hN hodd (fun ℓ hℓ he => by
          have hpℓ := Nat.prime_of_mem_primeFactors hℓ
          have hℓodd : ℓ % 2 = 1 := Nat.odd_iff.1 (hpℓ.odd_of_ne_two (h2_ne ℓ hℓ))
          have hne3 := hall ℓ hℓ he
          omega)
        omega
      obtain ⟨ℓ₀, hℓ₀, he₀, hmod₀⟩ := hex
      have hdiv := two_pow_oddExpCount_succ_dvd_sigma hN hℓ₀ he₀ hmod₀
      have h4le : 4 ≤ oddExpCount N + 1 := by omega
      have := (pow_dvd_pow 2 h4le).trans hdiv
      simpa using this
  exact ⟨hq4, hN4, h16σ⟩

/-- **Theorem D (`p ≡ 15 (mod 16)` shape forcing).**
In a counterexample to H3 with `p ≡ 15 (mod 16)`, `N = r^2 s t u` where `r, s, t, u` are
pairwise distinct primes all congruent to `3 (mod 4)`. -/
theorem H3_mod16_eq15_shape {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hp16 : p % 16 = 15)
    (hR : (repPrimes (p ^ 2 * q + 12)).Nonempty) (hj : 3 ≤ simpleCount (p ^ 2 * q + 12)) :
    ∃ r s t u : ℕ, r.Prime ∧ s.Prime ∧ t.Prime ∧ u.Prime ∧
      r ≠ s ∧ r ≠ t ∧ r ≠ u ∧ s ≠ t ∧ s ≠ u ∧ t ≠ u ∧
      r % 4 = 3 ∧ s % 4 = 3 ∧ t % 4 = 3 ∧ u % 4 = 3 ∧
      p ^ 2 * q + 12 = r ^ 2 * s * t * u := by
  obtain ⟨hp5, -, hodd, -, -⟩ := preamble hp hq hpq hJ
  have hp4 : p % 4 = 3 := by omega
  obtain ⟨-, hN4, h16σ⟩ := H3_mod4_congruences hp hq hpq hJ hp4 hR hj
  have hG := P2qStructural.lemmaG (⟨hp, hq, hpq, hJ.1, hJ.2⟩ : Jump p q)
  set N := p ^ 2 * q + 12 with hNdef
  have hN : N ≠ 0 := by omega
  have h32_not_2T : ¬ ((32 : ℤ) ∣ 2 * T p) := by
    intro h32
    have h16T : (16 : ℤ) ∣ T p := by
      have : (2 : ℤ) * 16 ∣ 2 * T p := by simpa using h32
      exact (mul_dvd_mul_iff_left (by norm_num : (2 : ℤ) ≠ 0)).1 this
    have h15 : (p : ℤ) ≡ 15 [ZMOD 16] := by rw [Int.ModEq]; omega
    have hT : T p ≡ 15 ^ 4 - 13 * 15 - 6 [ZMOD 16] := by
      unfold T
      exact ((h15.pow 4).sub (h15.mul_left 13)).sub (Int.ModEq.refl 6)
    rw [Int.ModEq] at hT
    have h0 : T p % 16 = 0 := Int.emod_eq_zero_of_dvd h16T
    rw [h0] at hT
    norm_num at hT
  have h32_not_φ : ¬ (32 ∣ Nat.totient N) := by
    intro h32φ
    have h32φZ : (32 : ℤ) ∣ (Nat.totient N : ℤ) := by exact_mod_cast h32φ
    have h16σZ : (16 : ℤ) ∣ (σ 1 N : ℤ) := by exact_mod_cast h16σ
    have h2a : (2 : ℤ) ∣ (p : ℤ) * ((p : ℤ) - 1) := by
      have : (2 : ℤ) ∣ (p : ℤ) - 1 := by omega
      exact dvd_mul_of_dvd_right this _
    have h32aσ : (32 : ℤ) ∣ (p : ℤ) * ((p : ℤ) - 1) * (σ 1 N : ℤ) := by
      have := mul_dvd_mul h2a h16σZ
      simpa using this
    have h32bφ : (32 : ℤ) ∣ ((p : ℤ) ^ 2 + p + 1) * (Nat.totient N : ℤ) :=
      dvd_mul_of_dvd_right h32φZ _
    apply h32_not_2T
    rw [← hG]
    exact dvd_sub h32aσ h32bφ
  have h2_ne : ∀ ℓ ∈ N.primeFactors, ℓ ≠ 2 := fun ℓ hℓ h => by
    subst h
    exact (Nat.not_even_iff_odd.2 hodd) (even_iff_two_dvd.2 (Nat.dvd_of_mem_primeFactors hℓ))
  have hω_le4 : omegaOdd N ≤ 4 := by
    by_contra h5
    push_neg at h5
    exact h32_not_φ (by simpa using (pow_dvd_pow 2 h5).trans (two_pow_dvd_totient N hN))
  have hω_ge4 : 4 ≤ omegaOdd N := by
    have := simpleCount_succ_le_omegaOdd hp hq hpq hJ hR
    rw [← hNdef] at this
    omega
  have hω_eq4 : omegaOdd N = 4 := by omega
  have hall_mod4 : ∀ ℓ ∈ N.primeFactors, ℓ % 4 = 3 := by
    intro ℓ hℓ
    have hℓodd : ℓ % 2 = 1 :=
      Nat.odd_iff.1 ((Nat.prime_of_mem_primeFactors hℓ).odd_of_ne_two (h2_ne ℓ hℓ))
    by_contra hne3
    have hmod1 : ℓ % 4 = 1 := by omega
    have h32 := two_pow_omegaOdd_succ_dvd_totient hN hℓ hmod1
    rw [hω_eq4] at h32
    exact h32_not_φ (by simpa using h32)
  have hpf_eq : N.primeFactors.filter (fun ℓ => ℓ ≠ 2) = N.primeFactors :=
    Finset.filter_true_of_mem h2_ne
  have hcardN : N.primeFactors.card = 4 := by
    have : omegaOdd N = N.primeFactors.card := by unfold omegaOdd; rw [hpf_eq]
    omega
  have hdisj : Disjoint (repPrimes N) (N.primeFactors.filter (fun r => N.factorization r = 1)) := by
    rw [Finset.disjoint_left]
    intro a ha hb
    have k1 := (Finset.mem_filter.1 ha).2
    have k2 := (Finset.mem_filter.1 hb).2
    omega
  have hpart : repPrimes N ∪ N.primeFactors.filter (fun r => N.factorization r = 1) = N.primeFactors := by
    ext a
    simp only [Finset.mem_union, repPrimes, Finset.mem_filter]
    constructor
    · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> exact h
    · intro ha
      have hpos : 0 < N.factorization a :=
        (Nat.prime_of_mem_primeFactors ha).factorization_pos_of_dvd hN (Nat.dvd_of_mem_primeFactors ha)
      by_cases h1 : N.factorization a = 1
      · exact Or.inr ⟨ha, h1⟩
      · exact Or.inl ⟨ha, by omega⟩
  have hsum_card : (repPrimes N).card + simpleCount N = 4 := by
    unfold simpleCount
    rw [← Finset.card_union_of_disjoint hdisj, hpart, hcardN]
  have hR_card : (repPrimes N).card = 1 := by
    have hRpos := Finset.card_pos.2 hR
    omega
  have hj_eq3 : simpleCount N = 3 := by omega
  obtain ⟨r, hr_eq⟩ := Finset.card_eq_one.1 hR_card
  have hr_mem : r ∈ repPrimes N := by rw [hr_eq]; exact Finset.mem_singleton_self r
  have hr_pf : r ∈ N.primeFactors := (Finset.mem_filter.1 hr_mem).1
  have hr_prime : r.Prime := Nat.prime_of_mem_primeFactors hr_pf
  have hr_exp_ge2 : 2 ≤ N.factorization r := (Finset.mem_filter.1 hr_mem).2
  set S1 := N.primeFactors.filter (fun ℓ => N.factorization ℓ = 1)
  have hS1_card : S1.card = 3 := hj_eq3
  obtain ⟨s, t, u, hst, hsu, htu, hS1_eq⟩ := Finset.card_eq_three.1 hS1_card
  have hs_mem : s ∈ S1 := by rw [hS1_eq]; simp
  have ht_mem : t ∈ S1 := by rw [hS1_eq]; simp
  have hu_mem : u ∈ S1 := by rw [hS1_eq]; simp
  have hs_pf : s ∈ N.primeFactors := (Finset.mem_filter.1 hs_mem).1
  have ht_pf : t ∈ N.primeFactors := (Finset.mem_filter.1 ht_mem).1
  have hu_pf : u ∈ N.primeFactors := (Finset.mem_filter.1 hu_mem).1
  have hs_exp : N.factorization s = 1 := (Finset.mem_filter.1 hs_mem).2
  have ht_exp : N.factorization t = 1 := (Finset.mem_filter.1 ht_mem).2
  have hu_exp : N.factorization u = 1 := (Finset.mem_filter.1 hu_mem).2
  have hrs : r ≠ s := by intro h; subst h; omega
  have hrt : r ≠ t := by intro h; subst h; omega
  have hru : r ≠ u := by intro h; subst h; omega
  have hN_fac : N = r ^ N.factorization r * s * t * u := by
    have hprod := Nat.factorization_prod_pow_eq_self hN
    rw [Finsupp.prod, Nat.support_factorization, ← hpart, Finset.prod_union hdisj,
      hr_eq, Finset.prod_singleton, hS1_eq] at hprod
    rw [Finset.prod_insert (by simp [hst, hsu]), Finset.prod_insert (by simp [htu]),
      Finset.prod_singleton, hs_exp, ht_exp, hu_exp, pow_one, pow_one, pow_one] at hprod
    linarith [show r ^ N.factorization r * (s * (t * u)) = r ^ N.factorization r * s * t * u by ring]
  have he_le3 : N.factorization r ≤ 3 := by
    by_contra h4
    push_neg at h4
    have hr4 : r ^ 4 ∣ N := by
      rw [hN_fac]
      exact (pow_dvd_pow r h4).trans ⟨s * t * u, by ring⟩
    exact theoremE_i hp hq hpq hJ hr_prime hr4
  have hr_mod4 : r % 4 = 3 := hall_mod4 r hr_pf
  have hs_mod4 : s % 4 = 3 := hall_mod4 s hs_pf
  have ht_mod4 : t % 4 = 3 := hall_mod4 t ht_pf
  have hu_mod4 : u % 4 = 3 := hall_mod4 u hu_pf
  have he_eq2 : N.factorization r = 2 := by
    by_contra hne2
    have he3 : N.factorization r = 3 := by omega
    rw [he3] at hN_fac
    have hmod : N % 4 = 1 := by
      rw [hN_fac]
      have : (r ^ 3 * s * t * u) % 4 = ((r % 4) ^ 3 * (s % 4) * (t % 4) * (u % 4)) % 4 := by
        simp [Nat.mul_mod, Nat.pow_mod]
      rw [this, hr_mod4, hs_mod4, ht_mod4, hu_mod4]
      norm_num
    omega
  rw [he_eq2] at hN_fac
  exact ⟨r, s, t, u, hr_prime, Nat.prime_of_mem_primeFactors hs_pf,
    Nat.prime_of_mem_primeFactors ht_pf, Nat.prime_of_mem_primeFactors hu_pf,
    hrs, hrt, hru, hst, hsu, htu, hr_mod4, hs_mod4, ht_mod4, hu_mod4, hN_fac⟩

/-! ## Section 3: Rational mass-budget-Cauchy-Schwarz inequality `NC(p, r, j)` -/

/-- Weierstrass product lower bound: `1 - ∑ a_i ≤ ∏ (1 - a_i)` for `0 ≤ a_i ≤ 1`. -/
private lemma one_sub_sum_le_prod_one_sub {ι : Type*} (S : Finset ι) (a : ι → ℚ)
    (h0 : ∀ i ∈ S, 0 ≤ a i) (h1 : ∀ i ∈ S, a i ≤ 1) :
    1 - ∑ i ∈ S, a i ≤ ∏ i ∈ S, (1 - a i) := by
  classical
  induction S using Finset.induction with
  | empty => simp
  | @insert x s hx ih =>
    rw [Finset.sum_insert hx, Finset.prod_insert hx]
    have hx0 : 0 ≤ a x := h0 x (Finset.mem_insert_self x s)
    have hx1 : a x ≤ 1 := h1 x (Finset.mem_insert_self x s)
    have hs := ih (fun i hi => h0 i (Finset.mem_insert_of_mem hi))
      (fun i hi => h1 i (Finset.mem_insert_of_mem hi))
    have hsum0 : 0 ≤ ∑ i ∈ s, a i :=
      Finset.sum_nonneg (fun i hi => h0 i (Finset.mem_insert_of_mem hi))
    nlinarith

/-- Product lower bound: `1 + ∑ a_i ≤ ∏ (1 + a_i)` for `0 ≤ a_i`. -/
private lemma one_add_sum_le_prod_one_add {ι : Type*} (S : Finset ι) (a : ι → ℚ)
    (h0 : ∀ i ∈ S, 0 ≤ a i) :
    1 + ∑ i ∈ S, a i ≤ ∏ i ∈ S, (1 + a i) := by
  classical
  induction S using Finset.induction with
  | empty => simp
  | @insert x s hx ih =>
    rw [Finset.sum_insert hx, Finset.prod_insert hx]
    have hx0 : 0 ≤ a x := h0 x (Finset.mem_insert_self x s)
    have hs := ih (fun i hi => h0 i (Finset.mem_insert_of_mem hi))
    have hsum0 : 0 ≤ ∑ i ∈ s, a i :=
      Finset.sum_nonneg (fun i hi => h0 i (Finset.mem_insert_of_mem hi))
    nlinarith

/-- Product upper bound: `(∏ (1 - a_i)) * (1 + ∑ a_i) ≤ 1` for `0 ≤ a_i < 1`. -/
private lemma prod_one_sub_mul_one_add_sum_le_one {ι : Type*} (S : Finset ι) (a : ι → ℚ)
    (h0 : ∀ i ∈ S, 0 ≤ a i) (h1 : ∀ i ∈ S, a i < 1) :
    (∏ i ∈ S, (1 - a i)) * (1 + ∑ i ∈ S, a i) ≤ 1 := by
  have hprod_le : (∏ i ∈ S, (1 - a i)) * (∏ i ∈ S, (1 + a i)) ≤ 1 := by
    rw [← Finset.prod_mul_distrib]
    calc ∏ i ∈ S, (1 - a i) * (1 + a i)
        ≤ ∏ _i ∈ S, (1 : ℚ) := by
          apply Finset.prod_le_prod
          · intro i hi
            have := h0 i hi; have := h1 i hi; nlinarith
          · intro i hi
            have := h0 i hi; nlinarith
      _ = 1 := by simp
  have hprod_pos : 0 ≤ ∏ i ∈ S, (1 - a i) :=
    Finset.prod_nonneg (fun i hi => by linarith [h1 i hi])
  have hadd := one_add_sum_le_prod_one_add S a h0
  exact le_trans (mul_le_mul_of_nonneg_left hadd hprod_pos) hprod_le

/-- Helper: extract `3 * p^2 ≤ q` and `∀ ℓ, ℓ.Prime → ℓ ∣ N → p < ℓ` whenever
`N = r^e * V` with `r` prime, `V` squarefree, `Nat.Coprime r V`, `3 ≤ V.primeFactors.card`. -/
lemma omega4_constraints_of_r_pow_V {p q r e V : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hr : r.Prime) (hcop : Nat.Coprime r V) (he : 1 ≤ e)
    (hV3 : 3 ≤ V.primeFactors.card) (hN : p ^ 2 * q + 12 = r ^ e * V) :
    3 * p ^ 2 ≤ q ∧ ∀ ℓ : ℕ, ℓ.Prime → ℓ ∣ p ^ 2 * q + 12 → p < ℓ := by
  obtain ⟨s, t, u, hst, hsu, htu, hsub⟩ :
      ∃ s t u : ℕ, s ≠ t ∧ s ≠ u ∧ t ≠ u ∧ {s, t, u} ⊆ V.primeFactors := by
    obtain ⟨S3, hS3sub, hS3card⟩ := Finset.exists_subset_card_eq hV3
    obtain ⟨s, t, u, hst, hsu, htu, rfl⟩ := Finset.card_eq_three.1 hS3card
    exact ⟨s, t, u, hst, hsu, htu, hS3sub⟩
  have hsV : s ∈ V.primeFactors := hsub (by simp)
  have htV : t ∈ V.primeFactors := hsub (by simp)
  have huV : u ∈ V.primeFactors := hsub (by simp)
  have hs : s.Prime := Nat.prime_of_mem_primeFactors hsV
  have ht : t.Prime := Nat.prime_of_mem_primeFactors htV
  have hu : u.Prime := Nat.prime_of_mem_primeFactors huV
  have hrs : r ≠ s := by
    rintro rfl
    exact hr.one_lt.ne' (Nat.dvd_one.1 (hcop.gcd_eq_one ▸ Nat.dvd_gcd (dvd_refl r) (Nat.dvd_of_mem_primeFactors hsV)))
  have hrt : r ≠ t := by
    rintro rfl
    exact hr.one_lt.ne' (Nat.dvd_one.1 (hcop.gcd_eq_one ▸ Nat.dvd_gcd (dvd_refl r) (Nat.dvd_of_mem_primeFactors htV)))
  have hru : r ≠ u := by
    rintro rfl
    exact hr.one_lt.ne' (Nat.dvd_one.1 (hcop.gcd_eq_one ▸ Nat.dvd_gcd (dvd_refl r) (Nat.dvd_of_mem_primeFactors huV)))
  have hrN : r ∣ p ^ 2 * q + 12 := by
    rw [hN]; exact (dvd_pow_self r (by omega)).trans (dvd_mul_right _ _)
  have hsN : s ∣ p ^ 2 * q + 12 := by rw [hN]; exact (Nat.dvd_of_mem_primeFactors hsV).trans (dvd_mul_left _ _)
  have htN : t ∣ p ^ 2 * q + 12 := by rw [hN]; exact (Nat.dvd_of_mem_primeFactors htV).trans (dvd_mul_left _ _)
  have huN : u ∣ p ^ 2 * q + 12 := by rw [hN]; exact (Nat.dvd_of_mem_primeFactors huV).trans (dvd_mul_left _ _)
  exact omega4_constraints hp hq hpq hJ hr hs ht hu hrs hrt hru hst hsu htu hrN hsN htN huN

set_option maxHeartbeats 800000 in
/-- **Rational mass-budget-Cauchy-Schwarz inequality `NC(p, r, j)`** for `N = r^e V`
(`e ≥ 2`, `V` squarefree, `gcd(r, V) = 1`, `3 ≤ ω(V)`). -/
theorem H3_mass_budget_r_pow {p q r e V : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hr : r.Prime) (hV : Squarefree V) (hcop : Nat.Coprime r V)
    (he : 2 ≤ e) (hV3 : 3 ≤ V.primeFactors.card) (hN : p ^ 2 * q + 12 = r ^ e * V) :
    ((1 : ℚ) / p - 1 / r) ^ 2 <
      (V.primeFactors.card : ℚ) *
        ((((1 : ℚ) / (p : ℚ) ^ 3 + 1 / (9 * (p : ℚ) ^ 4)) - 1 / (r : ℚ) ^ (e + 1)) /
          (1 - ((1 : ℚ) / (p : ℚ) ^ 3 + 1 / (9 * (p : ℚ) ^ 4)))) := by
  obtain ⟨hp5, hq5, -, -, -⟩ := preamble hp hq hpq hJ
  obtain ⟨j1, -⟩ := jumps_p2q_int hp hq hpq hJ
  obtain ⟨hq3, hgt⟩ := omega4_constraints_of_r_pow_V hp hq hpq hJ hr hcop (by omega) hV3 hN
  set N := p ^ 2 * q + 12 with hNdef
  have hN0 : N ≠ 0 := by omega
  have hV0 : V ≠ 0 := by rintro rfl; simp at hN; omega
  have hrN : r ∣ N := by rw [hN]; exact (dvd_pow_self r (by omega)).trans (dvd_mul_right _ _)
  have hpr : p < r := hgt r hr hrN
  have hpQ : (5 : ℚ) ≤ p := by exact_mod_cast hp5
  have hrQ : (p : ℚ) < r := by exact_mod_cast hpr
  have hqQ : 3 * (p : ℚ) ^ 2 ≤ q := by exact_mod_cast hq3
  have hp_pos : (0 : ℚ) < p := by linarith
  have hr_pos : (0 : ℚ) < r := by linarith
  have hN_pos : (0 : ℚ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN0
  have hV_pos : (0 : ℚ) < V := by exact_mod_cast Nat.pos_of_ne_zero hV0
  set x : ℚ := ∑ s ∈ V.primeFactors, (1 : ℚ) / s
  set y : ℚ := ∑ s ∈ V.primeFactors, (1 : ℚ) / (s : ℚ) ^ 2
  set D : ℚ := 1 / (p : ℚ) ^ 3 + 1 / (9 * (p : ℚ) ^ 4)
  -- Step 1: Mass bound `1/p - 1/r < x`.
  have hφN : (Nat.totient N : ℚ) / (N : ℚ) =
      (1 - 1 / (r : ℚ)) * ∏ s ∈ V.primeFactors, (1 - 1 / (s : ℚ)) := by
    have hmul : Nat.totient N = Nat.totient (r ^ e) * Nat.totient V := by
      rw [hN]; exact Nat.totient_mul (hcop.pow_left e)
    have hφr : Nat.totient (r ^ e) = r ^ (e - 1) * (r - 1) :=
      Nat.totient_prime_pow hr (by omega)
    have hφV : Nat.totient V = ∏ s ∈ V.primeFactors, (s - 1) := by
      rw [Nat.totient_eq_prod_factorization hV0, Finsupp.prod, Nat.support_factorization]
      apply Finset.prod_congr rfl
      intro s hs
      have hs_e : V.factorization s = 1 := by
        have hpos := (Nat.prime_of_mem_primeFactors hs).factorization_pos_of_dvd hV0
          (Nat.dvd_of_mem_primeFactors hs)
        have hle1 : V.factorization s ≤ 1 := by
          by_contra h2
          push_neg at h2
          have hsq : s * s ∣ V := by
            rw [← pow_two]
            exact (pow_dvd_pow s h2).trans (Nat.ordProj_dvd V s)
          exact (Nat.prime_of_mem_primeFactors hs).ne_one (Nat.isUnit_iff.1 (hV s hsq))
        omega
      rw [hs_e]; simp
    have hVfac : (V : ℚ) = ∏ s ∈ V.primeFactors, (s : ℚ) := by
      rw [← Nat.cast_prod, Nat.prod_primeFactors_of_squarefree hV]
    have hφV_Q : (Nat.totient V : ℚ) / (V : ℚ) = ∏ s ∈ V.primeFactors, (1 - 1 / (s : ℚ)) := by
      rw [hφV, hVfac, Nat.cast_prod, ← Finset.prod_div_distrib]
      apply Finset.prod_congr rfl
      intro s hs
      have hs1 : 1 ≤ s := (Nat.prime_of_mem_primeFactors hs).one_lt.le
      have hsQ : (s : ℚ) ≠ 0 := by exact_mod_cast (Nat.prime_of_mem_primeFactors hs).ne_zero
      rw [Nat.cast_sub hs1, Nat.cast_one]
      field_simp
    have hφr_Q : (Nat.totient (r ^ e) : ℚ) / ((r ^ e : ℕ) : ℚ) = 1 - 1 / (r : ℚ) := by
      rw [hφr, Nat.cast_mul, Nat.cast_pow, Nat.cast_pow, Nat.cast_sub hr.one_lt.le, Nat.cast_one]
      have he1 : e = (e - 1) + 1 := by omega
      conv_lhs => rhs; rw [he1, pow_succ]
      have hre0 : ((r : ℚ) ^ (e - 1)) ≠ 0 := pow_ne_zero _ hr_pos.ne'
      field_simp
    have hNcast : (N : ℚ) = ((r ^ e : ℕ) : ℚ) * (V : ℚ) := by
      rw [hN, Nat.cast_mul]
    rw [hmul, Nat.cast_mul, hNcast, mul_div_mul_comm, hφr_Q, hφV_Q]
  have hx_weier : 1 - x ≤ ∏ s ∈ V.primeFactors, (1 - 1 / (s : ℚ)) := by
    apply one_sub_sum_le_prod_one_sub
    · intro s hs
      have : (0 : ℚ) < s := by exact_mod_cast (Nat.prime_of_mem_primeFactors hs).pos
      positivity
    · intro s hs
      have : (1 : ℚ) ≤ s := by exact_mod_cast (Nat.prime_of_mem_primeFactors hs).one_lt.le
      exact div_le_one_of_le₀ this (by linarith)
  have hx_nonneg : 0 ≤ x := Finset.sum_nonneg (fun s hs => by
    have : (0 : ℚ) < s := by exact_mod_cast (Nat.prime_of_mem_primeFactors hs).pos
    positivity)
  have hmass1 : 1 - (Nat.totient N : ℚ) / (N : ℚ) ≤ 1 / (r : ℚ) + x := by
    have hr1 : 0 ≤ 1 - 1 / (r : ℚ) := by
      have : (1 : ℚ) / r ≤ 1 := div_le_one_of_le₀ (by linarith) hr_pos.le
      linarith
    have h1 : (1 - 1 / (r : ℚ)) * (1 - x) ≤ (Nat.totient N : ℚ) / (N : ℚ) := by
      rw [hφN]
      exact mul_le_mul_of_nonneg_left hx_weier hr1
    have hxr : 0 ≤ (1 / (r : ℚ)) * x := mul_nonneg (by positivity) hx_nonneg
    nlinarith
  have hmass2 : 1 / (p : ℚ) < 1 - (Nat.totient N : ℚ) / (N : ℚ) := by
    have hφZ : (Nat.totient N : ℚ) = (p : ℚ) * ((p : ℚ) - 1) * ((q : ℚ) - 1) + 12 := by
      have := congrArg (fun z : ℤ => (z : ℚ)) j1
      push_cast at this
      exact this
    have hNQ : (N : ℚ) = (p : ℚ) ^ 2 * (q : ℚ) + 12 := by rw [hNdef]; push_cast; ring
    have hLpos : (0 : ℚ) < (p : ℚ) ^ 3 - (p : ℚ) ^ 2 - 12 := by nlinarith
    have hdiff : (1 - (Nat.totient N : ℚ) / (N : ℚ)) - 1 / (p : ℚ) =
        ((p : ℚ) ^ 3 - (p : ℚ) ^ 2 - 12) / ((p : ℚ) * (N : ℚ)) := by
      field_simp
      rw [hφZ, hNQ]
      ring
    have : 0 < ((p : ℚ) ^ 3 - (p : ℚ) ^ 2 - 12) / ((p : ℚ) * (N : ℚ)) :=
      div_pos hLpos (mul_pos hp_pos hN_pos)
    linarith
  have hmass : 1 / (p : ℚ) - 1 / (r : ℚ) < x := by linarith
  -- Step 2: Budget bound via Lemma Q.
  set Δ : ℚ := ((N : ℚ) ^ 2 - (Nat.totient N : ℚ) * (σ 1 N : ℚ)) / (N : ℚ) ^ 2
  have hΔ_ratio : 1 - Δ =
      (1 - 1 / (r : ℚ) ^ (e + 1)) * ∏ s ∈ V.primeFactors, (1 - 1 / (s : ℚ) ^ 2) := by
    have hQ := lemmaQ_ratio N hN0
    have h1Δ : 1 - Δ = ∏ ℓ ∈ N.primeFactors, (1 - ((ℓ : ℚ) ^ (N.factorization ℓ + 1))⁻¹) := by
      linarith
    rw [h1Δ]
    have hpf : N.primeFactors = insert r V.primeFactors := by
      rw [hN, Nat.primeFactors_mul (pow_ne_zero e hr.ne_zero) hV0,
        Nat.primeFactors_pow r (by omega), hr.primeFactors]
      ext a; simp
    have hr_notMem : r ∉ V.primeFactors := fun h =>
      hr.one_lt.ne' (Nat.dvd_one.1 (hcop.gcd_eq_one ▸ Nat.dvd_gcd (dvd_refl r) (Nat.dvd_of_mem_primeFactors h)))
    have hfac_r : N.factorization r = e := by
      rw [hN, Nat.factorization_mul (pow_ne_zero e hr.ne_zero) hV0, Finsupp.add_apply,
        hr.factorization_pow, Finsupp.single_eq_same]
      have : V.factorization r = 0 := Nat.factorization_eq_zero_of_not_dvd (fun h =>
        hr.one_lt.ne' (Nat.dvd_one.1 (hcop.gcd_eq_one ▸ Nat.dvd_gcd (dvd_refl r) h)))
      omega
    rw [hpf, Finset.prod_insert hr_notMem, hfac_r, one_div]
    congr 1
    apply Finset.prod_congr rfl
    intro s hs
    have hsr : s ≠ r := fun h => hr_notMem (h ▸ hs)
    have hfac_s : N.factorization s = 1 := by
      rw [hN, Nat.factorization_mul (pow_ne_zero e hr.ne_zero) hV0, Finsupp.add_apply,
        hr.factorization_pow, Finsupp.single_eq_of_ne hsr, zero_add]
      have hpos := (Nat.prime_of_mem_primeFactors hs).factorization_pos_of_dvd hV0
        (Nat.dvd_of_mem_primeFactors hs)
      have hle1 : V.factorization s ≤ 1 := by
        by_contra h2
        push_neg at h2
        have hsq : s * s ∣ V := by
          rw [← pow_two]
          exact (pow_dvd_pow s h2).trans (Nat.ordProj_dvd V s)
        exact (Nat.prime_of_mem_primeFactors hs).ne_one (Nat.isUnit_iff.1 (hV s hsq))
      omega
    rw [hfac_s, one_div]
  have hprod_y : (∏ s ∈ V.primeFactors, (1 - 1 / (s : ℚ) ^ 2)) * (1 + y) ≤ 1 := by
    apply prod_one_sub_mul_one_add_sum_le_one
    · intro s hs
      have : (0 : ℚ) < s := by exact_mod_cast (Nat.prime_of_mem_primeFactors hs).pos
      positivity
    · intro s hs
      have : (2 : ℚ) ≤ s := by exact_mod_cast (Nat.prime_of_mem_primeFactors hs).two_le
      have hsq : (1 : ℚ) < (s : ℚ) ^ 2 := by nlinarith
      exact (div_lt_one (by linarith)).2 hsq
  have h1r_pos : 0 < 1 - 1 / (r : ℚ) ^ (e + 1) := by
    have hpow : (1 : ℚ) < (r : ℚ) ^ (e + 1) := one_lt_pow₀ (by linarith) (by omega)
    have : 1 / (r : ℚ) ^ (e + 1) < 1 := (div_lt_one (by linarith)).2 hpow
    linarith
  have h1Δ_mul : (1 - Δ) * (1 + y) ≤ 1 - 1 / (r : ℚ) ^ (e + 1) := by
    rw [hΔ_ratio, mul_assoc]
    calc (1 - 1 / (r : ℚ) ^ (e + 1)) * ((∏ s ∈ V.primeFactors, (1 - 1 / (s : ℚ) ^ 2)) * (1 + y))
        ≤ (1 - 1 / (r : ℚ) ^ (e + 1)) * 1 := mul_le_mul_of_nonneg_left hprod_y h1r_pos.le
      _ = 1 - 1 / (r : ℚ) ^ (e + 1) := mul_one _
  have h1Δ_pos : 0 < 1 - Δ := by
    have h1 : 1 - Δ = (Nat.totient N : ℚ) * (σ 1 N : ℚ) / (N : ℚ) ^ 2 := by
      dsimp only [Δ]; field_simp; ring
    rw [h1]
    have hφpos : 0 < Nat.totient N := Nat.totient_pos.2 (Nat.pos_of_ne_zero hN0)
    have hσpos : 0 < σ 1 N := by
      have h1div : 1 ∈ N.divisors := Nat.one_mem_divisors.2 hN0
      rw [sigma_one_apply]
      exact Finset.sum_pos (fun d hd => Nat.pos_of_mem_divisors hd) ⟨1, h1div⟩
    positivity
  have hy_Δ : y ≤ (Δ - 1 / (r : ℚ) ^ (e + 1)) / (1 - Δ) := by
    rw [le_div_iff₀ h1Δ_pos]
    nlinarith
  -- Step 3: `Δ < D < 1` and monotonicity.
  have hΔ_lt_D : Δ < D := by
    obtain ⟨hQf, -⟩ := lemmaQ_formula hp hq hpq hJ
    have hQnum : (N : ℚ) ^ 2 - (Nat.totient N : ℚ) * (σ 1 N : ℚ) =
        (p : ℚ) ^ 4 + (p : ℚ) * (q : ℚ) ^ 2 - (p : ℚ) - 12 * (2 * (p : ℚ) + (q : ℚ) + 1) := by
      have h1 : P2qExtensions.Qinv N = (N : ℤ) ^ 2 - (Nat.totient N : ℤ) * (σ 1 N : ℤ) := by
        unfold P2qExtensions.Qinv; ring
      rw [h1] at hQf
      have := congrArg (fun z : ℤ => (z : ℚ)) hQf
      push_cast at this
      exact this
    have hq_pos : (0 : ℚ) < q := by exact_mod_cast hq.pos
    have hQ_lt : (N : ℚ) ^ 2 - (Nat.totient N : ℚ) * (σ 1 N : ℚ) < (p : ℚ) ^ 4 + (p : ℚ) * (q : ℚ) ^ 2 := by
      rw [hQnum]; linarith
    have hN_gt : (p : ℚ) ^ 2 * (q : ℚ) < (N : ℚ) := by
      rw [hNdef]; push_cast; linarith
    have hNsq_gt : (p : ℚ) ^ 4 * (q : ℚ) ^ 2 < (N : ℚ) ^ 2 := by
      have : ((p : ℚ) ^ 2 * (q : ℚ)) ^ 2 < (N : ℚ) ^ 2 :=
        pow_lt_pow_left₀ hN_gt (by positivity) (by norm_num)
      linarith [show ((p : ℚ) ^ 2 * (q : ℚ)) ^ 2 = (p : ℚ) ^ 4 * (q : ℚ) ^ 2 by ring]
    have hQ_pos : 0 < (N : ℚ) ^ 2 - (Nat.totient N : ℚ) * (σ 1 N : ℚ) := by
      obtain ⟨-, hQp⟩ := lemmaQ_formula hp hq hpq hJ
      have h1 : P2qExtensions.Qinv N = (N : ℤ) ^ 2 - (Nat.totient N : ℤ) * (σ 1 N : ℤ) := by
        unfold P2qExtensions.Qinv; ring
      rw [h1] at hQp
      exact_mod_cast hQp
    have hΔ1 : Δ < ((p : ℚ) ^ 4 + (p : ℚ) * (q : ℚ) ^ 2) / ((p : ℚ) ^ 4 * (q : ℚ) ^ 2) := by
      dsimp only [Δ]
      calc ((N : ℚ) ^ 2 - (Nat.totient N : ℚ) * (σ 1 N : ℚ)) / (N : ℚ) ^ 2
          < ((p : ℚ) ^ 4 + (p : ℚ) * (q : ℚ) ^ 2) / (N : ℚ) ^ 2 :=
            div_lt_div_of_pos_right hQ_lt (by positivity)
        _ < ((p : ℚ) ^ 4 + (p : ℚ) * (q : ℚ) ^ 2) / ((p : ℚ) ^ 4 * (q : ℚ) ^ 2) :=
            div_lt_div_of_pos_left (by positivity) (by positivity) hNsq_gt
    have hΔ2 : ((p : ℚ) ^ 4 + (p : ℚ) * (q : ℚ) ^ 2) / ((p : ℚ) ^ 4 * (q : ℚ) ^ 2) =
        1 / (q : ℚ) ^ 2 + 1 / (p : ℚ) ^ 3 := by
      field_simp
    have hq2 : 9 * (p : ℚ) ^ 4 ≤ (q : ℚ) ^ 2 := by nlinarith
    have hinvq : 1 / (q : ℚ) ^ 2 ≤ 1 / (9 * (p : ℚ) ^ 4) :=
      one_div_le_one_div_of_le (by positivity) hq2
    dsimp only [D]
    linarith
  have h1D_pos : 0 < 1 - D := by
    dsimp only [D]
    have h1 : (1 : ℚ) / (p : ℚ) ^ 3 ≤ 1 / 125 :=
      one_div_le_one_div_of_le (by norm_num) (by nlinarith)
    have h2 : (1 : ℚ) / (9 * (p : ℚ) ^ 4) ≤ 1 / (9 * 625) :=
      one_div_le_one_div_of_le (by norm_num)
        (mul_le_mul_of_nonneg_left (by have := pow_le_pow_left₀ (by norm_num) hpQ 4; norm_num at this; exact this) (by norm_num))
    linarith
  have hy_D : y ≤ (D - 1 / (r : ℚ) ^ (e + 1)) / (1 - D) := by
    refine le_trans hy_Δ ?_
    rw [div_le_div_iff₀ h1Δ_pos h1D_pos]
    nlinarith
  -- Step 4: Cauchy-Schwarz `x^2 ≤ j * y`.
  have hCS : x ^ 2 ≤ (V.primeFactors.card : ℚ) * y := by
    have := sq_sum_le_card_mul_sum_sq (s := V.primeFactors) (f := fun s : ℕ => (1 : ℚ) / s)
    simpa [x, y, one_div, inv_pow] using this
  have hLHS_pos : 0 < 1 / (p : ℚ) - 1 / (r : ℚ) := by
    have : 1 / (r : ℚ) < 1 / (p : ℚ) := one_div_lt_one_div_of_lt hp_pos hrQ
    linarith
  have hsq_lt : (1 / (p : ℚ) - 1 / (r : ℚ)) ^ 2 < x ^ 2 := by nlinarith
  have hj_nonneg : (0 : ℚ) ≤ V.primeFactors.card := by positivity
  calc (1 / (p : ℚ) - 1 / (r : ℚ)) ^ 2
      < x ^ 2 := hsq_lt
    _ ≤ (V.primeFactors.card : ℚ) * y := hCS
    _ ≤ (V.primeFactors.card : ℚ) * ((D - 1 / (r : ℚ) ^ (e + 1)) / (1 - D)) :=
        mul_le_mul_of_nonneg_left hy_D hj_nonneg

/-! ## Section 4: Unconditional H3 for `p ≡ 15 (mod 16)` and `p ≢ 7 (mod 16)` -/

set_option maxHeartbeats 800000 in
/-- **H3 for `p ≡ 15 (mod 16)` (Corollary E1, unconditionally kernel-proved).** -/
theorem H3_of_mod16_eq15 {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hp16 : p % 16 = 15) :
    ¬ ((repPrimes (p ^ 2 * q + 12)).Nonempty ∧ 3 ≤ simpleCount (p ^ 2 * q + 12)) := by
  rintro ⟨hR, hj⟩
  obtain ⟨r, s, t, u, hr, hs, ht, hu, hrs, hrt, hru, hst, hsu, htu, hr4, -, -, -, hNfac⟩ :=
    H3_mod16_eq15_shape hp hq hpq hJ hp16 hR hj
  set V := s * t * u with hVdef
  have hN : p ^ 2 * q + 12 = r ^ 2 * V := by rw [hNfac, hVdef]; ring
  have hcop : Nat.Coprime r V := by
    rw [hVdef]
    refine Nat.Coprime.mul_right (Nat.Coprime.mul_right ?_ ?_) ?_
    · exact (Nat.coprime_primes hr hs).2 hrs
    · exact (Nat.coprime_primes hr ht).2 hrt
    · exact (Nat.coprime_primes hr hu).2 hru
  have hVsq : Squarefree V := by
    rw [hVdef]
    have hst_cop : Nat.Coprime s t := (Nat.coprime_primes hs ht).2 hst
    have hstu_cop : Nat.Coprime (s * t) u :=
      Nat.Coprime.mul_left ((Nat.coprime_primes hs hu).2 hsu) ((Nat.coprime_primes ht hu).2 htu)
    exact (Nat.squarefree_mul hstu_cop).2
      ⟨(Nat.squarefree_mul hst_cop).2 ⟨hs.squarefree, ht.squarefree⟩, hu.squarefree⟩
  have hVcard : V.primeFactors.card = 3 := by
    rw [hVdef, Nat.primeFactors_mul (mul_ne_zero hs.ne_zero ht.ne_zero) hu.ne_zero,
      Nat.primeFactors_mul hs.ne_zero ht.ne_zero, hs.primeFactors, ht.primeFactors, hu.primeFactors]
    have : ({s} ∪ {t} ∪ {u} : Finset ℕ) = {s, t, u} := by ext a; simp; tauto
    rw [this, Finset.card_insert_of_notMem (by simp [hst, hsu]),
      Finset.card_insert_of_notMem (by simp [htu]), Finset.card_singleton]
  have hNC := H3_mass_budget_r_pow hp hq hpq hJ hr hVsq hcop (le_refl 2) (by omega) hN
  rw [hVcard] at hNC
  obtain ⟨-, hgt⟩ := omega4_constraints_of_r_pow_V hp hq hpq hJ hr hcop (by omega) (by omega) hN
  have hpr : p < r := hgt r hr (by rw [hN]; exact (dvd_pow_self r (by omega)).trans (dvd_mul_right _ _))
  -- Since `p` is prime and `p % 16 = 15`, `p ≥ 31`.
  have hp31 : 31 ≤ p := by
    by_contra hlt
    push_neg at hlt
    have hp15 : p = 15 := by omega
    rw [hp15] at hp
    norm_num at hp
  -- Both `p` and `r` are odd, so `h = r - p` is positive and even.
  set h := r - p with hhdef
  have hpQ : (31 : ℚ) ≤ p := by exact_mod_cast hp31
  have hrQ : (r : ℚ) = (p : ℚ) + (h : ℚ) := by
    have : r = p + h := by omega
    exact_mod_cast this
  have hh_pos : (0 : ℚ) < h := by exact_mod_cast (show 0 < h by omega)
  have hp_pos : (0 : ℚ) < p := by linarith
  have hr_pos : (0 : ℚ) < r := by linarith
  -- Bound `D ≤ 1/31^3 + 1/(9*31^4) < 1/29000`, so `c = 3 / (1 - D) < 3001 / 1000`.
  set D : ℚ := 1 / (p : ℚ) ^ 3 + 1 / (9 * (p : ℚ) ^ 4)
  have hD_le : D ≤ 1 / 29000 := by
    dsimp only [D]
    have h1 : (1 : ℚ) / (p : ℚ) ^ 3 ≤ 1 / 31 ^ 3 :=
      one_div_le_one_div_of_le (by norm_num) (pow_le_pow_left₀ (by norm_num) hpQ 3)
    have h2 : (1 : ℚ) / (9 * (p : ℚ) ^ 4) ≤ 1 / (9 * 31 ^ 4) :=
      one_div_le_one_div_of_le (by norm_num)
        (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by norm_num) hpQ 4) (by norm_num))
    linarith
  have h1D_pos : 0 < 1 - D := by linarith
  have hc_lt : 3 / (1 - D) < 3001 / 1000 := by
    rw [div_lt_iff₀ h1D_pos]; linarith
  -- Rewrite `NC` as `h^2 < (3 / (1 - D)) * (3 * h * (r / p) + (r / p)^2 / 9)`.
  have hdiff_cub : 1 / (p : ℚ) ^ 3 - 1 / (r : ℚ) ^ 3 ≤ 3 * (h : ℚ) / ((p : ℚ) ^ 3 * (r : ℚ)) := by
    have hnum : (r : ℚ) ^ 3 - (p : ℚ) ^ 3 ≤ 3 * (h : ℚ) * (r : ℚ) ^ 2 := by
      have : (r : ℚ) ^ 3 - (p : ℚ) ^ 3 = (h : ℚ) * ((r : ℚ) ^ 2 + (r : ℚ) * (p : ℚ) + (p : ℚ) ^ 2) := by
        rw [hrQ]; ring
      rw [this]
      have hquad : (r : ℚ) ^ 2 + (r : ℚ) * (p : ℚ) + (p : ℚ) ^ 2 ≤ 3 * (r : ℚ) ^ 2 := by nlinarith
      nlinarith
    have hEq : 1 / (p : ℚ) ^ 3 - 1 / (r : ℚ) ^ 3 = ((r : ℚ) ^ 3 - (p : ℚ) ^ 3) / ((p : ℚ) ^ 3 * (r : ℚ) ^ 3) := by
      field_simp
    rw [hEq]
    calc ((r : ℚ) ^ 3 - (p : ℚ) ^ 3) / ((p : ℚ) ^ 3 * (r : ℚ) ^ 3)
        ≤ (3 * (h : ℚ) * (r : ℚ) ^ 2) / ((p : ℚ) ^ 3 * (r : ℚ) ^ 3) :=
          div_le_div_of_nonneg_right hnum (by positivity)
      _ = 3 * (h : ℚ) / ((p : ℚ) ^ 3 * (r : ℚ)) := by field_simp
  have hNC_mul : (h : ℚ) ^ 2 < (3001 / 1000 : ℚ) * (3 * (h : ℚ) * ((r : ℚ) / (p : ℚ)) + ((r : ℚ) / (p : ℚ)) ^ 2 / 9) := by
    have hLHS : ((1 : ℚ) / p - 1 / r) ^ 2 = (h : ℚ) ^ 2 / ((p : ℚ) ^ 2 * (r : ℚ) ^ 2) := by
      have : (1 : ℚ) / p - 1 / r = (h : ℚ) / ((p : ℚ) * (r : ℚ)) := by
        field_simp; linarith
      rw [this]; ring
    rw [hLHS] at hNC
    have hDsub : D - 1 / (r : ℚ) ^ (2 + 1) ≤ 3 * (h : ℚ) / ((p : ℚ) ^ 3 * (r : ℚ)) + 1 / (9 * (p : ℚ) ^ 4) := by
      dsimp only [D]; norm_num at *; linarith
    have hDsub_pos : 0 < D - 1 / (r : ℚ) ^ (2 + 1) := by
      have : 0 < (h : ℚ) ^ 2 / ((p : ℚ) ^ 2 * (r : ℚ) ^ 2) := by positivity
      have h1 : 0 < (3 : ℚ) * ((D - 1 / (r : ℚ) ^ (2 + 1)) / (1 - D)) := by
        have : (3 : ℕ) = (3 : ℚ) := by norm_num
        linarith
      have h2 : 0 < (D - 1 / (r : ℚ) ^ (2 + 1)) / (1 - D) := by linarith
      exact (div_pos_iff_of_pos_right h1D_pos).1 h2
    have hbound1 : (h : ℚ) ^ 2 / ((p : ℚ) ^ 2 * (r : ℚ) ^ 2) <
        (3001 / 1000 : ℚ) * (3 * (h : ℚ) / ((p : ℚ) ^ 3 * (r : ℚ)) + 1 / (9 * (p : ℚ) ^ 4)) := by
      calc (h : ℚ) ^ 2 / ((p : ℚ) ^ 2 * (r : ℚ) ^ 2)
          < (3 : ℚ) * ((D - 1 / (r : ℚ) ^ (2 + 1)) / (1 - D)) := by
            simpa [D] using hNC
        _ = (3 / (1 - D)) * (D - 1 / (r : ℚ) ^ (2 + 1)) := by ring
        _ < (3001 / 1000 : ℚ) * (D - 1 / (r : ℚ) ^ (2 + 1)) :=
            mul_lt_mul_of_pos_right hc_lt hDsub_pos
        _ ≤ (3001 / 1000 : ℚ) * (3 * (h : ℚ) / ((p : ℚ) ^ 3 * (r : ℚ)) + 1 / (9 * (p : ℚ) ^ 4)) :=
            mul_le_mul_of_nonneg_left hDsub (by norm_num)
    have hmul := mul_lt_mul_of_pos_left hbound1 (show (0 : ℚ) < (p : ℚ) ^ 2 * (r : ℚ) ^ 2 by positivity)
    have hL : (p : ℚ) ^ 2 * (r : ℚ) ^ 2 * ((h : ℚ) ^ 2 / ((p : ℚ) ^ 2 * (r : ℚ) ^ 2)) = (h : ℚ) ^ 2 := by
      field_simp
    have hR' : (p : ℚ) ^ 2 * (r : ℚ) ^ 2 *
        ((3001 / 1000 : ℚ) * (3 * (h : ℚ) / ((p : ℚ) ^ 3 * (r : ℚ)) + 1 / (9 * (p : ℚ) ^ 4))) =
        (3001 / 1000 : ℚ) * (3 * (h : ℚ) * ((r : ℚ) / (p : ℚ)) + ((r : ℚ) / (p : ℚ)) ^ 2 / 9) := by
      field_simp
    rw [hL, hR'] at hmul
    exact hmul
  -- Step A: `h ≤ p` (if `p < h`, `r / p < 2 * h / p`, contradicting `p ≥ 31`).
  have hh_le_p : h ≤ p := by
    by_contra hgt_p
    push_neg at hgt_p
    have hhp : (p : ℚ) < (h : ℚ) := by exact_mod_cast hgt_p
    have hρ : (r : ℚ) / (p : ℚ) < 2 * (h : ℚ) / (p : ℚ) := by
      rw [div_lt_div_iff_of_pos_right hp_pos]; linarith
    have hρ_pos : 0 < (r : ℚ) / (p : ℚ) := by positivity
    have hsq : ((r : ℚ) / (p : ℚ)) ^ 2 < (2 * (h : ℚ) / (p : ℚ)) ^ 2 :=
      pow_lt_pow_left₀ hρ hρ_pos.le (by norm_num)
    have h1 : (h : ℚ) ^ 2 < (3001 / 1000 : ℚ) * (6 * (h : ℚ) ^ 2 / (p : ℚ) + 4 * (h : ℚ) ^ 2 / (9 * (p : ℚ) ^ 2)) := by
      have : 3 * (h : ℚ) * ((r : ℚ) / (p : ℚ)) + ((r : ℚ) / (p : ℚ)) ^ 2 / 9 <
          6 * (h : ℚ) ^ 2 / (p : ℚ) + 4 * (h : ℚ) ^ 2 / (9 * (p : ℚ) ^ 2) := by
        have ha : 3 * (h : ℚ) * ((r : ℚ) / (p : ℚ)) < 3 * (h : ℚ) * (2 * (h : ℚ) / (p : ℚ)) :=
          mul_lt_mul_of_pos_left hρ (by linarith)
        have hb : ((r : ℚ) / (p : ℚ)) ^ 2 / 9 < (2 * (h : ℚ) / (p : ℚ)) ^ 2 / 9 := by linarith
        have ha' : 3 * (h : ℚ) * (2 * (h : ℚ) / (p : ℚ)) = 6 * (h : ℚ) ^ 2 / (p : ℚ) := by ring
        have hb' : (2 * (h : ℚ) / (p : ℚ)) ^ 2 / 9 = 4 * (h : ℚ) ^ 2 / (9 * (p : ℚ) ^ 2) := by ring
        linarith
      exact lt_trans hNC_mul (mul_lt_mul_of_pos_left this (by norm_num))
    have hdiv : 1 < (3001 / 1000 : ℚ) * (6 / (p : ℚ) + 4 / (9 * (p : ℚ) ^ 2)) := by
      have hfactor : (3001 / 1000 : ℚ) * (6 * (h : ℚ) ^ 2 / (p : ℚ) + 4 * (h : ℚ) ^ 2 / (9 * (p : ℚ) ^ 2)) =
          (h : ℚ) ^ 2 * ((3001 / 1000 : ℚ) * (6 / (p : ℚ) + 4 / (9 * (p : ℚ) ^ 2))) := by ring
      rw [hfactor] at h1
      nlinarith [sq_pos_of_pos hh_pos]
    have h6 : 6 / (p : ℚ) ≤ 6 / 31 := div_le_div_of_nonneg_left (by norm_num) (by norm_num) hpQ
    have h4 : 4 / (9 * (p : ℚ) ^ 2) ≤ 4 / (9 * 31 ^ 2) :=
      div_le_div_of_nonneg_left (by norm_num) (by norm_num) (by nlinarith)
    linarith
  -- Step B: `h ≤ 18` (since `r / p ≤ 2`).
  have hh_le18 : h ≤ 18 := by
    have hρ2 : (r : ℚ) / (p : ℚ) ≤ 2 := by
      rw [div_le_iff₀ hp_pos]
      have : (h : ℚ) ≤ p := by exact_mod_cast hh_le_p
      linarith
    have hρ_pos : 0 ≤ (r : ℚ) / (p : ℚ) := by positivity
    have hsq : ((r : ℚ) / (p : ℚ)) ^ 2 ≤ 4 := by nlinarith
    have h1 : (h : ℚ) ^ 2 < (3001 / 1000 : ℚ) * (6 * (h : ℚ) + 4 / 9) := by nlinarith
    by_contra h19
    push_neg at h19
    have hh19 : (19 : ℚ) ≤ h := by exact_mod_cast h19
    nlinarith
  -- Step C: `r ∣ h^3 + h^2 + 12` (from `r ∣ K ∣ L(p)` and `p ≡ -h (mod r)`).
  have hr_dvd_L : (r : ℤ) ∣ L p := by
    have hK := lemmaK hp hq hpq hJ
    have hrK : r ∣ (p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12) := by
      have hV0 : V ≠ 0 := by intro h; rw [h] at hN; simp at hN
      have hrad : P2qStructural.rad (p ^ 2 * q + 12) = r * V := by
        unfold P2qStructural.rad
        rw [hN, Nat.primeFactors_mul (pow_ne_zero 2 hr.ne_zero) hV0,
          Nat.primeFactors_pow r (by norm_num), hr.primeFactors]
        have hr_notMem : r ∉ V.primeFactors := fun h =>
          hr.one_lt.ne' (Nat.dvd_one.1 (hcop.gcd_eq_one ▸ Nat.dvd_gcd (dvd_refl r) (Nat.dvd_of_mem_primeFactors h)))
        have hU : ({r} ∪ V.primeFactors : Finset ℕ) = insert r V.primeFactors := by ext a; simp
        rw [hU, Finset.prod_insert hr_notMem, Nat.prod_primeFactors_of_squarefree hVsq]
      rw [hrad, hN]
      have hdiv : r ^ 2 * V / (r * V) = r := by
        have : r ^ 2 * V = (r * V) * r := by ring
        rw [this, Nat.mul_div_cancel_left r (mul_pos hr.pos (Nat.pos_of_ne_zero hV0))]
      rw [hdiv]
    exact (Int.natCast_dvd_natCast.2 hrK).trans hK
  have hr_dvd_fh : r ∣ h ^ 3 + h ^ 2 + 12 := by
    have hp_eq : (p : ℤ) = (r : ℤ) - (h : ℤ) := by omega
    have hL : L p = (r : ℤ) * ((r : ℤ) ^ 2 - 3 * (r : ℤ) * (h : ℤ) + 3 * (h : ℤ) ^ 2 - (r : ℤ) + 2 * (h : ℤ)) -
        ((h : ℤ) ^ 3 + (h : ℤ) ^ 2 + 12) := by
      unfold L; rw [hp_eq]; ring
    have hZ : (r : ℤ) ∣ ((h : ℤ) ^ 3 + (h : ℤ) ^ 2 + 12) := by
      have h1 : (r : ℤ) ∣ (r : ℤ) * ((r : ℤ) ^ 2 - 3 * (r : ℤ) * (h : ℤ) + 3 * (h : ℤ) ^ 2 - (r : ℤ) + 2 * (h : ℤ)) :=
        dvd_mul_right _ _
      have h2 := dvd_sub h1 hr_dvd_L
      rw [hL] at h2
      simpa using h2
    exact_mod_cast hZ
  -- Step D: `h` is even, `2 ≤ h ≤ 18`, `r > 31 + h`, `r.Prime`, `r % 4 = 3`, `r ∣ h^3 + h^2 + 12`.
  -- Check the 9 even values of `h`; none admits a prime divisor `r > 31 + h` with `r % 4 = 3` and `(r - h) % 16 = 15`.
  have hh_even : h % 2 = 0 := by omega
  have hr_gt31 : 31 < r := by omega
  have hh_ge2 : 2 ≤ h := by omega
  interval_cases h
  · -- h = 2: 24
    have := Nat.le_of_dvd (by norm_num) hr_dvd_fh; omega
  · omega
  · -- h = 4: 92 = 4 * 23
    have hle := Nat.le_of_dvd (by norm_num) hr_dvd_fh
    have h1 : r ∣ 4 ∨ r ∣ 23 := hr.dvd_mul.1 (by simpa using hr_dvd_fh)
    rcases h1 with h1 | h1
    · have := Nat.le_of_dvd (by norm_num) h1; omega
    · have := Nat.le_of_dvd (by norm_num) h1; omega
  · omega
  · -- h = 6: 264 = 24 * 11
    have h1 : r ∣ 24 ∨ r ∣ 11 := hr.dvd_mul.1 (by simpa using hr_dvd_fh)
    rcases h1 with h1 | h1
    · have := Nat.le_of_dvd (by norm_num) h1; omega
    · have := Nat.le_of_dvd (by norm_num) h1; omega
  · omega
  · -- h = 8: 588 = 12 * 49
    have h1 : r ∣ 12 ∨ r ∣ 49 := hr.dvd_mul.1 (by simpa using hr_dvd_fh)
    rcases h1 with h1 | h1
    · have := Nat.le_of_dvd (by norm_num) h1; omega
    · have h2 : r ∣ 7 ∨ r ∣ 7 := hr.dvd_mul.1 (by simpa using h1)
      rcases h2 with h2 | h2 <;> (have := Nat.le_of_dvd (by norm_num) h2; omega)
  · omega
  · -- h = 10: 1112 = 8 * 139
    have h1 : r ∣ 8 ∨ r ∣ 139 := hr.dvd_mul.1 (by simpa using hr_dvd_fh)
    rcases h1 with h1 | h1
    · have := Nat.le_of_dvd (by norm_num) h1; omega
    · have hr139 : r = 139 := (Nat.prime_dvd_prime_iff_eq hr (by norm_num : Nat.Prime 139)).1 h1
      omega
  · omega
  · -- h = 12: 1884 = 12 * 157
    have h1 : r ∣ 12 ∨ r ∣ 157 := hr.dvd_mul.1 (by simpa using hr_dvd_fh)
    rcases h1 with h1 | h1
    · have := Nat.le_of_dvd (by norm_num) h1; omega
    · have hr157 : r = 157 := (Nat.prime_dvd_prime_iff_eq hr (by norm_num : Nat.Prime 157)).1 h1
      omega
  · omega
  · -- h = 14: 2952 = 72 * 41
    have h1 : r ∣ 72 ∨ r ∣ 41 := hr.dvd_mul.1 (by simpa using hr_dvd_fh)
    rcases h1 with h1 | h1
    · have := Nat.le_of_dvd (by norm_num) h1; omega
    · have hr41 : r = 41 := (Nat.prime_dvd_prime_iff_eq hr (by norm_num : Nat.Prime 41)).1 h1
      omega
  · omega
  · -- h = 16: 4364 = 4 * 1091
    have h1 : r ∣ 4 ∨ r ∣ 1091 := hr.dvd_mul.1 (by simpa using hr_dvd_fh)
    rcases h1 with h1 | h1
    · have := Nat.le_of_dvd (by norm_num) h1; omega
    · have hr1091 : r = 1091 := (Nat.prime_dvd_prime_iff_eq hr (by norm_num : Nat.Prime 1091)).1 h1
      omega
  · omega
  · -- h = 18: 6168 = 24 * 257
    have h1 : r ∣ 24 ∨ r ∣ 257 := hr.dvd_mul.1 (by simpa using hr_dvd_fh)
    rcases h1 with h1 | h1
    · have := Nat.le_of_dvd (by norm_num) h1; omega
    · have hr257 : r = 257 := (Nat.prime_dvd_prime_iff_eq hr (by norm_num : Nat.Prime 257)).1 h1
      omega

/-- **H3 for every `p ≢ 7 (mod 16)`** (combines `H3_of_mod8_ne7` and `H3_of_mod16_eq15`). -/
theorem H3_of_mod16_ne7 {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (h16 : p % 16 ≠ 7) :
    ¬ ((repPrimes (p ^ 2 * q + 12)).Nonempty ∧ 3 ≤ simpleCount (p ^ 2 * q + 12)) := by
  by_cases h8 : p % 8 = 7
  · exact H3_of_mod16_eq15 hp hq hpq hJ (by omega)
  · exact H3_of_mod8_ne7 hp hq hpq hJ h8


/-! ## Section 5: Cubic repeated-prime obstruction (Theorem F: `N = r^3 V ⇒ 15 ≤ j ∧ 2^{15} ∣ T(p)`) -/

set_option maxHeartbeats 800000 in
/-- **Theorem F (cubic repeated-prime obstruction under H3).**
If `N = p^2 q + 12 = r^3 V` with `r` prime, `V` squarefree, `gcd(r, V) = 1`, and
`3 ≤ ω(V)`, then `15 ≤ ω(V)` and `2^{15} ∣ T(p)`. -/
theorem H3_r3V_twoAdic_ge15_of_r_gt {p q r V : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hr : r.Prime) (hV : Squarefree V) (hcop : Nat.Coprime r V)
    (hV3 : 3 ≤ V.primeFactors.card) (hN : p ^ 2 * q + 12 = r ^ 3 * V) (hr_gt_1e6 : 10 ^ 6 < r) :
    15 ≤ V.primeFactors.card ∧ (2 : ℤ) ^ 15 ∣ T p := by
  obtain ⟨hp5, -, -, -, -⟩ := preamble hp hq hpq hJ
  obtain ⟨-, hgt⟩ := omega4_constraints_of_r_pow_V hp hq hpq hJ hr hcop (by omega) hV3 hN
  have hr3N : r ^ 3 ∣ p ^ 2 * q + 12 := by rw [hN]; exact dvd_mul_right _ _
  have hrN : r ∣ p ^ 2 * q + 12 := (dvd_pow_self r (by norm_num)).trans hr3N
  have hpr : p < r := hgt r hr hrN
  have hr2L : (r : ℤ) ^ 2 ∣ L p := theoremE_v hp hq hpq hJ hr hr3N
  have hr2_lt_p3 : r ^ 2 < p ^ 3 := theoremE_v_lt hp hq hpq hJ hr hr3N
  have hp_gt_1e4 : 10 ^ 4 < p := by
    by_contra hle
    push_neg at hle
    have h1 : p ^ 3 ≤ (10 ^ 4) ^ 3 := Nat.pow_le_pow_left hle 3
    have h2 : (10 ^ 6) ^ 2 < r ^ 2 := Nat.pow_lt_pow_left hr_gt_1e6 (by norm_num)
    omega
  have hNC := H3_mass_budget_r_pow hp hq hpq hJ hr hV hcop (by norm_num : 2 ≤ 3) hV3 hN
  -- Show `15 ≤ V.primeFactors.card` by contradicting `narrow_hensel_strip_empty_nat`.
  have hj15 : 15 ≤ V.primeFactors.card := by
    by_contra hj14
    push_neg at hj14
    have hj_le : (V.primeFactors.card : ℚ) ≤ 14 := by exact_mod_cast (show V.primeFactors.card ≤ 14 by omega)
    set h := r - p
    have hpQ : (10 ^ 4 : ℚ) < p := by exact_mod_cast hp_gt_1e4
    have hrQ : (r : ℚ) = (p : ℚ) + (h : ℚ) := by
      have : r = p + h := by omega
      exact_mod_cast this
    have hp_pos : (0 : ℚ) < p := by linarith
    have hr_pos : (0 : ℚ) < r := by exact_mod_cast hr.pos
    have hh_pos : (0 : ℚ) < h := by exact_mod_cast (show 0 < h by omega)
    set D : ℚ := 1 / (p : ℚ) ^ 3 + 1 / (9 * (p : ℚ) ^ 4)
    have hD_pos : 0 < D := by dsimp only [D]; positivity
    have hD_lt : D < 1 / 10 ^ 11 := by
      dsimp only [D]
      have h1 : (1 : ℚ) / (p : ℚ) ^ 3 < 1 / (10 ^ 4 : ℚ) ^ 3 :=
        one_div_lt_one_div_of_lt (by norm_num) (pow_lt_pow_left₀ hpQ (by norm_num) (by norm_num))
      have h2 : (1 : ℚ) / (9 * (p : ℚ) ^ 4) < 1 / (9 * (10 ^ 4 : ℚ) ^ 4) :=
        one_div_lt_one_div_of_lt (by norm_num)
          (mul_lt_mul_of_pos_left (pow_lt_pow_left₀ hpQ (by norm_num) (by norm_num)) (by norm_num))
      linarith
    have h1D_pos : 0 < 1 - D := by linarith
    -- Drop `- 1 / r^4` to get `(h / (p * r))^2 < 14 * D / (1 - D)`.
    have hNC_simple : (h : ℚ) ^ 2 < 14 * (r : ℚ) ^ 2 * ((p : ℚ) ^ 2 * D) / (1 - D) := by
      have hLHS : ((1 : ℚ) / p - 1 / r) ^ 2 = (h : ℚ) ^ 2 / ((p : ℚ) ^ 2 * (r : ℚ) ^ 2) := by
        have : (1 : ℚ) / p - 1 / r = (h : ℚ) / ((p : ℚ) * (r : ℚ)) := by field_simp; linarith
        rw [this]; ring
      rw [hLHS] at hNC
      have hdrop : (D - 1 / (r : ℚ) ^ (3 + 1)) / (1 - D) < D / (1 - D) := by
        apply div_lt_div_of_pos_right _ h1D_pos
        have : (0 : ℚ) < 1 / (r : ℚ) ^ (3 + 1) := by positivity
        linarith
      have h1 : (h : ℚ) ^ 2 / ((p : ℚ) ^ 2 * (r : ℚ) ^ 2) < 14 * (D / (1 - D)) := by
        calc (h : ℚ) ^ 2 / ((p : ℚ) ^ 2 * (r : ℚ) ^ 2)
            < (V.primeFactors.card : ℚ) * ((D - 1 / (r : ℚ) ^ (3 + 1)) / (1 - D)) := hNC
          _ ≤ 14 * ((D - 1 / (r : ℚ) ^ (3 + 1)) / (1 - D)) :=
              mul_le_mul_of_nonneg_right hj_le (le_of_lt (by
                have : 0 < (h : ℚ) ^ 2 / ((p : ℚ) ^ 2 * (r : ℚ) ^ 2) := by positivity
                have hjpos : (0 : ℚ) < V.primeFactors.card := by
                  exact_mod_cast (show 0 < V.primeFactors.card by omega)
                nlinarith))
          _ < 14 * (D / (1 - D)) := mul_lt_mul_of_pos_left hdrop (by norm_num)
      have h2 := mul_lt_mul_of_pos_left h1 (show (0 : ℚ) < (p : ℚ) ^ 2 * (r : ℚ) ^ 2 by positivity)
      have hL : (p : ℚ) ^ 2 * (r : ℚ) ^ 2 * ((h : ℚ) ^ 2 / ((p : ℚ) ^ 2 * (r : ℚ) ^ 2)) = (h : ℚ) ^ 2 := by
        field_simp
      have hR' : (p : ℚ) ^ 2 * (r : ℚ) ^ 2 * (14 * (D / (1 - D))) =
          14 * (r : ℚ) ^ 2 * ((p : ℚ) ^ 2 * D) / (1 - D) := by ring
      linarith
    have hp2D : (p : ℚ) ^ 2 * D = 1 / (p : ℚ) + 1 / (9 * (p : ℚ) ^ 2) := by
      dsimp only [D]; field_simp
    -- First pass (`p > 10^4`): `h < (4 / 100) * r`, hence `p > 960000`.
    have hh_r1 : (h : ℚ) < (4 / 100 : ℚ) * (r : ℚ) := by
      have hp2D_lt : (p : ℚ) ^ 2 * D < 101 / 10 ^ 6 := by
        rw [hp2D]
        have h1 : 1 / (p : ℚ) < 1 / 10 ^ 4 := one_div_lt_one_div_of_lt (by norm_num) hpQ
        have h2 : 1 / (9 * (p : ℚ) ^ 2) < 1 / (9 * (10 ^ 4 : ℚ) ^ 2) :=
          one_div_lt_one_div_of_lt (by norm_num) (by nlinarith)
        linarith
      have hsq : (h : ℚ) ^ 2 < ((4 / 100 : ℚ) * (r : ℚ)) ^ 2 := by
        have h1 : 14 * (r : ℚ) ^ 2 * ((p : ℚ) ^ 2 * D) / (1 - D) <
            14 * (r : ℚ) ^ 2 * (101 / 10 ^ 6) / (1 - 1 / 10 ^ 11) := by
          have hnum : 14 * (r : ℚ) ^ 2 * ((p : ℚ) ^ 2 * D) < 14 * (r : ℚ) ^ 2 * (101 / 10 ^ 6) := by
            nlinarith [sq_pos_of_pos hr_pos]
          have hden : 1 - 1 / (10 ^ 11 : ℚ) < 1 - D := by linarith
          calc 14 * (r : ℚ) ^ 2 * ((p : ℚ) ^ 2 * D) / (1 - D)
              < 14 * (r : ℚ) ^ 2 * (101 / 10 ^ 6) / (1 - D) :=
                div_lt_div_of_pos_right hnum h1D_pos
            _ < 14 * (r : ℚ) ^ 2 * (101 / 10 ^ 6) / (1 - 1 / 10 ^ 11) :=
                div_lt_div_of_pos_left (by positivity) (by norm_num) hden
        have hcoeff : (14 : ℚ) * (101 / 10 ^ 6) / (1 - 1 / 10 ^ 11) < (4 / 100) ^ 2 := by norm_num
        have h2 : 14 * (r : ℚ) ^ 2 * (101 / 10 ^ 6) / (1 - 1 / 10 ^ 11) < ((4 / 100 : ℚ) * (r : ℚ)) ^ 2 := by
          have hr2 : (0 : ℚ) < (r : ℚ) ^ 2 := sq_pos_of_pos hr_pos
          convert mul_lt_mul_of_pos_right hcoeff hr2 using 1 <;> ring
        exact lt_trans (lt_trans hNC_simple h1) h2
      exact lt_of_pow_lt_pow_left₀ 2 (by positivity) hsq
    have hp_gt_96e4 : (960000 : ℚ) < p := by
      have hr1e6 : (10 ^ 6 : ℚ) < r := by exact_mod_cast hr_gt_1e6
      linarith
    -- Second pass (`p > 960000`): `h < (1 / 200) * r`, so `r < (200 / 199) * p`, hence `h^2 < 15 * p`.
    have hh_r2 : (h : ℚ) < (1 / 200 : ℚ) * (r : ℚ) := by
      have hp2D_lt : (p : ℚ) ^ 2 * D < 1 / 950000 := by
        rw [hp2D]
        have h1 : 1 / (p : ℚ) < 1 / 960000 := one_div_lt_one_div_of_lt (by norm_num) hp_gt_96e4
        have h2 : 1 / (9 * (p : ℚ) ^ 2) < 1 / (9 * 960000 ^ 2) :=
          one_div_lt_one_div_of_lt (by norm_num)
            (mul_lt_mul_of_pos_left (pow_lt_pow_left₀ hp_gt_96e4 (by norm_num) (by norm_num)) (by norm_num))
        linarith
      have hsq : (h : ℚ) ^ 2 < ((1 / 200 : ℚ) * (r : ℚ)) ^ 2 := by
        have h1 : 14 * (r : ℚ) ^ 2 * ((p : ℚ) ^ 2 * D) / (1 - D) <
            14 * (r : ℚ) ^ 2 * (1 / 950000) / (1 - 1 / 10 ^ 11) := by
          have hnum : 14 * (r : ℚ) ^ 2 * ((p : ℚ) ^ 2 * D) < 14 * (r : ℚ) ^ 2 * (1 / 950000) :=
            mul_lt_mul_of_pos_left hp2D_lt (by positivity)
          have hden : 1 - 1 / (10 ^ 11 : ℚ) < 1 - D := by linarith
          calc 14 * (r : ℚ) ^ 2 * ((p : ℚ) ^ 2 * D) / (1 - D)
              < 14 * (r : ℚ) ^ 2 * (1 / 950000) / (1 - D) :=
                div_lt_div_of_pos_right hnum h1D_pos
            _ < 14 * (r : ℚ) ^ 2 * (1 / 950000) / (1 - 1 / 10 ^ 11) :=
                div_lt_div_of_pos_left (by positivity) (by norm_num) hden
        have hcoeff : (14 : ℚ) * (1 / 950000) / (1 - 1 / 10 ^ 11) < (1 / 200) ^ 2 := by norm_num
        have h2 : 14 * (r : ℚ) ^ 2 * (1 / 950000) / (1 - 1 / 10 ^ 11) < ((1 / 200 : ℚ) * (r : ℚ)) ^ 2 := by
          have hr2 : (0 : ℚ) < (r : ℚ) ^ 2 := sq_pos_of_pos hr_pos
          convert mul_lt_mul_of_pos_right hcoeff hr2 using 1 <;> ring
        exact lt_trans (lt_trans hNC_simple h1) h2
      exact lt_of_pow_lt_pow_left₀ 2 (by positivity) hsq
    have hr_le_p : (r : ℚ) < (200 / 199 : ℚ) * (p : ℚ) := by linarith
    have hh2_lt_15p : (h : ℚ) ^ 2 < 15 * (p : ℚ) := by
      have hp2D_p : (p : ℚ) ^ 2 * D < (1000001 / 1000000 : ℚ) / (p : ℚ) := by
        rw [hp2D]
        have h1 : 1 / (9 * (p : ℚ) ^ 2) < (1 / 1000000 : ℚ) / (p : ℚ) := by
          rw [div_lt_div_iff₀ (by positivity) hp_pos]
          nlinarith
        linarith [show (1000001 / 1000000 : ℚ) / (p : ℚ) = 1 / (p : ℚ) + (1 / 1000000 : ℚ) / (p : ℚ) by ring]
      have hr2_lt : (r : ℚ) ^ 2 < (200 / 199 : ℚ) ^ 2 * (p : ℚ) ^ 2 := by
        rw [← mul_pow]
        exact pow_lt_pow_left₀ hr_le_p hr_pos.le (by norm_num)
      have hnum : 14 * (r : ℚ) ^ 2 * ((p : ℚ) ^ 2 * D) <
          14 * ((200 / 199 : ℚ) ^ 2 * (p : ℚ) ^ 2) * ((1000001 / 1000000 : ℚ) / (p : ℚ)) := by
        have h1 : 14 * (r : ℚ) ^ 2 * ((p : ℚ) ^ 2 * D) <
            14 * ((200 / 199 : ℚ) ^ 2 * (p : ℚ) ^ 2) * ((p : ℚ) ^ 2 * D) :=
          mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hr2_lt (by norm_num)) (by positivity)
        have h2 : 14 * ((200 / 199 : ℚ) ^ 2 * (p : ℚ) ^ 2) * ((p : ℚ) ^ 2 * D) <
            14 * ((200 / 199 : ℚ) ^ 2 * (p : ℚ) ^ 2) * ((1000001 / 1000000 : ℚ) / (p : ℚ)) :=
          mul_lt_mul_of_pos_left hp2D_p (by positivity)
        linarith
      have hsimp : 14 * ((200 / 199 : ℚ) ^ 2 * (p : ℚ) ^ 2) * ((1000001 / 1000000 : ℚ) / (p : ℚ)) =
          (14 * (200 / 199 : ℚ) ^ 2 * (1000001 / 1000000 : ℚ)) * (p : ℚ) := by
        field_simp
      rw [hsimp] at hnum
      have h1 : 14 * (r : ℚ) ^ 2 * ((p : ℚ) ^ 2 * D) / (1 - D) <
          (14 * (200 / 199 : ℚ) ^ 2 * (1000001 / 1000000 : ℚ)) * (p : ℚ) / (1 - 1 / 10 ^ 11) := by
        have hden : 1 - 1 / (10 ^ 11 : ℚ) < 1 - D := by linarith
        calc 14 * (r : ℚ) ^ 2 * ((p : ℚ) ^ 2 * D) / (1 - D)
            < (14 * (200 / 199 : ℚ) ^ 2 * (1000001 / 1000000 : ℚ)) * (p : ℚ) / (1 - D) :=
              div_lt_div_of_pos_right hnum h1D_pos
          _ < (14 * (200 / 199 : ℚ) ^ 2 * (1000001 / 1000000 : ℚ)) * (p : ℚ) / (1 - 1 / 10 ^ 11) :=
              div_lt_div_of_pos_left (by positivity) (by norm_num) hden
      have hconst : (14 * (200 / 199 : ℚ) ^ 2 * (1000001 / 1000000 : ℚ)) / (1 - 1 / 10 ^ 11) < 15 := by
        norm_num
      have h2 : (14 * (200 / 199 : ℚ) ^ 2 * (1000001 / 1000000 : ℚ)) * (p : ℚ) / (1 - 1 / 10 ^ 11) < 15 * (p : ℚ) := by
        have : (14 * (200 / 199 : ℚ) ^ 2 * (1000001 / 1000000 : ℚ)) * (p : ℚ) / (1 - 1 / 10 ^ 11) =
            ((14 * (200 / 199 : ℚ) ^ 2 * (1000001 / 1000000 : ℚ)) / (1 - 1 / 10 ^ 11)) * (p : ℚ) := by ring
        rw [this]
        exact mul_lt_mul_of_pos_right hconst hp_pos
      linarith
    have hh2_nat : (r - p) ^ 2 < 15 * p := by exact_mod_cast hh2_lt_15p
    exact HenselRunge.narrow_hensel_strip_empty_nat hr_gt_1e6 hpr hh2_nat hr2L
  -- Deduce `(2 : ℤ) ^ 15 ∣ T p` via `H3_twoAdic_sharp`.
  have hN0 : p ^ 2 * q + 12 ≠ 0 := by omega
  have hV0 : V ≠ 0 := by rintro rfl; simp at hN
  have hR : (repPrimes (p ^ 2 * q + 12)).Nonempty := by
    refine ⟨r, Finset.mem_filter.2 ⟨Nat.mem_primeFactors.2 ⟨hr, hrN, hN0⟩, ?_⟩⟩
    have := (hr.pow_dvd_iff_le_factorization hN0).1 hr3N
    omega
  have hj_eq : V.primeFactors.card ≤ simpleCount (p ^ 2 * q + 12) := by
    unfold simpleCount
    apply Finset.card_le_card
    intro s hs
    have hs_prime := Nat.prime_of_mem_primeFactors hs
    have hsr : s ≠ r := by
      rintro rfl
      exact hr.one_lt.ne' (Nat.dvd_one.1 (hcop.gcd_eq_one ▸ Nat.dvd_gcd (dvd_refl s) (Nat.dvd_of_mem_primeFactors hs)))
    have hsN : s ∈ (p ^ 2 * q + 12).primeFactors :=
      Nat.mem_primeFactors.2 ⟨hs_prime, by rw [hN]; exact (Nat.dvd_of_mem_primeFactors hs).trans (dvd_mul_left _ _), hN0⟩
    refine Finset.mem_filter.2 ⟨hsN, ?_⟩
    rw [hN, Nat.factorization_mul (pow_ne_zero 3 hr.ne_zero) hV0, Finsupp.add_apply,
      hr.factorization_pow, Finsupp.single_eq_of_ne hsr, zero_add]
    have hpos := hs_prime.factorization_pos_of_dvd hV0 (Nat.dvd_of_mem_primeFactors hs)
    have hle1 : V.factorization s ≤ 1 := by
      by_contra h2
      push_neg at h2
      have hsq : s * s ∣ V := by
        rw [← pow_two]
        exact (pow_dvd_pow s h2).trans (Nat.ordProj_dvd V s)
      exact hs_prime.ne_one (Nat.isUnit_iff.1 (hV s hsq))
    omega
  have hdvd := H3_twoAdic_sharp hp hq hpq hJ hR
  exact ⟨hj15, (pow_dvd_pow (2 : ℤ) (le_trans hj15 hj_eq)).trans hdvd⟩

end P2qJumps
