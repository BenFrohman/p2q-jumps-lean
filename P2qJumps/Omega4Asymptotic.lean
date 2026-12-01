/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import P2qJumps.H1
import P2qJumps.TheoremE
import P2qJumps.Omega4
import P2qJumps.Hensel
import P2qJumps.Cert.Strip
import P2qJumps.HenselStripRunge

/-!
# P2qJumps.Omega4Asymptotic

Squarefree `N = p^2 q + 12` with `ω(N) ≥ 4`.

* **Proved (existing route).** `omega4_sqfree_empty`: under both jumps, `N` is not squarefree
  with `ω(N) ≥ 4`. This is `H1_holds` (Corollary F1 gives `p = 7` and `7 ≤ ω(N) ≤ 9`, and the
  `p = 7` descent excludes those).
* **Not formalized.** The author's alternative route (a `k`-independent bound on the symmetric
  quantity `Q₂` of the prime factors, two Finset pairing helpers, and the polynomial
  contradiction `(p - 1)^2 < 3 k p`) has no Lean source in this repository and is not proved
  here. The declarations `sqfree_symm_poly_bounds` and `omega4_sqfree_poly_contradiction` are
  deliberately not defined. `SqfreeSymmPolyBounds` below states the asserted inequality as a
  `Prop`; it holds only vacuously (from `omega4_sqfree_empty`), which says nothing about the
  polynomial route.
-/

namespace P2qJumps

open Nat ArithmeticFunction
open scoped ArithmeticFunction.sigma

/-- **Squarefree `ω(N) ≥ 4` is empty** (this is `H1_holds`). -/
theorem omega4_sqfree_empty {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) :
    ¬ (Squarefree (p ^ 2 * q + 12) ∧ 4 ≤ (p ^ 2 * q + 12).primeFactors.card) :=
  H1_holds p q hp hq hpq hJ

/-- The author's asserted inequality for the squarefree case, as a `Prop`: under both jumps, if
`N` is squarefree with `k = ω(N) ≥ 4`, then `(p - 1)^2 < 3 k p`. Its intended proof (the `Q₂`
bound and two Finset pairing helpers) is not in this repository. -/
def SqfreeSymmPolyBounds : Prop :=
  ∀ p q : ℕ, p.Prime → q.Prime → p ≠ q → Jumps (p ^ 2 * q) →
    Squarefree (p ^ 2 * q + 12) → 4 ≤ (p ^ 2 * q + 12).primeFactors.card →
    (p - 1) ^ 2 < 3 * (p ^ 2 * q + 12).primeFactors.card * p

/-- `SqfreeSymmPolyBounds` holds only vacuously, because its hypotheses are never met
(`omega4_sqfree_empty`). Not a proof of the author's polynomial route. -/
theorem sqfreeSymmPolyBounds_vacuous : SqfreeSymmPolyBounds :=
  fun p q hp hq hpq hJ hsq hk => absurd ⟨hsq, hk⟩ (omega4_sqfree_empty hp hq hpq hJ)

/-! ## The shape `N = r^3 V` (v1.5): reduction to the square-free core

For `N = r^3 V` with `gcd(r, V) = 1`, the `r`-factors split off multiplicatively
(`r3V_core_equations`), and the cubic lock gives `r^2 ∣ L(p)` (`r3V_cubic_lock`). The cases
`ω(V) ∈ {1, 2}` are already empty (`r3s_empty`, `r3st_empty`, via `theorem_E_single_rep`).
The author's transfer of the `E₁² − 2E₂ = Q₂` identity to `V` and the resulting polynomial
contradiction `(p - 1)^2 < C m p` are **not formalized**; the remaining case `ω(V) ≥ 3` is
recorded as the named open hypothesis `R3VSqfreeCoreEmpty`. The shape is therefore
*reduced to the square-free core analysis*, not closed. -/

