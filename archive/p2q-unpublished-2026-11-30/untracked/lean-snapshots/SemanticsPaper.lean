/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/
import Mathlib.Tactic
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import P2qJumps.Main
import P2qJumps.Preamble
import P2qJumps.ClosedShapes

/-!
# Truth Gate: one lock per numbered statement of the paper

PAPER_PATH: paper/p2q-jumps-v1.4.tex

Every theorem, proposition, lemma, corollary and conjecture environment of
`paper/p2q-jumps-v1.4.tex` has a lock here, except Theorems L and L2, which are locked in
`Semantics.lean` and `Semantics2.lean`. For the environment with label `X` (written with `_`
for `:` and `-`):

* `paper_claim_X` is an independent Lean transcription of the environment's text. Its doc comment
  names the label and records `ENV_SHA256`, the sha256 of the environment body in the paper.
  It is written with `φ`, `σ 1`, explicit primes and natural-number or integer arithmetic as in
  the paper, and does not mention `formal_claim_X`, `Jumps`, or the Lean declarations that prove it.
* `formal_claim_X` is the statement of those Lean declarations, in their native form.
* `intended_correspondence_X : formal_claim_X ↔ paper_claim_X` is proved by real reasoning
  (unfolding `Jumps`, casts between `ℕ` and `ℤ`, reordering hypotheses), not by `rfl`.
* `paper_theorem_X : paper_claim_X` is `intended_correspondence_X.mp formal_claim_X_holds`.
  A conjecture has no `paper_theorem_X`: it is stated, not proved.

`scripts/verify-lock-paper.py` fails if any environment of the paper has no lock, if an
environment body no longer matches its recorded sha256, or if a block hash differs from
`truth-gate-paper.lock.json`. The transcriptions were written by Grok Bot on 23 November 2026;
the lock file records whether the author has reviewed them.
-/

namespace P2qJumps.SemanticsPaper
open Nat ArithmeticFunction
open scoped ArithmeticFunction.sigma

/-! ## lem:A-values -/

/-- `lem:A-values` (Values of φ and σ).
ENV_SHA256: lem:A-values -/
def paper_claim_lem_A_values : Prop :=
  (∀ p q : ℕ, p.Prime → q.Prime → p ≠ q →
      φ (p ^ 2 * q) = p * (p - 1) * (q - 1) ∧ σ 1 (p ^ 2 * q) = (p ^ 2 + p + 1) * (q + 1)) ∧
  (∀ r s t : ℕ, r.Prime → s.Prime → t.Prime → r ≠ s → r ≠ t → s ≠ t →
      φ (r ^ 2 * s * t) = r * (r - 1) * (s - 1) * (t - 1) ∧
      σ 1 (r ^ 2 * s * t) = (r ^ 2 + r + 1) * (s + 1) * (t + 1)) ∧
  (∀ r s : ℕ, r.Prime → s.Prime → r ≠ s →
      φ (r ^ 3 * s) = r ^ 2 * (r - 1) * (s - 1) ∧
      σ 1 (r ^ 3 * s) = (r ^ 3 + r ^ 2 + r + 1) * (s + 1))

def formal_claim_lem_A_values : Prop :=
  (∀ {p q : ℕ}, p.Prime → q.Prime → p ≠ q →
    (φ (p ^ 2 * q) : ℤ) = p * (p - 1) * (q - 1) ∧
      (σ 1 (p ^ 2 * q) : ℤ) = (p ^ 2 + p + 1) * (q + 1)) ∧
  (∀ {r s t : ℕ}, r.Prime → s.Prime → t.Prime → r ≠ s → r ≠ t → s ≠ t →
    (φ (r ^ 2 * s * t) : ℤ) = r * (r - 1) * (s - 1) * (t - 1) ∧
      (σ 1 (r ^ 2 * s * t) : ℤ) = (r ^ 2 + r + 1) * (s + 1) * (t + 1)) ∧
  (∀ {r s : ℕ}, r.Prime → s.Prime → r ≠ s →
    (φ (r ^ 3 * s) : ℤ) = r ^ 2 * (r - 1) * (s - 1) ∧
      (σ 1 (r ^ 3 * s) : ℤ) = (r ^ 3 + r ^ 2 + r + 1) * (s + 1))

