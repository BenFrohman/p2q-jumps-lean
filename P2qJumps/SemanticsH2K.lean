/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.Tactic
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import P2qJumps.H2K
import P2qJumps.Omega4Q

/-!
# Truth Gate: semantics lock for H2 with `p < 10^6`, Proposition C and `ω(N) ≥ 4` with `q ≤ 10^6`

**STATUS: APPROVED.** `paper_claim_h2k` below was approved by the author (Benjamin Stanley
Frohman) in chat on 2026-12-02 at 03:12 CT ("If it's correct then approve it"); see `approval`
in `truth-gate-H2K.lock.json`.

* `paper_claim_h2k` is an independent transcription of three statements of
  `paper/zenodo-1.6.0-p2q-jumps-v1.5.tex`. It is written with `φ`, `σ`, `ω`, "a prime `r` with `r ^ 2 ∣ N`"
  for `R(N) ≠ ∅`, and "the prime factors `r` of `N` with `¬ r ^ 2 ∣ N`" for `j(N)`. It does not
  mention `Jumps`, `repPrimes`, `simpleCount`, or any declaration used by the formal proofs.
* `formal_claim_h2k` is the conjunction of `h2_p_lt_1e6`, `propC_p_lt_1e6` and
  `omega4_q_le_1e6` in their native form.
* `intended_correspondence_h2k : formal_claim_h2k ↔ paper_claim_h2k` is proved with the lemmas
  `repPrimes_nonempty_iff`, `simpleCount_eq_card` and `omega_eq_card_primeFactors` below and with
  `preamble` (both jumps force `p ≥ 5`, for the range `5 ≤ p` of Proposition C); not by `rfl`.
* The public theorem `theorem_h2k` is obtained through `intended_correspondence_h2k.mp`.
* The locks for Theorems L and L2 and for Part A are unchanged.
-/

namespace P2qJumps.SemanticsH2K

open Nat ArithmeticFunction
open scoped ArithmeticFunction.sigma ArithmeticFunction.omega

/-- `R(N) ≠ ∅` in the paper's words: some prime `r` has `r ^ 2 ∣ N`. -/
lemma repPrimes_nonempty_iff {N : ℕ} (hN : N ≠ 0) :
    (repPrimes N).Nonempty ↔ ∃ r : ℕ, r.Prime ∧ r ^ 2 ∣ N := by
  constructor
  · rintro ⟨r, hr⟩
    simp only [repPrimes, Finset.mem_filter, Nat.mem_primeFactors] at hr
    exact ⟨r, hr.1.1, (hr.1.1.pow_dvd_iff_le_factorization hN).2 hr.2⟩
  · rintro ⟨r, hr, h2⟩
    refine ⟨r, ?_⟩
    simp only [repPrimes, Finset.mem_filter, Nat.mem_primeFactors]
    exact ⟨⟨hr, (dvd_pow_self r two_ne_zero).trans h2, hN⟩,
      (hr.pow_dvd_iff_le_factorization hN).1 h2⟩

/-- `j(N)` in the paper's words: the number of prime factors `r` of `N` with `¬ r ^ 2 ∣ N`
(exponent exactly `1`). -/
lemma simpleCount_eq_card {N : ℕ} (hN : N ≠ 0) :
    simpleCount N = (N.primeFactors.filter (fun r => ¬ r ^ 2 ∣ N)).card := by
  have hf : N.primeFactors.filter (fun r => N.factorization r = 1) =
      N.primeFactors.filter (fun r => ¬ r ^ 2 ∣ N) := by
    apply Finset.filter_congr
    intro r hr
    have hrp : r.Prime := Nat.prime_of_mem_primeFactors hr
    have h1 : 0 < N.factorization r :=
      hrp.factorization_pos_of_dvd hN (Nat.dvd_of_mem_primeFactors hr)
    rw [hrp.pow_dvd_iff_le_factorization hN]
    omega
  calc simpleCount N = (N.primeFactors.filter (fun r => N.factorization r = 1)).card := rfl
    _ = (N.primeFactors.filter (fun r => ¬ r ^ 2 ∣ N)).card := congrArg Finset.card hf

/-- `ω(N)` is the number of distinct prime factors of `N`. -/
lemma omega_eq_card_primeFactors (N : ℕ) : ω N = N.primeFactors.card := by
  show ω N = N.primeFactorsList.toFinset.card
  rw [cardDistinctFactors_apply, List.card_toFinset]

/-- **Paper claim H2K (approved 2026-12-02, `truth-gate-H2K.lock.json`).**

Source: `paper/zenodo-1.6.0-p2q-jumps-v1.5.tex`
(sha256 `13569c54659bcafcabb1fc2124aa53105b543c0f98de8931a41cd57ed5970afb`).
Verbatim quotes (LaTeX source):