/-- **`r`-cancellation for `N = r^3 V`.** With `gcd(r, V) = 1`, under both jumps,
`r^2 (r - 1) φ(V) = φ(p^2 q) + 12` and `(r^3 + r^2 + r + 1) σ(V) = σ(p^2 q) + 12`. -/
theorem r3V_core_equations {p q r V : ℕ} (hr : r.Prime) (hrV : Nat.Coprime r V)
    (hJ : Jumps (p ^ 2 * q)) (hN : p ^ 2 * q + 12 = r ^ 3 * V) :
    r ^ 2 * (r - 1) * φ V = φ (p ^ 2 * q) + 12 ∧
      (r ^ 3 + r ^ 2 + r + 1) * σ 1 V = σ 1 (p ^ 2 * q) + 12 := by
  have c : (r ^ 3).Coprime V := Nat.Coprime.pow_left 3 hrV
  obtain ⟨h1, h2⟩ := hJ
  rw [hN] at h1 h2
  constructor
  · rw [← h1, Nat.totient_mul c, Nat.totient_prime_pow hr (by norm_num)]
  · rw [← h2, isMultiplicative_sigma.map_mul_of_coprime c, sigma_one_prime_cube hr]

/-- **Cubic lock for `N = r^3 V`**: `r^2 ∣ L(p) = p^3 - p^2 - 12` (`cubic_lock_of_r3_dvd`). -/
theorem r3V_cubic_lock {p q r V : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hr : r.Prime) (hN : p ^ 2 * q + 12 = r ^ 3 * V) :
    (r : ℤ) ^ 2 ∣ (p : ℤ) ^ 3 - p ^ 2 - 12 :=
  cubic_lock_of_r3_dvd hp hq hpq hJ hr (hN ▸ dvd_mul_right _ _)

/-- **Open hypothesis (not proved).** The square-free core case of `N = r^3 V`:
no solution with `V` squarefree, `gcd(r, V) = 1` and `ω(V) ≥ 3`. The author's intended proof
(the `Q₂` transfer and the polynomial bound `(p - 1)^2 < C m p`) is not in this repository. -/
def R3VSqfreeCoreEmpty : Prop :=
  ∀ p q r V : ℕ, p.Prime → q.Prime → p ≠ q → Jumps (p ^ 2 * q) → r.Prime →
    Squarefree V → Nat.Coprime r V → 3 ≤ V.primeFactors.card → p ^ 2 * q + 12 ≠ r ^ 3 * V

/-- **Conditional.** If the square-free core case holds, then `N ≠ r^3 V` for every squarefree
`V ≠ 1` coprime to `r` (the cases `ω(V) ∈ {1,2}` are proved via `theorem_E_single_rep`). -/
theorem r3V_empty_of_core (hcore : R3VSqfreeCoreEmpty) {p q r V : ℕ} (hp : p.Prime)
    (hq : q.Prime) (hpq : p ≠ q) (hJ : Jumps (p ^ 2 * q)) (hr : r.Prime) (hV : Squarefree V)
    (hrV : Nat.Coprime r V) (h1 : 1 ≤ V.primeFactors.card) :
    p ^ 2 * q + 12 ≠ r ^ 3 * V := by
  by_cases h3 : 3 ≤ V.primeFactors.card
  · exact hcore p q r V hp hq hpq hJ hr hV hrV h3
  · exact theorem_E_single_rep hp hq hpq hJ hr hV hrV (by norm_num) h1 (by omega)

/-! ## Finset pairing helpers (v1.5)

For a finite set `S` and `f : ℕ → ℝ` (in the application `f r = 1/r` over the prime factors of
the square-free core), `E₁ = ∑ f`, `E₂ = ½ ∑_{a ≠ b} f a f b`, `Q₂ = ∑ f²`. Both helpers are proved
for every `f`, in particular `f = fun r => (r : ℝ)⁻¹`. -/

