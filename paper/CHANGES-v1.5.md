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
  `ben-source/InPadicIdeal.ben-20261130-1734.lean.txt` (byte-identical copy, `.txt` so CI does not build it), sha256 `8a6c9fe3…1826`); only the last proof line changed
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

## Status partition (30 Nov 2026, 7 PM CT; matches the paper §"Status partition")
None of this is kernel-certified until official CI on the PR head is green.
- **Proved, no hypothesis:** `SqfreeSymmPolyBounds` (`sqfreeSymmPolyBounds_holds`, via `omega4_sqfree_empty` = `H1_holds`, not the Q₂ route);
  `finset_sum_pairs_bounds`; finite-range emptiness of `N = r³V` (`ω(V) ≥ 3`) when `p ≤ 10⁴` or `r ≤ 10⁶`
  (`r3V_finite_range_empty`, from `r3V_core_strip_bound`: `omega4_constraints` gives `p < r`; `Cert.strip_le_10000` covers
  primes `5 ≤ p ≤ 10⁴` with any prime `r > p`; `hensel_r_le_1e6` covers primes `r ≤ 10⁶` with any prime `5 ≤ p < r`);
  all shapes with `ω(N) ≤ 3` except `r₁²r₂²t` (case list: `N_ne_prime_pow`, `N_ne_rs`, `N_ne_ras`, `N_not_powerful`,
  `theorem28_holds`, `N_ne_r2st`, `r3st_empty`, `theoremE_i`, `cube_excludes_second_square`; not one packaged theorem).
- **Named open:** `TheoremETwoRep` (NOT proved; only constraints); `R3VSqfreeCoreEmpty` for `r > 10⁶`, exact remainder
  `R3VHenselStrip` (primes `10⁴ < p < r`, `r > 10⁶`, `r² ∣ L(p)`), `r3VSqfreeCoreEmpty_of_strip`; remaining Theorem E cores (H3).
- **Not in Lean:** the Q₂ route `(p−1)² < 3kp`, `U₀ + E₁(V) → Q₂(V) < 3/p³`, any ultra-large-k tail, and the (false)
  divisibility `r³ ∣ p²σ(N) − (p²+p+1)N` (σ(r³) ≡ 1 mod r); nothing depends on it.
- **Certificate scope:** `Cert.no_jumps_p2q_le_10000` covers only `n ≤ 10⁴` (so only `p ≤ 7` when `q ≥ 3p²`). Larger
  finite ranges (e.g. k = 4, p = 11, 13) are external PARI, not Lean. The Lean certificates alone do not close any k-range.
- `r3_r2_bound_impossible` and `omega4_sqfree_poly_contradiction` do not exist in this repository, so there was no
  `nlinarith` to fix.

## Narrow Hensel strip, square-free credit, conditional remarks (30 Nov 2026, 8:45 PM CT)
None of this is kernel-certified until official CI on the PR head is green (local Lean 4.26.0 build of the new file: no `sorry`, no `native_decide`, axioms `propext`, `Classical.choice`, `Quot.sound`).
- **Proved, no hypothesis (new file `P2qJumps/HenselStripRunge.lean`):** `HenselRunge.narrow_hensel_strip_empty`:
  for integers `p, r` with `10^6 < r`, `p < r`, `(r - p)^2 < 15 p`, `¬ r^2 ∣ p^3 - p^2 - 12` (no primality needed);
  `narrow_hensel_strip_empty_nat` (ℕ form); helper `no_sq_between`; `tail_1` … `tail_44` (Runge squeeze, one per `m`).
  Method: `m r^2 = (3d^2+2d) r - (d^3+d^2+12)` with `d = r - p`; the strip gives `1 ≤ m ≤ 44` and `m·10^6 < 3d^2+2d`;
  `y = 2mr - (3d^2+2d)` has `y^2 = Δ_m(d)`; `9Δ_m(d)` lies strictly between consecutive squares `a^2, (a+1)^2` with
  `a = Q_m(d)` or `Q_m(d) - 1`, `Q_m = 9d^2 + (6-2m)d + b_m`, `b_m = ⌊((36-36m)-(6-2m)^2)/18⌋`. No finite search is needed
  (the range `d ≤ 4492` is excluded by `m·10^6 < 3d^2+2d` for `m ≤ 44`; `m = 45` is excluded by the strip).