theorem formal_claim_lem_A_values_holds : formal_claim_lem_A_values :=
  ⟨fun hp hq hpq => totient_sigma_p2q hp hq hpq,
   fun hr hs ht hrs hrt hst => totient_sigma_r2st hr hs ht hrs hrt hst,
   fun hr hs hrs => totient_sigma_r3s hr hs hrs⟩

theorem intended_correspondence_lem_A_values :
    formal_claim_lem_A_values ↔ paper_claim_lem_A_values := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun p q hp hq hpq => ?_, fun r s t hr hs ht hrs hrt hst => ?_,
      fun r s hr hs hrs => ?_⟩
    · obtain ⟨a, b⟩ := h1 hp hq hpq
      have := hp.one_le; have := hq.one_le
      constructor
      · exact_mod_cast (by push_cast [Nat.cast_sub ‹1 ≤ p›, Nat.cast_sub ‹1 ≤ q›]; exact a :
          ((φ (p ^ 2 * q) : ℕ) : ℤ) = ((p * (p - 1) * (q - 1) : ℕ) : ℤ))
      · exact_mod_cast b
    · obtain ⟨a, b⟩ := h2 hr hs ht hrs hrt hst
      have := hr.one_le; have := hs.one_le; have := ht.one_le
      constructor
      · exact_mod_cast (by
          push_cast [Nat.cast_sub ‹1 ≤ r›, Nat.cast_sub ‹1 ≤ s›, Nat.cast_sub ‹1 ≤ t›]; exact a :
          ((φ (r ^ 2 * s * t) : ℕ) : ℤ) = ((r * (r - 1) * (s - 1) * (t - 1) : ℕ) : ℤ))
      · exact_mod_cast b
    · obtain ⟨a, b⟩ := h3 hr hs hrs
      have := hr.one_le; have := hs.one_le
      constructor
      · exact_mod_cast (by push_cast [Nat.cast_sub ‹1 ≤ r›, Nat.cast_sub ‹1 ≤ s›]; exact a :
          ((φ (r ^ 3 * s) : ℕ) : ℤ) = ((r ^ 2 * (r - 1) * (s - 1) : ℕ) : ℤ))
      · exact_mod_cast b
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun {p q} hp hq hpq => ?_, fun {r s t} hr hs ht hrs hrt hst => ?_,
      fun {r s} hr hs hrs => ?_⟩
    · obtain ⟨a, b⟩ := h1 p q hp hq hpq
      have := hp.one_le; have := hq.one_le
      refine ⟨?_, by exact_mod_cast b⟩
      rw [a]; push_cast [Nat.cast_sub ‹1 ≤ p›, Nat.cast_sub ‹1 ≤ q›]; ring
    · obtain ⟨a, b⟩ := h2 r s t hr hs ht hrs hrt hst
      have := hr.one_le; have := hs.one_le; have := ht.one_le
      refine ⟨?_, by exact_mod_cast b⟩
      rw [a]; push_cast [Nat.cast_sub ‹1 ≤ r›, Nat.cast_sub ‹1 ≤ s›, Nat.cast_sub ‹1 ≤ t›]; ring
    · obtain ⟨a, b⟩ := h3 r s hr hs hrs
      have := hr.one_le; have := hs.one_le
      refine ⟨?_, by exact_mod_cast b⟩
      rw [a]; push_cast [Nat.cast_sub ‹1 ≤ r›, Nat.cast_sub ‹1 ≤ s›]; ring

theorem paper_theorem_lem_A_values : paper_claim_lem_A_values :=
  intended_correspondence_lem_A_values.mp formal_claim_lem_A_values_holds


/-! ## lem:A-jumps -/

/-- `lem:A-jumps` (The jumps as integer identities). Under the jumps, with `p ≠ q` primes,
`φ(N) = p(p-1)(q-1) + 12` and `σ(N) = (p²+p+1)(q+1) + 12`, `N = p²q + 12`.
ENV_SHA256: lem:A-jumps -/
def paper_claim_lem_A_jumps : Prop :=
  ∀ p q : ℕ, p.Prime → q.Prime → p ≠ q →
    φ (p ^ 2 * q + 12) = φ (p ^ 2 * q) + 12 → σ 1 (p ^ 2 * q + 12) = σ 1 (p ^ 2 * q) + 12 →
    φ (p ^ 2 * q + 12) = p * (p - 1) * (q - 1) + 12 ∧
      σ 1 (p ^ 2 * q + 12) = (p ^ 2 + p + 1) * (q + 1) + 12