/-- `E₁(S) = ∑_{a ∈ S} f a`. -/
noncomputable def symE1 (f : ℕ → ℝ) (S : Finset ℕ) : ℝ := ∑ a ∈ S, f a
/-- `E₂(S) = ½ ∑_{a ≠ b} f a f b` (sum over ordered pairs of distinct elements). -/
noncomputable def symE2 (f : ℕ → ℝ) (S : Finset ℕ) : ℝ := (∑ x ∈ S.offDiag, f x.1 * f x.2) / 2
/-- `Q₂(S) = ∑_{a ∈ S} (f a)^2`. -/
noncomputable def symQ2 (f : ℕ → ℝ) (S : Finset ℕ) : ℝ := ∑ a ∈ S, f a ^ 2

/-- **Pairing helper 1 (the `Q₂` identity).** `E₁² − 2E₂ = Q₂`. -/
theorem symE1_sq_sub_two_symE2 (f : ℕ → ℝ) (S : Finset ℕ) :
    symE1 f S ^ 2 - 2 * symE2 f S = symQ2 f S := by
  unfold symE1 symE2 symQ2
  have h : (∑ a ∈ S, f a) ^ 2 = ∑ x ∈ S ×ˢ S, f x.1 * f x.2 := by
    rw [sq, Finset.sum_mul_sum, Finset.sum_product]
  have hd : ∑ x ∈ S ×ˢ S, f x.1 * f x.2 =
      ∑ x ∈ S.diag, f x.1 * f x.2 + ∑ x ∈ S.offDiag, f x.1 * f x.2 := by
    rw [← Finset.sum_union (Finset.disjoint_diag_offDiag S), Finset.diag_union_offDiag]
  have hdiag : ∑ x ∈ S.diag, f x.1 * f x.2 = ∑ a ∈ S, f a ^ 2 := by
    rw [Finset.diag, Finset.sum_filter, Finset.sum_product]
    simp [sq]
  rw [h, hd, hdiag]; ring

/-- **Pairing helper 2.** For `f ≥ 0` on `S`, `E₂ ≤ E₁²`. -/
theorem symE2_le_symE1_sq (f : ℕ → ℝ) (S : Finset ℕ) (hf : ∀ a ∈ S, 0 ≤ f a) :
    symE2 f S ≤ symE1 f S ^ 2 := by
  have hQ : 0 ≤ symQ2 f S := Finset.sum_nonneg fun a _ => sq_nonneg (f a)
  have hE2 : 0 ≤ symE2 f S := by
    unfold symE2
    exact div_nonneg (Finset.sum_nonneg fun x hx => by
      obtain ⟨h1, h2, -⟩ := Finset.mem_offDiag.1 hx
      exact mul_nonneg (hf _ h1) (hf _ h2)) (by norm_num)
  have := symE1_sq_sub_two_symE2 f S
  linarith

/-- The two helpers at `f r = 1/r` (`prod_inv_distrib`-free form; `f ≥ 0` since `r ≥ 0`). -/
theorem sqfree_symm_pairing (S : Finset ℕ) :
    symE1 (fun r => (r : ℝ)⁻¹) S ^ 2 - 2 * symE2 (fun r => (r : ℝ)⁻¹) S =
        symQ2 (fun r => (r : ℝ)⁻¹) S ∧
      symE2 (fun r => (r : ℝ)⁻¹) S ≤ symE1 (fun r => (r : ℝ)⁻¹) S ^ 2 :=
  ⟨symE1_sq_sub_two_symE2 _ S,
    symE2_le_symE1_sq _ S fun a _ => inv_nonneg.2 (Nat.cast_nonneg a)⟩

/-! ## v1.5 completions (30 Nov 2026, evening)

1. `finset_sum_pairs_bounds` bundles the two pairing helpers; `sqfreeSymmPolyBounds_holds`
   records that `SqfreeSymmPolyBounds` is a theorem with no hypothesis (its proof goes through
   `omega4_sqfree_empty`, i.e. the `p = 7` descent `H1_holds`, not through the `Q₂` polynomial
   route, which remains unformalized).
2. `r3V_core_strip_bound`: for `N = r^3 V`, `V` squarefree, `gcd(r, V) = 1`, `ω(V) ≥ 3`, the
   existing certificates `omega4_constraints`, `Cert.strip_le_10000` and `hensel_r_le_1e6`
   force `p < r`, `r^2 ∣ L(p)`, `10^4 < p` and `10^6 < r`.
