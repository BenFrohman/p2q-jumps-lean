# p2q-jumps-lean

[![certify.yml](https://github.com/BenFrohman/p2q-jumps-lean/actions/workflows/certify.yml/badge.svg?branch=main)](https://github.com/BenFrohman/p2q-jumps-lean/actions/workflows/certify.yml)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25011249.svg)](https://doi.org/10.5281/zenodo.25011249) [![License: Apache-2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE)

Lean 4 formalization for **Frohman, *Further constraints on simultaneous totient and divisor-sum jumps of
length 12: the form n = p^2 q*** (v1.4 paper: [`paper/p2q-jumps-v1.4.pdf`](paper/p2q-jumps-v1.4.pdf)).

Concept DOI: [10.5281/zenodo.22713135](https://doi.org/10.5281/zenodo.22713135)

v1.5 draft paper: [`paper/p2q-jumps-v1.5.pdf`](paper/p2q-jumps-v1.5.pdf), reserved DOI [10.5281/zenodo.24699886](https://doi.org/10.5281/zenodo.24699886) (draft, not yet published; certificate pending, PR #35).

Copyright (c) 2026 **Benjamin Stanley Frohman**. License: [Apache-2.0](LICENSE).

## What is proved (v1.4)

Assume `φ(N) = φ(n) + 12` and `σ(N) = σ(n) + 12` with `n = p^2 q`, `p ≠ q` primes, `N = n + 12`.
The locked public theorem is `P2qJumps.Semantics.theorem_L` (paper Theorem L; transcription
approved by the author on 2026-11-21, see [TRUTH_GATE.md](TRUTH_GATE.md)):

| Item | Lean theorem | Status |
|---|---|---|
| `N` is not prime | `N_not_prime` | proved |
| `N ≠ r s` (distinct primes) | `N_ne_rs` | proved |
| `N ≠ r s t` (Theorem 28) | `theorem28_holds` | **proved** (not a hypothesis) |
| `N ≠ r^2 s t` (distinct primes ≥ 5) | `r2st_empty` | proved (new in v1.4) |
| `N = r^3 s` ⇒ `p < r`, `r^2 ∣ p^3 - p^2 - 12`, `p > 10^4` | `r3s_bound` | proved |
| no solution with `n ≤ 10^4` (any shape; only `p ≤ 7` when `q ≥ 3p²`) | `Cert.no_jumps_p2q_le_10000` | proved |

Beyond the locked Theorem L (kernel-checked, standard axioms; their own locked statement file is **pending**,
see `paper/CHANGES-v1.4.md`):

| Item | Lean theorem | Status |
|---|---|---|
| `p, q ≥ 5`, `N` odd, not a square, `gcd(N, 6pq) = 1` | `preamble` | proved |
| `N ≠ r^k` (`k ≥ 1`) | `N_ne_prime_pow` | proved |
| `N ≠ r^a s` for every `a ≥ 2` (Theorem A; includes `r^2 s`, `r s^2`) | `N_ne_ras` | proved |
| `N ≠ r^3 s` (no bound on `p`; Theorem L(iv) becomes vacuous) | `r3s_empty` | proved |
| `ω(N) ≥ 4` ⇒ `q ≥ 3p^2` and every prime factor of `N` exceeds `p` | `omega4_constraints` | proved |

Kernel certificates (`decide +kernel` on checkers with proved soundness; **no `native_decide`**):

| Certificate | Bound actually reached |
|---|---|
| `Cert.cert_line`: `2F(p)` not a square | every integer `5 ≤ p ≤ 10^4` |
| `Cert.cert_strip_0..7`: no prime `r > p` with `r^2 ∣ L(p)` | every prime `5 ≤ p ≤ 10^4` |
| `Cert.cert_pair_*`: the σ-jump fails (so the pair of jumps fails) | every `n = p^2 q ≤ 10^4` |

Axioms: `#print axioms P2qJumps.Semantics.theorem_L` → `[propext, Classical.choice, Quot.sound]`.
Certificate of record: the GitHub Actions artifact `lean-certificate-<commit sha>` from a fresh
[`certify.yml`](.github/workflows/certify.yml) run on the pushed commit (committed `lake-manifest.json`
+ sha256, toolchain, Mathlib rev, elan/lake versions, full build log, full `#print axioms` output).
Local logs ([`local-dev-logs/`](local-dev-logs/), historical [`certificates/`](certificates/)) are not certificates.

## v1.5 additions (proved in source; NOT kernel-certified until the official CI run on the PR commit is green)

"Constraint" = proved necessary condition; "empty" = proved exclusion; "open" = named hypothesis.

| Item | Lean declaration | File | Status |
|---|---|---|---|
| Theorem E, single repeated prime: `N ≠ r^a V`, `a ≥ 2`, `V` squarefree, `gcd(r,V)=1`, `ω(V) ∈ {1,2}` | `theorem_E_single_rep`, `theorem_E_single_rep'` | `P2qJumps/TheoremE.lean` | proved (from certified `theoremE_i`, `N_ne_ras`, `N_ne_r2st`, `r3st_empty`) |
| `r^4 ∣ N` impossible; `r^3 ∣ N ⇒ r^2 ∣ L(p)` | `a_ge_four_impossible`, `cubic_lock_of_r3_dvd` | `P2qJumps/TheoremE.lean` | proved (wrappers of `theoremE_i`, `theoremE_v`) |
| Two repeated primes: exponents both 2, `r₁r₂ ∣ L(p)`, `q > 5p² − 4p − 3`, excess bounds | `theorem_E_double_rep`, `double_rep_excess_bound` | `P2qJumps/TheoremE.lean` | proved (constraints only, **not** emptiness) |
| Two-repeated branch emptiness (`r²s²t`, `r²s²tu`) | `TheoremETwoRep` (= `R2S2TEmpty ∧ R2S2TUEmpty`) | `P2qJumps/TheoremE.lean` | **open hypothesis**; `H2_of_theoremETwoRep` is conditional |
| `N = r²s²t` ⇒ cubic in `S = r+s` vanishes (`C₃ = 2Rp²`, `C₂ = R²p² − R²p + p⁴ − p³ − 12p`, `R = rs`). C₃ and C₂ agree with the coefficients Ben gave on 30 Nov 2026 (relayed text, quoted: "the exact cubic expansion in S for the r2s2t determinant (coefficients C3=2Rp², C2=R²p²-R²p+p⁴-p³-12p, etc.)"). C₁ and C₀ are derived here from `r2s2tEliminant` and have not yet been compared with the author's text; not a full match. His text does not define R; `R = r₁r₂` is our reading. | `r2s2t_det_vanishes`, `r2s2tEliminant` | `P2qJumps/R2S2TElim.lean` | proved (necessary condition; does not by itself exclude the shape) |
| `N = r²s²t` ⇒ `rs ∣ L(p)`; `p ≡ q ≡ 3 (mod 4)` | `r2s2t_cubic_lock`, `r2s2t_two_adic_lock` | `P2qJumps/R2S2TElim.lean` | proved |
| Squarefree `N` with `ω(N) ≥ 4` is empty | `omega4_sqfree_empty` | `P2qJumps/Omega4Asymptotic.lean` | proved (this is `H1_holds`) |
| Author's polynomial route `(p−1)² < 3kp` (k-independent `Q₂` bound, then the contradiction) | — (`omega4_sqfree_poly_contradiction` not defined) | — | **not formalized** beyond the two pairing helpers above; `SqfreeSymmPolyBounds` only states the inequality, true vacuously |
| `N = r²s²t`: cubic splits as `R·(reduced cubic) + p L(p)(S²+S+1)`; with `L(p) = R K`, reduced cubic `+ p K (S²+S+1) = 0` | `r2s2tEliminant_split`, `r2s2t_reduced_cubic` | `P2qJumps/R2S2TElim.lean` | proved (necessary condition) |
| Finset pairing helpers: `E₁² − 2E₂ = Q₂`, and `E₂ ≤ E₁²` for `f ≥ 0` (incl. `f = 1/r`) | `symE1_sq_sub_two_symE2`, `symE2_le_symE1_sq`, `sqfree_symm_pairing` | `P2qJumps/Omega4Asymptotic.lean` | proved |
| `N = r³V`: `r`-cancellation `r²(r−1)φ(V) = φ(n)+12`, `(r³+r²+r+1)σ(V) = σ(n)+12`; `r² ∣ L(p)` | `r3V_core_equations`, `r3V_cubic_lock` | `P2qJumps/Omega4Asymptotic.lean` | proved |
| `N = r³V`, `ω(V) ≥ 3` (square-free core) | `R3VSqfreeCoreEmpty` | `P2qJumps/Omega4Asymptotic.lean` | **open hypothesis**; `r3V_empty_of_core` (all `ω(V) ≥ 1`) is conditional on it. Shape is *reduced to the square-free core analysis*, not closed |
| narrow Hensel strip: integers `10⁶ < r`, `p < r`, `(r−p)² < 15p` ⇒ `r² ∤ p³ − p² − 12` | `HenselRunge.narrow_hensel_strip_empty` | `P2qJumps/HenselStripRunge.lean` | proved (Runge squeeze; strip hypothesis assumed) |
| `R3VHenselStripWide → R3VHenselStrip → R3VSqfreeCoreEmpty` | `r3VHenselStrip_of_wide`, `r3VSqfreeCoreEmpty_of_wide` | `P2qJumps/Omega4Asymptotic.lean` | proved; `R3VHenselStripWide` (`15p ≤ (r−p)²`) is an **open hypothesis** |
| `N = r³V`, `ω(V) ≥ 3`, finite range `p ≤ 10⁴` or `r ≤ 10⁶` | `r3V_finite_range_empty`, `r3V_core_strip_bound` | `P2qJumps/Omega4Asymptotic.lean` | proved (certificates `Cert.strip_le_10000`, `hensel_r_le_1e6`); remainder `R3VHenselStrip` (`r > 10⁶`, `p > 10⁴`) is an **open hypothesis** |
| p-adic ideal `p^s ℤ_(p)` in `ℚ`: closure under `0, −, +, −, ·`; `InPadicIdeal p k n ↔ p^k ∣ n` | `InPadicIdeal.*` | `P2qJumps/InPadicIdeal.lean` | proved (author's source of 2026-11-30, 5:34 PM CT; one proof line adjusted to the pinned Mathlib, statements unchanged) |

All new declarations print axioms `[propext, Classical.choice, Quot.sound]` in a local build (no `sorry`, no `native_decide`, no new axioms).

## External computations (NOT kernel-checked; not used by any Lean theorem)

- `scripts/r2/r2_rbound.py 1000000`: no prime `5 ≤ r ≤ 10^6` has a prime `5 ≤ p < r` with `r^2 ∣ L(p)` (SymPy); now kernel-checked as `P2qJumps.hensel_r_le_1e6` (certify artifact `lean-certificate-0b82cdddcfb5ee8edf517b3634ad74d68bf75979` on main).
- `scripts/omega4/jumps_pq_check.py`: no solution for distinct primes `p, q ≤ 10^4`, and none for
  `5 ≤ p ≤ 997`, `p^2 < q ≤ 10^6` (PARI factorization, no filter on ω(N) or on prime factors).
- ω(N) ≥ 4 residual (every prime factor of N exceeds p and q ≥ 3p^2, kernel-checked as
  `P2qJumps.omega4_constraints`, so q > p^2 for every such pair): searched over primes `5 ≤ p ≤ ⌊√Q⌋`, `p^2 < q ≤ Q`. Kernel: `n ≤ 10^4`. PARI: `Q = 10^4` and the
  `Q = 10^6` range, no filters, 0 hits. Optional `scripts/omega4/search_omega4_1e6.py` (sha256 `ab59fc89…5046`),
  `Q = 10^6`: **did not finish** (3-hour timeout, exit 124, no output; the same range has 0 hits in the no-filter PARI run, computationally verified, not kernel-checked). Details and exact wording: `scripts/omega4/README.md`.

## Unconditional forms of theorems that took `H1` or `Theorem28` as a hypothesis

`H1` and `Theorem28` are proved (`H1_holds`, `theorem28_holds`). Two theorems still take one of
them as a hypothesis. `P2qJumps/UnconditionalRelease.lean` records each with that hypothesis
discharged by the existing proof; the original statements are unchanged.

| Original (conditional) | Unconditional form | Status |
|---|---|---|
| `implies_corrected_of_H1 : H1 → (Conjecture3 ↔ H2 ∧ H3)` | `implies_corrected_unconditional : Conjecture3 ↔ H2 ∧ H3` | proved in source (same conclusion as the existing `conjecture_iff_H2_H3`); kernel certificate is the CI run on the PR commit |
| `theorem28_from_paper : Theorem28 → … → p^2 q + 12 ≠ r s t` | `theorem28_from_paper_unconditional : … → p^2 q + 12 ≠ r s t` | proved in source; kernel certificate is the CI run on the PR commit |

Still open: `H2`, `H3` and Conjecture 3. The equivalence only says that Conjecture 3 holds exactly
when `H2` and `H3` hold; it does not prove Conjecture 3.

## What remains open

- Conjecture 3 (no `n = p^2 q` satisfies both jumps).
- `ω(N) ≥ 4` beyond the bounds above; the paper's H2 (`p ≥ 10^6`) and H3; shapes such as `r^3 s t`, `r^2 s^2 t`;
  powerful `N` (paper Theorem B) and the exponent bounds of Theorem E are not yet in Lean.
- Uniform analytic bounds: David's theorem across all twist fibres of `y^2 = x^3 - x^2 - 12`
  (LMFDB 3936.b1, **rank 1**, trivial torsion) and effective genus-one bounds.

## P7 window collapse (RCW/PhiSigmaBox/P7WindowCollapse)

Module `RCW.PhiSigmaBox.P7WindowCollapse` (file [`RCW/PhiSigmaBox/P7WindowCollapse.lean`](RCW/PhiSigmaBox/P7WindowCollapse.lean), library `RCW` in `lakefile.toml`):

```lean
theorem p7_window_identity (q : ℤ) :
    2816 * (49 * q + 12) = 2405 * (57 * (q + 1) + 12) + 899 * (q - 147)

theorem p7_abundancy_window_upper (q : ℚ) (hq : 147 ≤ q) :
    (57 * (q + 1) + 12) / (49 * q + 12) ≤ 2816 / 2405
```

Pure arithmetic; abundancy link not formalized; R2, R3, ω≥4 open. No claim about odd perfect numbers.
`#print axioms` (local check, not a certificate): `p7_window_identity` → `[propext, Quot.sound]`;
`p7_abundancy_window_upper` → `[propext, Classical.choice, Quot.sound]`.
Paper: [`papers/p7-window-collapse/p7_window_collapse.tex`](papers/p7-window-collapse/p7_window_collapse.tex)
([PDF](papers/p7-window-collapse/p7_window_collapse.pdf)), CC BY 4.0.

## Curve3936b1: y^2 = x^3 - x^2 - 12 (LMFDB 3936.b1)

Status as in [`docs/CURVE3936B1_STATUS.md`](docs/CURVE3936B1_STATUS.md). Modules `Curve3936b1.ArithmeticCore`, `DenominatorForm`,
`DenominatorGrowth`, `SexticJacobian` (and `FiniteExclusion`, `HeightDuplication`, `HeightBoxSquares`) are built modules.
Proved: resultant identity `= 1968`, no rational root of the cubic (no 2-torsion), `rat_den_square_cube`,
`no_integral_point_of_y_sq_dvd_disc`, and `doubling_x_formula` (valid only modulo the curve equation `y^2 = x^3 - x^2 - 12`;
the cleared identity is not a polynomial identity in `x, y`). Corrected: the original height-box claim was false (counterexample `(d, a) = (1, 4)`).
**Trivial torsion (Lean, pending the CI certificate):** `P2qJumps.Curve3936TorsionTrivial.torsion_trivial (P : E.toAffine.Point) (hP : IsOfFinAddOrder P) : P = 0`, i.e. `E(ℚ)_tors = {O}`, via the doubling height bound `H(x)^4 ≤ 57450000 · H(x(2P))`, a finite box (`Curve3936Box`) and the orbit of `x = 4`, `37/9`. Local `#print axioms`: `[propext, Classical.choice, Quot.sound]`. Nagell–Lutz is not used (not in Mathlib). The rank of `E(ℚ)` is not claimed.

## Residual status (1 Dec 2026, America/Chicago)

This note records the status of the Regime 2 narrow Hensel-strip formalization. It does not close Regime 2 or the residual.

The Lean theorems are `P2qJumps.HenselRunge.narrow_hensel_strip_empty` and `narrow_hensel_strip_empty_nat` in [`P2qJumps/HenselStripRunge.lean`](P2qJumps/HenselStripRunge.lean). There is no declaration named `regime2_narrow_hensel_strip_empty`; that informal name refers to those theorems.

Both theorems **assume** the strip bound `(r - p)^2 < 15 p` as the hypothesis `hstrip`. The bound is not derived from the jump equations (those force `r^2 ∣ L(p)` and `r > p`, but not the strip). The complementary wide strip `(r - p)^2 ≥ 15 p` (`R3VHenselStripWide`) is an open hypothesis. Because of that, Regime 2 and the full residual stay open.

The following Python/PARI sweeps are evidence only and are not used by any Lean theorem: the Runge squeeze cutoff `d ≤ 4492`; a brute-force search over primes `p ≤ 2·10^6`; and the author's sweeps for `p = 7` with `k = 6`, `k = 7` and `k = 8` (zero hits reported).

**Residual ledger (1 Dec 2026):** (7, 6), (7, 7) and (7, 8) are computational only; (7, 9) and (71, 7) are open; the residual remains open.

## Build

```
lake exe cache get && lake build
scripts/verify-lock.sh   # Truth Gate: static lock checks, scan, build, observation, axioms
```

Pinned toolchain: Lean 4.26.0 + Mathlib v4.26.0. Mathlib is fetched from the cache, never rebuilt.

## Attribution

Cite the paper as Frohman, *Further constraints on simultaneous totient and divisor-sum jumps of length 12: the form n = p^2 q*, Zenodo 2026, 10.5281/zenodo.22713135.

---
## Archival DOI & Cryptographic Provenance

- **Dedicated 1-to-1 Zenodo DOI:** [10.5281/zenodo.25011249](https://doi.org/10.5281/zenodo.25011249)
- **Author:** Benjamin Stanley Frohman (ORCID: [0009-0006-7068-3718](https://orcid.org/0009-0006-7068-3718))
- **License:** Apache License, Version 2.0 (`Copyright (c) 2026 Benjamin Stanley Frohman`)
- **Earliest Commit Provenance:** `83def85f7812df25e4f503c8176942b725fa1bf3` (2026-06-21 02:11:16 PM CDT (UTC-5))
- **SealGuard SHA-256 Merkle Root:** `cafa6a2101b1393a290fd004373460ecdff2c71561ca18d7424aa9d3d0bcb385` (`PROVENANCE_MERKLE_ROOT.json`)
- **Scope & Scientific Boundary:** Formalizes closed shapes, residual reductions and bounded kernel certificates for simultaneous +12 jumps of φ and σ at n = p^2 q. It does not prove Conjecture 3.

## Zenodo archive

- [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.23867497.svg)](https://doi.org/10.5281/zenodo.23867497) Formal Verification of 2-Adic Valuation Shifts and p^2 q Jump Dynamics in Generalized Collatz Extensions (Lean 4) — all versions: [10.5281/zenodo.23867497](https://doi.org/10.5281/zenodo.23867497); latest version: [10.5281/zenodo.25003181](https://doi.org/10.5281/zenodo.25003181)

## License and attribution

Copyright (c) 2026 Benjamin Stanley Frohman. Author ORCID: [0009-0006-7068-3718](https://orcid.org/0009-0006-7068-3718).

- **Code** (Lean, scripts): Apache License 2.0, see [LICENSE](LICENSE) and [NOTICE](NOTICE). Any use, reproduction, or redistribution, in whole or in part, must retain the NOTICE file and credit Benjamin Stanley Frohman as the author.
- **Papers and docs** (`paper/`, `papers/`, `docs/`): Creative Commons Attribution 4.0 International (CC BY 4.0), <https://creativecommons.org/licenses/by/4.0/>.

If you use this work in a publication, please cite it (see [CITATION.cff](CITATION.cff) / the Zenodo DOI).

## Current official CI kernel certificate

[certificates/kernel-certificate-run48317664974-8ba86d5c/](certificates/kernel-certificate-run48317664974-8ba86d5c/) holds the unmodified CI artifact from [run 48317664974](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/48317664974) on commit `8ba86d5c` (main), whose Lean sources match this branch. Quoted from its files:
- `lean-toolchain: leanprover/lean4:v4.26.0`
- `Build completed successfully (8568 jobs).`
- `RESULT: 0 hits`
- `AUDIT PASS: 5411 theorems in 814 modules depend only on propext, Classical.choice, Quot.sound (or on no axioms)`
- `RESULT: 822 of 822 modules replayed through the kernel, 0 failures`

The earlier certificate files in `certificates/` (run 43983732101, run 47636678971) are kept unchanged as history.

## Zenodo records: current versions

Zenodo records cited above or linking to this repository, with their concept DOI and the current version on Zenodo. Version DOIs cited elsewhere in this README for a specific earlier version are left as they were.

- Frohman's p²q Theorem: Kernel-Verified Residual Classification under Simultaneous Jumps of Length 12: concept DOI (all versions) [10.5281/zenodo.24698338](https://doi.org/10.5281/zenodo.24698338); current version 1.0.1 (2026-11-30) [10.5281/zenodo.24698925](https://doi.org/10.5281/zenodo.24698925).