def formal_claim_lem_A_jumps : Prop :=
  ∀ {p q : ℕ}, p.Prime → q.Prime → p ≠ q → Jumps (p ^ 2 * q) →
    (φ (p ^ 2 * q + 12) : ℤ) = p * (p - 1) * (q - 1) + 12 ∧
      (σ 1 (p ^ 2 * q + 12) : ℤ) = (p ^ 2 + p + 1) * (q + 1) + 12

theorem formal_claim_lem_A_jumps_holds : formal_claim_lem_A_jumps :=
  fun hp hq hpq hJ => jumps_p2q_int hp hq hpq hJ

theorem intended_correspondence_lem_A_jumps :
    formal_claim_lem_A_jumps ↔ paper_claim_lem_A_jumps := by
  constructor
  · intro h p q hp hq hpq h1 h2
    obtain ⟨a, b⟩ := h hp hq hpq ⟨h1, h2⟩
    have := hp.one_le; have := hq.one_le
    refine ⟨?_, by exact_mod_cast b⟩
    have : ((φ (p ^ 2 * q + 12) : ℕ) : ℤ) = ((p * (p - 1) * (q - 1) + 12 : ℕ) : ℤ) := by
      push_cast [Nat.cast_sub ‹1 ≤ p›, Nat.cast_sub ‹1 ≤ q›]; exact a
    exact_mod_cast this
  · intro h p q hp hq hpq hJ
    obtain ⟨a, b⟩ := h p q hp hq hpq hJ.1 hJ.2
    have := hp.one_le; have := hq.one_le
    refine ⟨?_, by exact_mod_cast b⟩
    rw [a]; push_cast [Nat.cast_sub ‹1 ≤ p›, Nat.cast_sub ‹1 ≤ q›]; ring

theorem paper_theorem_lem_A_jumps : paper_claim_lem_A_jumps :=
  intended_correspondence_lem_A_jumps.mp formal_claim_lem_A_jumps_holds

/-! ## lem:A-p5 -/

/-- `lem:A-p5`. For primes `p ≠ q`: if `N = p²q + 12` is divisible neither by 2 nor by 3,
then `p ≥ 5` and `p ∤ N`.
ENV_SHA256: lem:A-p5 -/
def paper_claim_lem_A_p5 : Prop :=
  ∀ p q : ℕ, p.Prime → q.Prime → p ≠ q →
    ¬ 2 ∣ p ^ 2 * q + 12 → ¬ 3 ∣ p ^ 2 * q + 12 → 5 ≤ p ∧ ¬ p ∣ p ^ 2 * q + 12

def formal_claim_lem_A_p5 : Prop :=
  ∀ {p q N : ℕ}, p.Prime → q.Prime → p ≠ q → p ^ 2 * q + 12 = N → ¬ 2 ∣ N → ¬ 3 ∣ N →
    5 ≤ p ∧ ¬ p ∣ N

theorem formal_claim_lem_A_p5_holds : formal_claim_lem_A_p5 :=
  fun hp _ _ hN h2 h3 => p_ge_five_of_dvd hp hN h2 h3

theorem intended_correspondence_lem_A_p5 : formal_claim_lem_A_p5 ↔ paper_claim_lem_A_p5 := by
  constructor
  · intro h p q hp hq hpq h2 h3
    exact h hp hq hpq rfl h2 h3
  · intro h p q N hp hq hpq hN h2 h3
    subst hN
    exact h p q hp hq hpq h2 h3

theorem paper_theorem_lem_A_p5 : paper_claim_lem_A_p5 :=
  intended_correspondence_lem_A_p5.mp formal_claim_lem_A_p5_holds

/-! ## lem:A-coprime6 -/