3. `R3VHenselStrip` is the remaining narrow strip (a statement about `p, r` only, with no `q` or
   `V`); it is **not** covered by the certificates and stays a named open hypothesis.
   `r3VSqfreeCoreEmpty_of_strip : R3VHenselStrip → R3VSqfreeCoreEmpty`. -/

/-- The two Finset pairing bounds together, for any `f ≥ 0` on `S`:
`E₁² − 2E₂ = Q₂` and `E₂ ≤ E₁²`. -/
theorem finset_sum_pairs_bounds (f : ℕ → ℝ) (S : Finset ℕ) (hf : ∀ a ∈ S, 0 ≤ f a) :
    symE1 f S ^ 2 - 2 * symE2 f S = symQ2 f S ∧ symE2 f S ≤ symE1 f S ^ 2 :=
  ⟨symE1_sq_sub_two_symE2 f S, symE2_le_symE1_sq f S hf⟩

/-- `SqfreeSymmPolyBounds` holds unconditionally (via `omega4_sqfree_empty`). -/
theorem sqfreeSymmPolyBounds_holds : SqfreeSymmPolyBounds := sqfreeSymmPolyBounds_vacuous

/-- **Strip bound for `N = r^3 V`, `ω(V) ≥ 3`.** Under both jumps:
`p < r`, `r^2 ∣ L(p)`, `10^4 < p` and `10^6 < r`. -/
theorem r3V_core_strip_bound {p q r V : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hr : r.Prime) (hrV : Nat.Coprime r V)
    (h3 : 3 ≤ V.primeFactors.card) (hN : p ^ 2 * q + 12 = r ^ 3 * V) :
    p < r ∧ (r : ℤ) ^ 2 ∣ Lpoly p ∧ 10000 < p ∧ 10 ^ 6 < r := by
  obtain ⟨hp5, -, -, -, -⟩ := preamble hp hq hpq hJ
  obtain ⟨a, b, c, ha, hb, hc, hab, hac, hbc⟩ := Finset.two_lt_card_iff.1 (by omega : 2 < V.primeFactors.card)
  have hV0 : V ≠ 0 := by rintro rfl; simp at ha
  have mem : ∀ x ∈ V.primeFactors, x.Prime ∧ x ∣ p ^ 2 * q + 12 ∧ x ≠ r := by
    intro x hx
    obtain ⟨hxp, hxV, -⟩ := Nat.mem_primeFactors.1 hx
    refine ⟨hxp, hN ▸ dvd_mul_of_dvd_right hxV _, ?_⟩
    rintro rfl
    exact hxp.one_lt.ne' (Nat.Coprime.eq_one_of_dvd hrV hxV)
  obtain ⟨pa, da, ra⟩ := mem a ha
  obtain ⟨pb, db, rb⟩ := mem b hb
  obtain ⟨pc, dc, rc⟩ := mem c hc
  have drN : r ∣ p ^ 2 * q + 12 := hN ▸ dvd_mul_of_dvd_left (dvd_pow_self r (by norm_num)) _
  obtain ⟨-, hall⟩ := omega4_constraints hp hq hpq hJ hr pa pb pc (Ne.symm ra) (Ne.symm rb)
    (Ne.symm rc) hab hac hbc drN da db dc
  have hpr : p < r := hall r hr drN
  have hL : (r : ℤ) ^ 2 ∣ Lpoly p := by
    simpa [Lpoly] using r3V_cubic_lock hp hq hpq hJ hr hN
  refine ⟨hpr, hL, ?_, ?_⟩
  · by_contra hle
    exact Cert.strip_le_10000 hp hp5 (by omega) r hr hpr hL
  · by_contra hle
    exact hensel_r_le_1e6 hp hr hp5 hpr (not_lt.mp hle) hL