- **Assumed, not proved:** the strip hypothesis `(r-p)^2 < 15p`. New named open hypothesis `R3VHenselStripWide`
  (primes `10^4 < p < r`, `10^6 < r`, `15p ≤ (r-p)^2`, `r^2 ∣ L(p)`); `r3VHenselStrip_of_wide : R3VHenselStripWide → R3VHenselStrip`,
  `r3VSqfreeCoreEmpty_of_wide`.
- **Computational checks (Python/SymPy, exact integers; not Lean):** `disc(P_{4,m}) ≠ 0` for all `m = 1..45`
  (`P_{4,m} = 9d^4 + (12-4m)d^3 + (4-4m)d^2 - 48m = Δ_m`); the squeeze with Ben's `b_m` (floor or nearest) fails last at
  `d = 4492` (`m = 45`); per-m cutoffs range from 4 (`m = 1`) to 4492; `9Δ_m - Q_m^2` has no positive integer zero;
  all integer solutions with `1 ≤ m ≤ 45`, `1 ≤ d ≤ 4492` have `r ≤ 49`, and the only ones with `p > 0` are
  `(d,m,r,p) = (2,2,6,4)` and `(8,4,49,41)` (both composite `r`). Rank/torsion of the 45 curves was not computed (not needed).
- **Square-free `ω(N) ≥ 4` (already on main):** empty for every `p, q` by `theoremD_four` (k = 4), `corollaryF1`
  (p = 7, 7 ≤ k ≤ 9) and `p7_squarefree_empty` (k = 7..9), i.e. `H1_holds`; certificate of record GitHub Actions run
  45343550919 (commit `cf4087c`). The six "finite boxes" (7,6),(7,7),(7,8),(7,9),(71,6),(71,7) are empty by theorem and are
  not open. `k4Det`, `kDet`, `k=5` tables and a generator are not needed and were not added.
- **Conditional remarks (paper §"Conditional remarks", paper only):** the square-free prefix linear system (corrected
  example values for (7;23,29,31,37): q = 103151496878503/7174685, r5·r6 = 943809469/1024955,
  r5+r6 = 1526277632/107620275; the values 23465677/1908137 and 762250/1908137 do not satisfy the three equations);
  Schinzel H / Hardy–Littlewood statements are worded "is predicted to" / "would follow"; the 2-adic `m`-ranges quoted for
  `𝓕_E` are not verified. abc / Granville does not close the Hensel strip.
- **Open list after this commit:** `TheoremETwoRep` (`r₁²r₂²t`, `r₁²r₂²tu`); `R3VHenselStripWide`; the remaining
  Theorem E cores (H3).

## Residual status (1 Dec 2026, America/Chicago)

The informal name `regime2_narrow_hensel_strip_empty` is not a Lean declaration. The theorems are
`HenselRunge.narrow_hensel_strip_empty` and `narrow_hensel_strip_empty_nat` in
`P2qJumps/HenselStripRunge.lean`.

Both theorems **assume** the strip bound `(r - p)^2 < 15 p` as the hypothesis `hstrip`. The bound
is not derived inside the theorem and is not forced by the jump equations alone. The wide strip
(`R3VHenselStripWide`, `(r - p)^2 ≥ 15 p`) is open, so Regime 2 and the full residual stay open.

Python/PARI sweeps remain evidence only, not Lean: Runge cutoff `d ≤ 4492`; brute force over primes
`p ≤ 2·10^6`; author's `p = 7`, `k = 6, 7, 8` zero-hit runs.

**Residual ledger (1 Dec 2026), current locked status:** (7, 6), (7, 7) and (7, 8) are
computational only; (7, 9) and (71, 7) are open; the residual remains open. This is the current
ledger and supersedes the 30 Nov list of six "finite boxes" as empty by theorem.

Declaration order only (no statement change): `r3VSqfreeCoreEmpty_of_strip` is placed before
`r3VSqfreeCoreEmpty_of_wide` in `P2qJumps/Omega4Asymptotic.lean` so the latter can refer to the
former. `P2qJumps/InPadicIdeal.lean` received the standard module header after its imports;
theorems are unchanged.