/-- `lem:A-coprime6`. A prime `r ≥ 5` is divisible by neither 2 nor 3. Consequently, for primes
`p ≠ q`, if `N = p²q + 12` equals `r²st` or `r³s` with all displayed primes `≥ 5`, then `2 ∤ N`,
`3 ∤ N`, `p ≥ 5` and `p ∤ N`.
ENV_SHA256: lem:A-coprime6 -/
def paper_claim_lem_A_coprime6 : Prop :=
  (∀ r : ℕ, r.Prime → 5 ≤ r → ¬ 2 ∣ r ∧ ¬ 3 ∣ r) ∧
  (∀ p q r s t : ℕ, p.Prime → q.Prime → p ≠ q → r.Prime → s.Prime → t.Prime →
    5 ≤ r → 5 ≤ s → 5 ≤ t → p ^ 2 * q + 12 = r ^ 2 * s * t →
    ¬ 2 ∣ p ^ 2 * q + 12 ∧ ¬ 3 ∣ p ^ 2 * q + 12 ∧ 5 ≤ p ∧ ¬ p ∣ p ^ 2 * q + 12) ∧
  (∀ p q r s : ℕ, p.Prime → q.Prime → p ≠ q → r.Prime → s.Prime →
    5 ≤ r → 5 ≤ s → p ^ 2 * q + 12 = r ^ 3 * s →
    ¬ 2 ∣ p ^ 2 * q + 12 ∧ ¬ 3 ∣ p ^ 2 * q + 12 ∧ 5 ≤ p ∧ ¬ p ∣ p ^ 2 * q + 12)

/-- Formal side: `prime_ge_five_not_dvd` and `p_ge_five_of_dvd`, with the consequence for the
two shapes stated through "a prime `d ∈ {2, 3}` dividing `N` divides one of its prime factors". -/
def formal_claim_lem_A_coprime6 : Prop :=
  (∀ {r : ℕ}, r.Prime → 5 ≤ r → ∀ d : ℕ, d = 2 ∨ d = 3 → ¬ d ∣ r) ∧
  (∀ {p q r s t N : ℕ}, p.Prime → q.Prime → p ≠ q → r.Prime → s.Prime → t.Prime →
    5 ≤ r → 5 ≤ s → 5 ≤ t → p ^ 2 * q + 12 = N → N = r ^ 2 * s * t →
    (∀ d : ℕ, d = 2 ∨ d = 3 → ¬ d ∣ N) ∧ 5 ≤ p ∧ ¬ p ∣ N) ∧
  (∀ {p q r s N : ℕ}, p.Prime → q.Prime → p ≠ q → r.Prime → s.Prime →
    5 ≤ r → 5 ≤ s → p ^ 2 * q + 12 = N → N = r ^ 3 * s →
    (∀ d : ℕ, d = 2 ∨ d = 3 → ¬ d ∣ N) ∧ 5 ≤ p ∧ ¬ p ∣ N)

lemma not_dvd_of_prime_factors {d : ℕ} (hd : d.Prime) {N : ℕ} (l : List ℕ)
    (hN : N = l.prod) (hl : ∀ x ∈ l, ¬ d ∣ x) : ¬ d ∣ N := by
  subst hN
  induction l with
  | nil => simpa using hd.one_lt.ne'
  | cons a l ih =>
    rw [List.prod_cons]
    intro h
    rcases (Nat.Prime.dvd_mul hd).1 h with h | h
    · exact hl a (by simp) h
    · exact ih (fun x hx => hl x (by simp [hx])) h