/-- **Finite-range emptiness of `N = r^3 V` (`ω(V) ≥ 3`).** If `p ≤ 10^4` or `r ≤ 10^6`, there is
no solution (certificates `Cert.strip_le_10000`, `hensel_r_le_1e6`, via `r3V_core_strip_bound`). -/
theorem r3V_finite_range_empty {p q r V : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hr : r.Prime) (hrV : Nat.Coprime r V)
    (h3 : 3 ≤ V.primeFactors.card) (hrange : p ≤ 10000 ∨ r ≤ 10 ^ 6) :
    p ^ 2 * q + 12 ≠ r ^ 3 * V := by
  intro hN
  obtain ⟨-, -, hp4, hr6⟩ := r3V_core_strip_bound hp hq hpq hJ hr hrV h3 hN
  rcases hrange with h | h
  · exact absurd hp4 (not_lt.mpr h)
  · exact absurd hr6 (not_lt.mpr h)

/-- **Open hypothesis (not proved; not covered by the certificates).** The Hensel strip:
no primes `10^4 < p < r` with `10^6 < r` and `r^2 ∣ L(p) = p^3 − p^2 − 12`. -/
def R3VHenselStrip : Prop :=
  ∀ p r : ℕ, p.Prime → r.Prime → 10000 < p → p < r → 10 ^ 6 < r → ¬ ((r : ℤ) ^ 2 ∣ Lpoly p)

/-- **Open hypothesis (not proved).** The *wide* part of the Hensel strip: as `R3VHenselStrip`,
but only for `15 p ≤ (r - p)^2`. The narrow part `(r - p)^2 < 15 p` is proved unconditionally in
`HenselRunge.narrow_hensel_strip_empty_nat` (Runge squeeze, kernel-checked). -/
def R3VHenselStripWide : Prop :=
  ∀ p r : ℕ, p.Prime → r.Prime → 10000 < p → p < r → 10 ^ 6 < r → 15 * p ≤ (r - p) ^ 2 →
    ¬ ((r : ℤ) ^ 2 ∣ Lpoly p)

/-- **Reduction to the wide strip.** The narrow part of the Hensel strip is closed unconditionally
(`narrow_hensel_strip_empty_nat`), so `R3VHenselStrip` follows from its wide part alone. -/
theorem r3VHenselStrip_of_wide (h : R3VHenselStripWide) : R3VHenselStrip := by
  intro p r hp hr hp4 hpr hr6
  rcases lt_or_ge ((r - p) ^ 2) (15 * p) with hs | hs
  · exact HenselRunge.narrow_hensel_strip_empty_nat hr6 hpr hs
  · exact h p r hp hr hp4 hpr hr6 hs

/-- **Conditional on the wide strip only.** `R3VSqfreeCoreEmpty` follows from `R3VHenselStripWide`. -/
theorem r3VSqfreeCoreEmpty_of_wide (h : R3VHenselStripWide) : R3VSqfreeCoreEmpty :=
  r3VSqfreeCoreEmpty_of_strip (r3VHenselStrip_of_wide h)

/-- **Reduction.** The Hensel strip implies the square-free core case of `N = r^3 V`. -/
theorem r3VSqfreeCoreEmpty_of_strip (h : R3VHenselStrip) : R3VSqfreeCoreEmpty := by
  intro p q r V hp hq hpq hJ hr _hV hrV h3 hN
  obtain ⟨hpr, hL, hp4, hr6⟩ := r3V_core_strip_bound hp hq hpq hJ hr hrV h3 hN
  exact h p r hp hr hp4 hpr hr6 hL

/-- **Conditional on the strip only.** `N ≠ r^3 V` for every squarefree `V ≠ 1` coprime to `r`. -/
theorem r3V_empty_of_strip (h : R3VHenselStrip) {p q r V : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hpq : p ≠ q) (hJ : Jumps (p ^ 2 * q)) (hr : r.Prime) (hV : Squarefree V)
    (hrV : Nat.Coprime r V) (h1 : 1 ≤ V.primeFactors.card) : p ^ 2 * q + 12 ≠ r ^ 3 * V :=
  r3V_empty_of_core (r3VSqfreeCoreEmpty_of_strip h) hp hq hpq hJ hr hV hrV h1

end P2qJumps