Setting (Section "Lean-certified reductions (v1.4)"):
> for \(n=p^2q\) with distinct primes \(p,q\).

Definitions of `R` and `j` (Section on the corrected classification, Part A):
> For \(N>1\) let \(R(N)\) be the set of primes \(r\) with \(r^2\mid N\) (\texttt{repPrimes}) and \(j(N)\) the number of primes of exponent exactly~\(1\) (\texttt{simpleCount}).

(i) H2 for `p < 10^6` (Proposition "Corrected residual equivalence", prop:implies-corrected):
> Conjecture~\ref{conj:vanish} holds if and only if H1, H2 and H3 all hold, where these quantify over distinct primes \(p,q\) with both jumps~\eqref{eq:jumps}:
> \item[\textbf{H2.}] There is no solution with \(R\neq\emptyset\), \(j\in\{1,2\}\), and \(N\) not of the form \(r^as\) (\(a\ge 2\)). By Proposition~\ref{prop:C}, the case \(p<10^6\) is empty \DATAHTWO.

(ii) Proposition C (prop:C), its enumeration statement:
> Fix a prime \(p\ge 5\). Under~\eqref{eq:jumps} with \(R\neq\emptyset\) and \(j\in\{1,2\}\), every candidate arises from a divisor \(K\mid L(p)\) with \(K>1\) and \(\gcd(K,6p)=1\).
> An independently reproduced exact enumeration finds no solution for any prime \(5\le p<10^6\). \DATAHTWO

(iii) `ω(N) ≥ 4` with `q ≤ 10^6` (Section "Status", item "Four or more distinct prime factors"):
> so by Theorem~\ref{thm:A-omega4} there is no solution with \(\omega(N)\ge 4\) and \(q\le 10^6\) \DATAOMEGAFOUR;

Here `N = p ^ 2 * q + 12`, and `r^a s` is read with distinct primes `r, s`, as in Theorem L2 (vi).
Only the enumeration conclusion of Proposition C is transcribed; its structural clauses are
locked separately (`paper_claim_propC_K`, Part A).
-/
def paper_claim_h2k : Prop :=
  -- (i) H2 for p < 10^6
  (∀ p q : ℕ, p.Prime → q.Prime → p ≠ q →
    φ (p ^ 2 * q + 12) = φ (p ^ 2 * q) + 12 →
    σ 1 (p ^ 2 * q + 12) = σ 1 (p ^ 2 * q) + 12 →
    p < 10 ^ 6 →
    ¬ ((∃ r : ℕ, r.Prime ∧ r ^ 2 ∣ p ^ 2 * q + 12) ∧
      (((p ^ 2 * q + 12).primeFactors.filter (fun r => ¬ r ^ 2 ∣ p ^ 2 * q + 12)).card = 1 ∨
        ((p ^ 2 * q + 12).primeFactors.filter (fun r => ¬ r ^ 2 ∣ p ^ 2 * q + 12)).card = 2) ∧
      ¬ ∃ r s a : ℕ, r.Prime ∧ s.Prime ∧ r ≠ s ∧ 2 ≤ a ∧ p ^ 2 * q + 12 = r ^ a * s)) ∧
  -- (ii) Proposition C, enumeration: no solution for primes 5 ≤ p < 10^6
  (∀ p q : ℕ, p.Prime → q.Prime → p ≠ q →
    φ (p ^ 2 * q + 12) = φ (p ^ 2 * q) + 12 →
    σ 1 (p ^ 2 * q + 12) = σ 1 (p ^ 2 * q) + 12 →
    5 ≤ p → p < 10 ^ 6 →
    ¬ ((∃ r : ℕ, r.Prime ∧ r ^ 2 ∣ p ^ 2 * q + 12) ∧
      (((p ^ 2 * q + 12).primeFactors.filter (fun r => ¬ r ^ 2 ∣ p ^ 2 * q + 12)).card = 1 ∨
        ((p ^ 2 * q + 12).primeFactors.filter (fun r => ¬ r ^ 2 ∣ p ^ 2 * q + 12)).card = 2))) ∧
  -- (iii) no solution with ω(N) ≥ 4 and q ≤ 10^6
  (∀ p q : ℕ, p.Prime → q.Prime → p ≠ q →
    φ (p ^ 2 * q + 12) = φ (p ^ 2 * q) + 12 →
    σ 1 (p ^ 2 * q + 12) = σ 1 (p ^ 2 * q) + 12 →
    q ≤ 10 ^ 6 →
    ¬ 4 ≤ ω (p ^ 2 * q + 12))