theorem formal_claim_lem_A_coprime6_holds : formal_claim_lem_A_coprime6 := by
  refine ⟨fun hr h5 d hd => prime_ge_five_not_dvd hr h5 d hd, ?_, ?_⟩
  · intro p q r s t N hp _ _ hr hs ht hr5 hs5 ht5 hpN hN
    have hd : ∀ d : ℕ, d = 2 ∨ d = 3 → ¬ d ∣ N := by
      intro d hd'
      have hdp : d.Prime := by rcases hd' with rfl | rfl <;> norm_num
      refine not_dvd_of_prime_factors hdp [r, r, s, t] (by rw [hN]; simp; ring) ?_
      intro x hx
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl
      · exact prime_ge_five_not_dvd hr hr5 d hd'
      · exact prime_ge_five_not_dvd hr hr5 d hd'
      · exact prime_ge_five_not_dvd hs hs5 d hd'
      · exact prime_ge_five_not_dvd ht ht5 d hd'
    exact ⟨hd, p_ge_five_of_dvd hp hpN (hd 2 (Or.inl rfl)) (hd 3 (Or.inr rfl))⟩
  · intro p q r s N hp _ _ hr hs hr5 hs5 hpN hN
    have hd : ∀ d : ℕ, d = 2 ∨ d = 3 → ¬ d ∣ N := by
      intro d hd'
      have hdp : d.Prime := by rcases hd' with rfl | rfl <;> norm_num
      refine not_dvd_of_prime_factors hdp [r, r, r, s] (by rw [hN]; simp; ring) ?_
      intro x hx
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl
      · exact prime_ge_five_not_dvd hr hr5 d hd'
      · exact prime_ge_five_not_dvd hr hr5 d hd'
      · exact prime_ge_five_not_dvd hr hr5 d hd'
      · exact prime_ge_five_not_dvd hs hs5 d hd'
    exact ⟨hd, p_ge_five_of_dvd hp hpN (hd 2 (Or.inl rfl)) (hd 3 (Or.inr rfl))⟩

theorem intended_correspondence_lem_A_coprime6 :
    formal_claim_lem_A_coprime6 ↔ paper_claim_lem_A_coprime6 := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun r hr h5 => ⟨h1 hr h5 2 (Or.inl rfl), h1 hr h5 3 (Or.inr rfl)⟩, ?_, ?_⟩
    · intro p q r s t hp hq hpq hr hs ht hr5 hs5 ht5 hN
      obtain ⟨hd, h5, hpN⟩ := h2 hp hq hpq hr hs ht hr5 hs5 ht5 rfl hN
      exact ⟨hd 2 (Or.inl rfl), hd 3 (Or.inr rfl), h5, hpN⟩
    · intro p q r s hp hq hpq hr hs hr5 hs5 hN
      obtain ⟨hd, h5, hpN⟩ := h3 hp hq hpq hr hs hr5 hs5 rfl hN
      exact ⟨hd 2 (Or.inl rfl), hd 3 (Or.inr rfl), h5, hpN⟩
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun {r} hr h5 d hd => ?_, ?_, ?_⟩
    · rcases hd with rfl | rfl
      · exact (h1 r hr h5).1
      · exact (h1 r hr h5).2
    · intro p q r s t N hp hq hpq hr hs ht hr5 hs5 ht5 hpN hN
      subst hpN
      obtain ⟨a, b, c, e⟩ := h2 p q r s t hp hq hpq hr hs ht hr5 hs5 ht5 hN
      exact ⟨fun d hd => by rcases hd with rfl | rfl <;> assumption, c, e⟩
    · intro p q r s N hp hq hpq hr hs hr5 hs5 hpN hN
      subst hpN
      obtain ⟨a, b, c, e⟩ := h3 p q r s hp hq hpq hr hs hr5 hs5 hN
      exact ⟨fun d hd => by rcases hd with rfl | rfl <;> assumption, c, e⟩

theorem paper_theorem_lem_A_coprime6 : paper_claim_lem_A_coprime6 :=
  intended_correspondence_lem_A_coprime6.mp formal_claim_lem_A_coprime6_holds

/-! ## lem:A-totdiv -/

/-- `lem:A-totdiv`. If a prime `r` divides `m`, then `φ(m) + m/r ≤ m` (`m/r` is floor division).
ENV_SHA256: lem:A-totdiv -/
def paper_claim_lem_A_totdiv : Prop :=
  ∀ r m : ℕ, r.Prime → r ∣ m → φ m + m / r ≤ m

def formal_claim_lem_A_totdiv : Prop :=
  ∀ {m r : ℕ}, r.Prime → r ∣ m → φ m + m / r ≤ m

theorem formal_claim_lem_A_totdiv_holds : formal_claim_lem_A_totdiv :=
  fun hr hrm => totient_add_div_le hr hrm

