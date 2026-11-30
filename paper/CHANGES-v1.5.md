# Changes in v1.5 (draft), 30 Nov 2026 (Texas)

Title: *Further constraints on totient and divisor-sum jumps of length 12, the form n=p²q (v1.5 draft)*.

Reserved DOI: 10.5281/zenodo.24699886 (concept 10.5281/zenodo.22713135). Certificate pending: PR #35.

Status: draft. Nothing below is "kernel-certified" until the official CI run (`certify.yml`) on the
PR commit is green; the certificate of record is that run's artifact, never a hand-written log.

## Lean (new files, all imported from `P2qJumps.lean` and listed in `AxiomAudit.lean`)
- `P2qJumps/TheoremE.lean`: `theorem_E_single_rep`, `theorem_E_single_rep'`, `a_ge_four_impossible`,
  `cubic_lock_of_r3_dvd`, `theorem_E_exponent_decomposition`, `theorem_E_double_rep`,
  `double_rep_excess_bound`; open hypothesis `TheoremETwoRep`; conditional `H2_of_theoremETwoRep`.
- `P2qJumps/R2S2TElim.lean`: `r2s2t_equations`, `r2s2tEliminant`, `r2s2t_det_vanishes` (cubic in `S = r+s`,
  explicit `linear_combination` certificate), `r2s2t_cubic_lock`, `r2s2t_two_adic_lock` (`p ≡ q ≡ 3 mod 4`).
- `P2qJumps/Omega4Asymptotic.lean`: `omega4_sqfree_empty` (= `H1_holds`); `SqfreeSymmPolyBounds` (statement only).
- `P2qJumps/InPadicIdeal.lean`: author's p-adic ideal file (original kept at
  `ben-source/InPadicIdeal.ben-20261130-1734.lean`, sha256 `8a6c9fe3…1826`); only the last proof line changed
  (`padicValInt_dvd_iff k n` and `simp [hn]`, matching the pinned Mathlib signature `(n : ℕ) (a : ℤ)`).

- Added (5:36–5:37 PM CT guidance): `r2s2tEliminant_split`, `r2s2tReduced`, `r2s2t_reduced_cubic` (cubic divided by
  `R` using `R ∣ L(p)`); `symE1`, `symE2`, `symQ2`, `symE1_sq_sub_two_symE2` (Q₂ identity), `symE2_le_symE1_sq`
  (`E₂ ≤ E₁²`), `sqfree_symm_pairing` (`f = 1/r`); `r3V_core_equations`, `r3V_cubic_lock`; open hypothesis
  `R3VSqfreeCoreEmpty`; conditional `r3V_empty_of_core`. The two Finset pairing helpers are proved, not assumed.
  Not formalized: the `U₀ + E₁(V)` cancellation to `Q₂(V) < 3/p³` and the bound `(p−1)² < C m p`.

## Paper
- `N = r³V`: **reduced to the existing square-free asymptotic analysis** (not closed). Proved: `r`-cancellation,
  cubic lock, and the cases `ω(V) ∈ {1,2}` (`r3s_empty`, `r3st_empty`). Open: `ω(V) ≥ 3` (`R3VSqfreeCoreEmpty`).
  Overlap check: `theoremE_shapes` already lists `r³V` (`ω(V) ≥ 2`) as a residual shape; consistent.
- The `r₁²r₂²t` elimination is a **cubic** in `S` (earlier notes said quadratic). It is a necessary condition, not an exclusion.
  C₃ and C₂ agree with the coefficients Ben gave on 30 Nov 2026 (relayed text, quoted: "the exact cubic expansion in S for the r2s2t determinant (coefficients C3=2Rp², C2=R²p²-R²p+p⁴-p³-12p, etc.)").
  C₁ and C₀ are derived here from `r2s2tEliminant` and have not yet been compared with the author's text; this is not a
  full match. His text does not define R; `R = r₁r₂` is our reading.
- Theorem E: the single-repeated-prime branch with `j(N) ∈ {1,2}` is proved; the two-repeated branch has
  proved constraints only and its emptiness stays **open**; `j ≥ 3` (H3) stays **open**.
- Squarefree `ω(N) ≥ 4`: proved via the `p = 7` descent (H1). The polynomial route `(p−1)² < 3kp` is presented
  as a derivation, not formalized. Its two Finset pairing helpers (`E₁² − 2E₂ = Q₂`, `E₂ ≤ E₁²`) ARE in
  `Omega4Asymptotic.lean` and proved in source; the `k`-independent `Q₂` bound and the contradiction itself are not.
- The extension of `E₁² − 2E₂ = Q₂` to the three Theorem E residual shapes is presented as a derivation (not in Lean).

## Not changed
- No published record, tag, or prior draft altered. Draft 24180610 untouched.

## Claim status (constraint vs emptiness; none kernel-certified until official CI on PR #35 is green)
- Empty, proved in source: single-repeated branch `ω(V) ∈ {1,2}` (`theorem_E_single_rep`); squarefree `ω(N) ≥ 4` (`omega4_sqfree_empty` = `H1_holds`).
- Constraints, proved in source: `cubic_lock_of_r3_dvd`, `r3V_cubic_lock`, `theorem_E_double_rep`, `double_rep_excess_bound`,
  `r2s2t_det_vanishes`, `r2s2t_reduced_cubic`, `r2s2t_two_adic_lock`, `r3V_core_equations`; generic identities `symE1_sq_sub_two_symE2`, `symE2_le_symE1_sq`.
- Not formalized: `omega4_sqfree_poly_contradiction` (undefined), `(p−1)² < 3kp`, the `Q₂` transfer to Theorem E shapes / `U₀ + E₁(V)`.
- Open (named hypotheses): `TheoremETwoRep`, `R3VSqfreeCoreEmpty`.