/-- **Formal claim H2K**: `h2_p_lt_1e6`, `propC_p_lt_1e6`, `omega4_q_le_1e6` in native form. -/
def formal_claim_h2k : Prop :=
  (∀ p q : ℕ, p.Prime → q.Prime → p ≠ q → Jumps (p ^ 2 * q) → p < 10 ^ 6 →
    ¬ ((repPrimes (p ^ 2 * q + 12)).Nonempty ∧
      (simpleCount (p ^ 2 * q + 12) = 1 ∨ simpleCount (p ^ 2 * q + 12) = 2) ∧
      ¬ ∃ r s a : ℕ, r.Prime ∧ s.Prime ∧ r ≠ s ∧ 2 ≤ a ∧ p ^ 2 * q + 12 = r ^ a * s)) ∧
  (∀ p q : ℕ, p.Prime → q.Prime → p ≠ q → Jumps (p ^ 2 * q) → p < 10 ^ 6 →
    ¬ ((repPrimes (p ^ 2 * q + 12)).Nonempty ∧
      (simpleCount (p ^ 2 * q + 12) = 1 ∨ simpleCount (p ^ 2 * q + 12) = 2))) ∧
  (∀ p q : ℕ, p.Prime → q.Prime → p ≠ q → Jumps (p ^ 2 * q) → q ≤ 10 ^ 6 →
    (p ^ 2 * q + 12).primeFactors.card < 4)

/-- The formal claim holds. -/
theorem formal_claim_h2k_holds : formal_claim_h2k :=
  ⟨fun _ _ hp hq hpq hJ hp6 => h2_p_lt_1e6 hp hq hpq hJ hp6,
   fun _ _ hp hq hpq hJ hp6 => propC_p_lt_1e6 hp hq hpq hJ hp6,
   fun _ _ hp hq hpq hJ hq6 => omega4_q_le_1e6 hp hq hpq hJ hq6⟩

/-- **Intended correspondence H2K.** The formal claim (stated with `Jumps`, `repPrimes`,
`simpleCount` and `primeFactors.card < 4`, and without the bound `5 ≤ p`) is equivalent to the
paper claim (stated with `φ`, `σ`, `r ^ 2 ∣ N`, the count of prime factors `r` with
`¬ r ^ 2 ∣ N`, `ω`, and the range `5 ≤ p < 10 ^ 6` of Proposition C). -/
theorem intended_correspondence_h2k : formal_claim_h2k ↔ paper_claim_h2k := by
  have hN : ∀ p q : ℕ, p ^ 2 * q + 12 ≠ 0 := fun _ _ => by omega
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun p q hp hq hpq hφ hσ hp6 => ?_, fun p q hp hq hpq hφ hσ _ hp6 => ?_,
      fun p q hp hq hpq hφ hσ hq6 => ?_⟩
    · have hJ : Jumps (p ^ 2 * q) := ⟨hφ, hσ⟩
      rw [← repPrimes_nonempty_iff (hN p q), ← simpleCount_eq_card (hN p q)]
      exact h1 p q hp hq hpq hJ hp6
    · have hJ : Jumps (p ^ 2 * q) := ⟨hφ, hσ⟩
      rw [← repPrimes_nonempty_iff (hN p q), ← simpleCount_eq_card (hN p q)]
      exact h2 p q hp hq hpq hJ hp6
    · have hJ : Jumps (p ^ 2 * q) := ⟨hφ, hσ⟩
      have hc := h3 p q hp hq hpq hJ hq6
      rw [omega_eq_card_primeFactors]
      omega
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun p q hp hq hpq hJ hp6 => ?_, fun p q hp hq hpq hJ hp6 => ?_,
      fun p q hp hq hpq hJ hq6 => ?_⟩
    · rw [repPrimes_nonempty_iff (hN p q), simpleCount_eq_card (hN p q)]
      exact h1 p q hp hq hpq hJ.1 hJ.2 hp6
    · obtain ⟨hp5, -, -, -, -⟩ := preamble hp hq hpq hJ
      rw [repPrimes_nonempty_iff (hN p q), simpleCount_eq_card (hN p q)]
      exact h2 p q hp hq hpq hJ.1 hJ.2 hp5 hp6
    · have hc := h3 p q hp hq hpq hJ.1 hJ.2 hq6
      rw [omega_eq_card_primeFactors] at hc
      omega

/-- **H2 for `p < 10^6`, Proposition C (enumeration) and `ω(N) ≥ 4` with `q ≤ 10^6`**,
obtained from the formal proofs through the semantics lock. -/
theorem theorem_h2k : paper_claim_h2k := intended_correspondence_h2k.mp formal_claim_h2k_holds

end P2qJumps.SemanticsH2K