theorem intended_correspondence_lem_A_totdiv :
    formal_claim_lem_A_totdiv ↔ paper_claim_lem_A_totdiv := by
  constructor
  · intro h r m hr hrm
    exact h hr hrm
  · intro h m r hr hrm
    exact h r m hr hrm

theorem paper_theorem_lem_A_totdiv : paper_claim_lem_A_totdiv :=
  intended_correspondence_lem_A_totdiv.mp formal_claim_lem_A_totdiv_holds

/-! ## lem:A-compA -/

/-- `lem:A-compA`. Let `m > 1` be composite with `m ≤ φ(m) + d`, and let `r` be the least prime
factor of `m`. Then `r² ≤ m` and `m < r(d+1)`.
ENV_SHA256: lem:A-compA -/
def paper_claim_lem_A_compA : Prop :=
  ∀ m d r : ℕ, 1 < m → ¬ m.Prime → m ≤ φ m + d →
    r.Prime → r ∣ m → (∀ r' : ℕ, r'.Prime → r' ∣ m → r ≤ r') →
    r ^ 2 ≤ m ∧ m < r * (d + 1)

def formal_claim_lem_A_compA : Prop :=
  ∀ {m d : ℕ}, 1 < m → ¬ m.Prime → m ≤ φ m + d →
    m.minFac * m.minFac ≤ m ∧ m < m.minFac * (d + 1)

theorem formal_claim_lem_A_compA_holds : formal_claim_lem_A_compA :=
  fun hm hnp hA => composite_small_A hm hnp hA

/-- The least prime factor in the paper's sense is `Nat.minFac`. -/
lemma least_prime_factor_eq_minFac {m r : ℕ} (hm : 1 < m) (hr : r.Prime) (hrm : r ∣ m)
    (hmin : ∀ r' : ℕ, r'.Prime → r' ∣ m → r ≤ r') : r = m.minFac := by
  have hmf : m.minFac.Prime := Nat.minFac_prime (by omega)
  exact le_antisymm (hmin _ hmf (Nat.minFac_dvd m)) (Nat.minFac_le_of_dvd hr.two_le hrm)

theorem intended_correspondence_lem_A_compA :
    formal_claim_lem_A_compA ↔ paper_claim_lem_A_compA := by
  constructor
  · intro h m d r hm hnp hA hr hrm hmin
    obtain ⟨a, b⟩ := h hm hnp hA
    rw [least_prime_factor_eq_minFac hm hr hrm hmin, pow_two]
    exact ⟨a, b⟩
  · intro h m d hm hnp hA
    have hmf : m.minFac.Prime := Nat.minFac_prime (by omega)
    obtain ⟨a, b⟩ := h m d m.minFac hm hnp hA hmf (Nat.minFac_dvd m)
      (fun r' hr' hr'm => Nat.minFac_le_of_dvd hr'.two_le hr'm)
    rw [pow_two] at a
    exact ⟨a, b⟩

theorem paper_theorem_lem_A_compA : paper_claim_lem_A_compA :=
  intended_correspondence_lem_A_compA.mp formal_claim_lem_A_compA_holds

/-! ## prop:A-preamble -/

/-- `prop:A-preamble`. For primes `p ≠ q` satisfying the jumps: `p ≥ 5`, `q ≥ 5`, `N` is odd,
`N` is not a square, and `gcd(N, 6pq) = 1`.
ENV_SHA256: prop:A-preamble -/
def paper_claim_prop_A_preamble : Prop :=
  ∀ p q : ℕ, p.Prime → q.Prime → p ≠ q →
    φ (p ^ 2 * q + 12) = φ (p ^ 2 * q) + 12 → σ 1 (p ^ 2 * q + 12) = σ 1 (p ^ 2 * q) + 12 →
    5 ≤ p ∧ 5 ≤ q ∧ (p ^ 2 * q + 12) % 2 = 1 ∧ (¬ ∃ m : ℕ, p ^ 2 * q + 12 = m ^ 2) ∧
      Nat.gcd (p ^ 2 * q + 12) (6 * p * q) = 1

def formal_claim_prop_A_preamble : Prop :=
  ∀ {p q : ℕ}, p.Prime → q.Prime → p ≠ q → Jumps (p ^ 2 * q) →
    5 ≤ p ∧ 5 ≤ q ∧ Odd (p ^ 2 * q + 12) ∧ ¬ IsSquare (p ^ 2 * q + 12) ∧
      Nat.Coprime (p ^ 2 * q + 12) (6 * p * q)

theorem formal_claim_prop_A_preamble_holds : formal_claim_prop_A_preamble :=
  fun hp hq hpq hJ => preamble hp hq hpq hJ

theorem intended_correspondence_prop_A_preamble :
    formal_claim_prop_A_preamble ↔ paper_claim_prop_A_preamble := by
  constructor
  · intro h p q hp hq hpq h1 h2
    obtain ⟨a, b, c, d, e⟩ := h hp hq hpq ⟨h1, h2⟩
    refine ⟨a, b, Nat.odd_iff.mp c, ?_, e⟩
    rintro ⟨m, hm⟩
    exact d ⟨m, by rw [hm, pow_two]⟩
  · intro h p q hp hq hpq hJ
    obtain ⟨a, b, c, d, e⟩ := h p q hp hq hpq hJ.1 hJ.2
    refine ⟨a, b, Nat.odd_iff.mpr c, ?_, e⟩
    rintro ⟨m, hm⟩
    exact d ⟨m, by rw [hm, pow_two]⟩

theorem paper_theorem_prop_A_preamble : paper_claim_prop_A_preamble :=
  intended_correspondence_prop_A_preamble.mp formal_claim_prop_A_preamble_holds

/-! ## prop:A-notprime -/

/-- `prop:A-notprime`. For primes `p ≠ q` satisfying the jumps, `N = p²q + 12` is not prime.
ENV_SHA256: prop:A-notprime -/
def paper_claim_prop_A_notprime : Prop :=
  ∀ p q : ℕ, p.Prime → q.Prime → p ≠ q →
    φ (p ^ 2 * q + 12) = φ (p ^ 2 * q) + 12 → σ 1 (p ^ 2 * q + 12) = σ 1 (p ^ 2 * q) + 12 →
    ¬ (p ^ 2 * q + 12).Prime

def formal_claim_prop_A_notprime : Prop :=
  ∀ {p q : ℕ}, p.Prime → q.Prime → p ≠ q → Jumps (p ^ 2 * q) → ¬ (p ^ 2 * q + 12).Prime

theorem formal_claim_prop_A_notprime_holds : formal_claim_prop_A_notprime :=
  fun hp hq hpq hJ => N_not_prime hp hq hpq hJ

theorem intended_correspondence_prop_A_notprime :
    formal_claim_prop_A_notprime ↔ paper_claim_prop_A_notprime := by
  constructor
  · intro h p q hp hq hpq h1 h2
    exact h hp hq hpq ⟨h1, h2⟩
  · intro h p q hp hq hpq hJ
    exact h p q hp hq hpq hJ.1 hJ.2

theorem paper_theorem_prop_A_notprime : paper_claim_prop_A_notprime :=
  intended_correspondence_prop_A_notprime.mp formal_claim_prop_A_notprime_holds

/-! ## prop:A-rs -/

/-- `prop:A-rs`. For primes `p ≠ q` satisfying the jumps, `N ≠ rs` for distinct primes `r, s`.
ENV_SHA256: prop:A-rs -/
def paper_claim_prop_A_rs : Prop :=
  ∀ p q : ℕ, p.Prime → q.Prime → p ≠ q →
    φ (p ^ 2 * q + 12) = φ (p ^ 2 * q) + 12 → σ 1 (p ^ 2 * q + 12) = σ 1 (p ^ 2 * q) + 12 →
    ∀ r s : ℕ, r.Prime → s.Prime → r ≠ s → p ^ 2 * q + 12 ≠ r * s

def formal_claim_prop_A_rs : Prop :=
  ∀ {p q r s : ℕ}, p.Prime → q.Prime → r.Prime → s.Prime → p ≠ q → r ≠ s →
    Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r * s

theorem formal_claim_prop_A_rs_holds : formal_claim_prop_A_rs :=
  fun hp hq hr hs hpq hrs hJ => N_ne_rs hp hq hr hs hpq hrs hJ

theorem intended_correspondence_prop_A_rs : formal_claim_prop_A_rs ↔ paper_claim_prop_A_rs := by
  constructor
  · intro h p q hp hq hpq h1 h2 r s hr hs hrs
    exact h hp hq hr hs hpq hrs ⟨h1, h2⟩
  · intro h p q r s hp hq hr hs hpq hrs hJ
    exact h p q hp hq hpq hJ.1 hJ.2 r s hr hs hrs

theorem paper_theorem_prop_A_rs : paper_claim_prop_A_rs :=
  intended_correspondence_prop_A_rs.mp formal_claim_prop_A_rs_holds

/-! ## prop:A-rst -/

/-- `prop:A-rst` (Theorem 28). For primes `p ≠ q` satisfying the jumps, `N ≠ rst` for pairwise
distinct primes `r, s, t` (no lower bound on `r, s, t`).
ENV_SHA256: prop:A-rst -/
def paper_claim_prop_A_rst : Prop :=
  ∀ p q : ℕ, p.Prime → q.Prime → p ≠ q →
    φ (p ^ 2 * q + 12) = φ (p ^ 2 * q) + 12 → σ 1 (p ^ 2 * q + 12) = σ 1 (p ^ 2 * q) + 12 →
    ∀ r s t : ℕ, r.Prime → s.Prime → t.Prime → r ≠ s → r ≠ t → s ≠ t →
      p ^ 2 * q + 12 ≠ r * s * t

def formal_claim_prop_A_rst : Prop := Theorem28

theorem formal_claim_prop_A_rst_holds : formal_claim_prop_A_rst := theorem28_holds

theorem intended_correspondence_prop_A_rst :
    formal_claim_prop_A_rst ↔ paper_claim_prop_A_rst := by
  constructor
  · intro h p q hp hq hpq h1 h2 r s t hr hs ht hrs hrt hst
    exact h p q r s t hp hq hr hs ht hpq hrs hrt hst ⟨h1, h2⟩
  · intro h p q r s t hp hq hr hs ht hpq hrs hrt hst hJ
    exact h p q hp hq hpq hJ.1 hJ.2 r s t hr hs ht hrs hrt hst

theorem paper_theorem_prop_A_rst : paper_claim_prop_A_rst :=
  intended_correspondence_prop_A_rst.mp formal_claim_prop_A_rst_holds

end P2qJumps.SemanticsPaper

#print axioms P2qJumps.SemanticsPaper.intended_correspondence_lem_A_values
#print axioms P2qJumps.SemanticsPaper.paper_theorem_lem_A_values
#print axioms P2qJumps.SemanticsPaper.intended_correspondence_lem_A_jumps
#print axioms P2qJumps.SemanticsPaper.paper_theorem_lem_A_jumps
#print axioms P2qJumps.SemanticsPaper.intended_correspondence_lem_A_p5
#print axioms P2qJumps.SemanticsPaper.paper_theorem_lem_A_p5
#print axioms P2qJumps.SemanticsPaper.intended_correspondence_lem_A_coprime6
#print axioms P2qJumps.SemanticsPaper.paper_theorem_lem_A_coprime6
#print axioms P2qJumps.SemanticsPaper.intended_correspondence_lem_A_totdiv
#print axioms P2qJumps.SemanticsPaper.paper_theorem_lem_A_totdiv
#print axioms P2qJumps.SemanticsPaper.intended_correspondence_lem_A_compA
#print axioms P2qJumps.SemanticsPaper.paper_theorem_lem_A_compA
#print axioms P2qJumps.SemanticsPaper.intended_correspondence_prop_A_preamble
#print axioms P2qJumps.SemanticsPaper.paper_theorem_prop_A_preamble
#print axioms P2qJumps.SemanticsPaper.intended_correspondence_prop_A_notprime
#print axioms P2qJumps.SemanticsPaper.paper_theorem_prop_A_notprime
#print axioms P2qJumps.SemanticsPaper.intended_correspondence_prop_A_rs
#print axioms P2qJumps.SemanticsPaper.paper_theorem_prop_A_rs
#print axioms P2qJumps.SemanticsPaper.intended_correspondence_prop_A_rst
#print axioms P2qJumps.SemanticsPaper.paper_theorem_prop_A_rst
