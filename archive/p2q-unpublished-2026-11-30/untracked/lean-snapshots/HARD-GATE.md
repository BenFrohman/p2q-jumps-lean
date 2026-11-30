# Hard-gate verdict: Theorem E on BenFrohman/p2q-jumps-lean

**Written:** 30 November 2026, 5:23 PM America/Chicago (CST).
**Method:** read-only. Official GitHub Actions via `gh`; source inspected from a shallow clone of `main` at the SHA below. No local `lake build`. No Zenodo writes. No TeX/PDF. No push or merge.
**Skill loaded:** lean-semantics-lock (Truth Gate).

---

## Verdict

**FAIL on current `main`.** The hard gate does not pass for `b3801c74d2d0ca178ea0d050c23ad202768a9c69`. Do not treat this commit as certified, and do not upload a kernel certificate for it.

The Theorem E declarations named in the request (`r2st_empty`, `r3s_empty`, `omega4_constraints`, and the Theorem E family including the shape classification) are present on this `main`, contain no `sorry`, and are **byte-identical** to the last official green commit. That last green commit, not current `main`, is the only commit that currently satisfies the hard gate.

Open PRs #32, #33 and #34 fix Curve 3936.b1 only. They do not change the Theorem E files. Their kernel-certificate, Lean-certificate and truth-gate checks were still **in progress** at 5:22 PM CST, so the hard gate cannot pass on those heads yet.

---

## Commits

| Ref | SHA | When (America/Chicago) | Notes |
|---|---|---|---|
| Current `main` | `b3801c74d2d0ca178ea0d050c23ad202768a9c69` | 28 Nov 2026, 3:19:55 AM CST | Merge of PR #31. Official CI red. |
| Last official green `main` | `7690f24857f779d103d87025c9cd75b5da993c1b` | 24 Nov 2026 (push 2:19:36 PM CST) | Hard gate **PASS** (see prior audit of Zenodo 24698339). |

Toolchain on both commits (unchanged): `leanprover/lean4:v4.26.0` (Lean commit `d8204c9fd894f91bbb2cdfec5912ec8196fd8562`).
`lake-manifest.json` sha256 on both commits (repo file, and the official 7690f248 artifacts):

```
4d3ae22e8ed4d49aca48ed63bd17a6e491c1a7d22469f20494b7c147a85f0dcc
```

Mathlib rev recorded in the 7690f248 Lean-certificate `env.txt`: `2df2f0150c275ad53cb3c90f7c98ec15a56a1a67`.

What changed on `main` after 7690f248: new Curve 3936.b1 modules, `P2qJumps/SemanticsPartA.lean`, AxiomAudit entries, and one extra import in `P2qJumps.lean`:

```
import P2qJumps.Curve3936Finite
```

The Theorem E source files themselves are unchanged: `P2qJumps/Main.lean`, `R3SEmpty.lean`, `Omega4.lean`, `TheoremsBE.lean`, `ThmEShapes.lean`, `Ext/Exclusions/TheoremE.lean`.

---

## Official CI

### Current `main` `b3801c74` — all official `push` runs failed

| Workflow | Run | Event | Conclusion | Window (CST) |
|---|---|---|---|---|
| Kernel certificate | [46129961655](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46129961655) | `push` to `main` | **failure** | started 3:19:59 AM, finished 9:04:16 AM, 28 Nov 2026 |
| Lean certificate | [46129961513](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46129961513) | `push` to `main` | **failure** | finished 8:59:37 AM, 28 Nov 2026 |
| truth-gate | [46129961638](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46129961638) | `push` to `main` | **failure** | finished 6:48:09 AM, 28 Nov 2026 |

**Kernel 46129961655** failed to compile `P2qJumps/Curve3936Finite.lean` (this is the new import). Official log:

- line 130: `failed to synthesize Decidable (∀ y ∈ deltaYSet, ∀ n < 8, y ^ 2 ≠ n ^ 3 - n ^ 2 - 12)`
- line 151: application type mismatch: `hn` has type `n < 8` but is expected to have type `↑n < 8` in `no_point_delta_table y hmem (↑n) hn`

The same failed run did build `P2qJumps.R3SEmpty` and `P2qJumps.R2S2T` before the job died. That is not a certificate: the workflow conclusion is failure, and there is no complete official axiom dump or whole-repo sorry-free scan for this SHA.

**Lean certificate 46129961513:** `scan_exit: 1`, status `FAILED`. The workflow uploaded `lean-attempt-FAILED-NOT-A-CERTIFICATE-b3801c74….zip` (artifact 15267794185). That artifact is not a certificate.

**truth-gate 46129961638:** `TRUTH GATE: REJECT forbidden-token`. Official scan listed five `sorry` hits:

- `Curve3936b1.lean:39`
- `Curve3936b1.lean:46`
- `Curve3936b1Complete.lean:29`
- `P2qJumps/Curve3936Torsion.lean:30`
- `P2qJumps/Curve3936Torsion.lean:36`

`rg` on the cloned tree at the same SHA finds the same five `sorry`s at slightly different line numbers (the declarations are the same):

- `Curve3936b1.no_integral_point_of_y_sq_dvd_disc` — `Curve3936b1.lean:49`
- `Curve3936b1.rat_den_square_cube` — `Curve3936b1.lean:56`
- `Curve3936b1Complete.cubic_no_rat_root` — `Curve3936b1Complete.lean:46`
- `P2qJumps.Curve3936Torsion.cubic_no_rat_root` — `P2qJumps/Curve3936Torsion.lean:34`
- `P2qJumps.Curve3936Torsion.mulHeight_two_nsmul_ge` — `P2qJumps/Curve3936Torsion.lean:40`

No `sorry` appears in any Theorem E file. There is also a vacuous placeholder on current `main`, not present at 7690f248: `P2qJumps/Curve3936Torsion.lean` defines `theorem torsion_trivial : True := by trivial`.

No `native_decide` appears as a tactic in the Theorem E files (only comments saying certificates use `decide +kernel`, no `native_decide`).

### Last official green `main` `7690f248` — hard gate PASS

| Workflow | Run | Event | Conclusion | Window (CST) |
|---|---|---|---|---|
| Kernel certificate | [45479612386](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/45479612386) | `push` to `main` | **success** | created 2:19:36 PM, finished 5:57:50 PM, 24 Nov 2026 |
| Lean certificate | [45479613162](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/45479613162) | `push` to `main` | **success** | build/scan started 2:21:09 PM, finished 4:12:10 PM, 24 Nov 2026 |
| truth-gate | [45479612520](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/45479612520) | `push` to `main` | **success** | finished 4:31:13 PM, 24 Nov 2026 |

Hard-gate details at 7690f248, from the official artifacts already audited under `/workspace/p2q-24698339-audit/`:

- `lake-manifest.json` sha256 matches the repo at that commit: `4d3ae22e8ed4d49aca48ed63bd17a6e491c1a7d22469f20494b7c147a85f0dcc`.
- Kernel `sorry-scan.txt`: “Scanned 799 tracked .lean files … RESULT: 0 hits”. No scan exclusions recorded.
- Kernel `build.log`: 0 occurrences of `declaration uses sorry`.
- Lean certificate `STATUS`: `PASS`, `reason: all checks passed`, `lake_build_exit: 0`, `scan_exit: 0`, `print_axioms_exit: 0`, `dirty_tracked_files: 0`.
- `#print axioms` for every Theorem E declaration listed below: only `propext`, `Classical.choice`, `Quot.sound`.
- truth-gate: `TRUTH GATE: PASS (lock L recorded by Benjamin Stanley Frohman, lock L2 recorded by Benjamin Stanley Frohman)`. That pass is for the locks in `Semantics.lean` / `Semantics2.lean` (Theorem L and the second lock). It is **not** a pass of `SemanticsPartA.lean`, which did not exist at this commit.

---

## Declaration status

Status key:

- **proved (7690f248 cert)** — no `sorry` in source; official `#print axioms` at 7690f248 shows only `propext`, `Classical.choice`, `Quot.sound`; source unchanged on current `main`.
- **proved in source, uncertified** — no `sorry`, but the declaration was added after 7690f248 and has never had a green official CI run.
- **hypothesis / open proposition** — a `def` stating emptiness, not a proved theorem.
- **conditional** — proved only under named hypotheses that are themselves open.

Theorem E on this repo is a **constraint and shape-classification theorem**, not an emptiness theorem for every residual with a repeated prime.

### Requested names and Theorem E proper

| Declaration | File:line on `main` | Status | Statement (Lean, compressed) |
|---|---|---|---|
| `P2qJumps.r2st_empty` | `P2qJumps/Main.lean:92` | proved (7690f248 cert) | If `p≠q` and `r,s,t` are primes, pairwise distinct, each `≥ 5`, and `Jumps (p^2 q)`, then `p^2 q + 12 ≠ r^2 s t`. |
| `P2qJumps.N_ne_r2st` | `P2qJumps/ClosedLedger.lean:319` | proved (7690f248 cert) | Same emptiness with the `≥ 5` bounds discharged from `gcd(N,6)=1`. |
| `P2qJumps.r3s_empty` | `P2qJumps/R3SEmpty.lean:112` | proved (7690f248 cert) | Under `Jumps (p^2 q)`, `p^2 q + 12 ≠ r^3 s` for distinct primes `r,s`. |
| `P2qJumps.omega4_constraints` | `P2qJumps/Omega4.lean:164` | proved (7690f248 cert) | Under `Jumps (p^2 q)`, if `N` has four pairwise distinct prime factors, then `3 p^2 ≤ q` and every prime factor `r` of `N` satisfies `p < r`. |
| `P2qJumps.omega4_size` | `P2qJumps/ClosedLedger.lean:335` | proved (7690f248 cert) | If `ω(N) ≥ 4`, then the same bounds, and `N > p^4`. |
| `P2qJumps.theoremE_i` | `P2qJumps/TheoremsBE.lean:60` | proved (7690f248 cert) | `¬ r^4 ∣ N`. |
| `P2qJumps.theoremE_ii` | `TheoremsBE.lean:68` | proved (7690f248 cert) | Two distinct squared primes dividing `N` and a third prime factor imply `q > 5 p^2 − 4 p − 3`. |
| `P2qJumps.theoremE_iii` | `TheoremsBE.lean:78` | proved (7690f248 cert) | No three pairwise distinct primes have squares dividing `N`. |
| `P2qJumps.theoremE_iv` | `TheoremsBE.lean:88` | proved (7690f248 cert) | Under the hypotheses of (ii), a cubed prime among the two repeated primes is impossible. |
| `P2qJumps.theoremE_iv_dvd` | `TheoremsBE.lean:138` | proved (7690f248 cert) | Under two distinct squared primes dividing `N`: `r₁ r₂ ∣ L(p)` with `L(p) = p^3 − p^2 − 12`. |
| `P2qJumps.theoremE_iv_size` | `TheoremsBE.lean:151` | proved (7690f248 cert) | `N ≤ r_i^2 δ` with `δ = q + 2 p + 1`. |
| `P2qJumps.theoremE_iv_sqrt` | `TheoremsBE.lean:235` | proved (7690f248 cert) | `√L(p) < N/δ`. |
| `P2qJumps.theoremE_v` | `TheoremsBE.lean:129` | proved (7690f248 cert) | `r^3 ∣ N` implies `r^2 ∣ L(p)`. |
| `P2qJumps.theoremE_v_lt` | `TheoremsBE.lean:293` | proved (7690f248 cert) | Under `r^3 ∣ N`, `r^2 < p^3`. |
| `P2qJumps.theoremE_shapes` | `P2qJumps/ThmEShapes.lean:45` | proved (7690f248 cert) | If some prime square divides `N`, then either (a) one repeated prime: `N = r^2 V` or `N = r^3 V` with `V` squarefree, `gcd(r,V)=1`, `ω(V)≥2`; or (b) two repeated primes: `N = r₁^2 r₂^2 V` with `V` squarefree, `gcd(r₁ r₂, V)=1`, `ω(V)≥1`, `r₁ r₂ ∣ L(p)`, and `q > 5 p^2 − 4 p − 3`. |
| `P2qJumps.formal_claim_theoremE_holds` / `theorem_theoremE` / `intended_correspondence_theoremE` | `P2qJumps/SemanticsPartA.lean:424, 444, 471` | **proved in source, uncertified** | Lock of paper Theorem E (i)–(v). File added after 7690f248 (PR #19, merged 28 Nov 2026 onto already-red `main`). Official truth-gate and kernel runs on that merge failed. `#print axioms` has never been recorded by a green official run. In source, `paper_claim_theoremE` is an independent `φ`/`σ` transcription, not an alias of `formal_claim_theoremE`. |
| `P2qJumps.theorem_E_shapes` / `intended_correspondence_E_shapes` | `SemanticsPartA.lean:509, 517` | **proved in source, uncertified** | Same situation: lock of the shape classification, never green on official CI. |
| `P2qJumps.theorem_omega4_constraints` / `intended_correspondence_omega4_constraints` | `SemanticsPartA.lean:196, 204` | **proved in source, uncertified** | Same situation for the `omega4_constraints` lock. |

The lemmas in `P2qJumps/Ext/Exclusions/TheoremE.lean` (`P2qExclusions.theoremE_i`–`iv`) are the cores used by `TheoremsBE.lean`; they were also in the 7690f248 axiom print (standard three axioms).

Related emptiness already certified at 7690f248 and used by the single-repeated analysis, though not in the request list:

| Declaration | File:line | Status | Statement |
|---|---|---|---|
| `P2qJumps.N_ne_ras` | `P2qJumps/TheoremA.lean:62` | proved (7690f248 cert) | `N ≠ r^a s` for distinct primes and `a ≥ 2`. |
| `P2qJumps.r3st_empty` | `P2qJumps/R3ST.lean:217` | proved (7690f248 cert) | `N ≠ r^3 s t` for pairwise distinct primes. |

### Single-repeated-prime branch

This is **not** a single packaged theorem named `theorem_E_single_rep` (that name is absent from the repo). What is proved, at 7690f248, is emptiness of every single-repeated shape with squarefree cofactor of ω 1 or 2:

- ω(V)=1: `N_ne_ras` (`N ≠ r^a s`, `a ≥ 2`), and in particular `r3s_empty`.
- ω(V)=2, exponent 2: `r2st_empty` / `N_ne_r2st`.
- ω(V)=2, exponent 3: `r3st_empty`.
- exponent ≥ 4: `theoremE_i`.

`theoremE_shapes` still lists a general single-repeated residual `N = r^2 V` or `N = r^3 V` with `ω(V) ≥ 2`. The ω(V)=2 cases of that disjunct are empty by the theorems above. The remaining single-repeated shapes are `N = r^2 V` or `N = r^3 V` with **`ω(V) ≥ 3`**. In this repo that is the H3 scope (`P2qJumps.H3` in `ImpliesCorrected.lean`), and it is **open**. Saying the single-repeated-prime branch is closed is accurate only if the claim is restricted to cofactor ω 1 or 2.

### Two-repeated-prime branch — open

| Declaration | File:line | Status | Statement |
|---|---|---|---|
| `P2qJumps.R2S2TEmpty` | `P2qJumps/ThreeRegimes.lean:133` | **open proposition** (`def`, no proof) | `N ≠ r^2 s^2 t`. The module header states this is a necessary-condition development, “not an emptiness proof: the shape `r^2 s^2 t` remains open.” |
| `P2qJumps.R2S2TUEmpty` | `P2qJumps/H2Reduction.lean:24` | **open proposition** (`def`, no proof) | `N ≠ r^2 s^2 t u`. |
| `P2qJumps.r2s2t_rs_dvd_L` | `P2qJumps/R2S2T.lean:74` | proved (7690f248 cert) | If `N = r^2 s^2 t`, then `r s ∣ L(p)` and `r s ≤ L(p)`. Constraint only. |
| `P2qJumps.H2_of_shapes` | `P2qJumps/H2Reduction.lean:70` | **conditional**, proved (7690f248 cert) | `R2S2TEmpty → R2S2TUEmpty → H2`. H2 itself is not proved. |
| `P2qJumps.omega4_or_r2s2t` | `P2qJumps/ThreeRegimes.lean:41` | proved (7690f248 cert) | Under the jumps, either `ω(N) ≥ 4` or `N = r^2 s^2 t`. |
| `P2qJumps.threeRegimes_iff_r2s2t` | `ThreeRegimes.lean:150` | proved (7690f248 cert) | `ThreeRegimes ↔ R2S2TEmpty`. |

`classification_ledger` (`ClosedLedger.lean:368`, certified at 7690f248) records the kernel-checked closed shapes, including `N ≠ r^2 s t` and `N ≠ r^3 s`, and the `omega4_constraints` bounds when `ω(N) ≥ 4`. It does not claim `N ≠ r^2 s^2 t`.

---

## Open PRs (Curve 3936.b1 only)

Checked at 5:22:42 PM CST, 30 Nov 2026. None of these diffs touch the Theorem E files (`Main.lean`, `R3SEmpty.lean`, `Omega4.lean`, `TheoremsBE.lean`, `ThmEShapes.lean`, `Ext/Exclusions/TheoremE.lean`, `SemanticsPartA.lean`). No open PR is titled for Theorem E.

| PR | Head | Title | Hard-gate relevant checks at 5:22 PM CST |
|---|---|---|---|
| [#32](https://github.com/BenFrohman/p2q-jumps-lean/pull/32) `fix/curve3936-ci-20261130` | `5d310ecfc943314b3bea478c80ecb74165c89649` | Fix Curve 3936.b1 CI: complete finite and rational-root proofs | kernel [46529262132](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46529262132), certify [46529262177](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46529262177) and [46529271837](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46529271837), truth-gate [46529271825](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46529271825): **in progress**. Lean header already green. |
| [#33](https://github.com/BenFrohman/p2q-jumps-lean/pull/33) `fix/main-green-curve3936-20261130` | `490219c6f1d3d06a2e0ef9bda263774580a2bd70` | Fix red main: prove the five Curve 3936.b1 sorry, build every .lean file, headers (**HOLD: awaiting author's choice**) | kernel [46526603638](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46526603638), certify [46526603627](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46526603627) and [46526654214](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46526654214), truth-gate [46526654161](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46526654161): **in progress**. Lean header already green. |
| [#34](https://github.com/BenFrohman/p2q-jumps-lean/pull/34) `feat/curve-3936b1-nagell-lutz` | `cdb2360a1761a6897154fd4ac7b7fc21d54e08f1` | Curve 3936.b1: fix the Delta table binder (`n : Nat`), add the y \| 1968… | kernel [46529341293](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46529341293), certify [46529341328](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46529341328) and [46529351034](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46529351034), truth-gate [46529351008](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/46529351008): **in progress**. Lean header already green. |

Until one of those heads (or a later commit) has a finished official green kernel-certificate, Lean-certificate and truth-gate, with a sorry-free full log and standard axioms only, the hard gate stays red.

---

## What Github Actions should do

Do not merge or push to `main` from this audit. Recommended work for Github Actions:

1. Close the five Curve 3936.b1 `sorry`s with real proofs (no `native_decide`, no `True` placeholders, no hard-coded `true` then `decide`).
2. Fix the two compile errors in `P2qJumps/Curve3936Finite.lean` (the `Decidable` instance at line 130 and the `n < 8` vs `↑n < 8` mismatch at line 151). This is the import that currently breaks `lake build` on `main`.
3. Remove or replace `torsion_trivial : True := by trivial`.
4. Keep a single fix path. PR #33 is explicitly on hold for the author's choice among #32/#33/#34. Do not merge competing Curve 3936.b1 PRs on top of each other.
5. After the author chooses, merge only when official kernel-certificate, Lean certificate and truth-gate are green on that commit (event `push` or the official PR checks, same SHA, `lake-manifest.json` sha256 matching the repo, no “declaration uses sorry”, no scan exclusions, `#print axioms` only `propext` / `Classical.choice` / `Quot.sound`).
6. After `main` is green again, the new `SemanticsPartA.lean` locks (Theorem E, E-shapes, omega4) still need that green truth-gate before anyone cites them as kernel-checked correspondences.
7. Do not state that the two-repeated-prime branch is closed. `R2S2TEmpty` and `R2S2TUEmpty` remain open. Do not state that every single-repeated residual is closed: `ω(V) ≥ 3` (H3) remains open.

---

## Blocking a Theorem E Zenodo update

- Current `main` fails the hard gate, so no official certificate may be uploaded for `b3801c74`.
- The Theorem E mathematics requested for the paper (`r2st_empty`, `r3s_empty`, `omega4_constraints`, Theorem E (i)–(v) and the shape classification) was already certified at `7690f248` (runs 45479613162 and 45479612386). That is not new work on a later green main.
- The two-repeated-prime branch is not closed in Lean. A draft that says the single-repeated branch is closed must restrict that claim to cofactor ω 1 or 2, or it overclaims.
- `SemanticsPartA` intended-correspondence theorems for Theorem E have no official green run.
- PRs #32–#34 are still running; re-audit if one goes green and is merged to `main`.


---

## Addendum (t498u) — both branches claimed complete; quadratic-discriminant attack

**Written:** 30 November 2026, 5:27 PM America/Chicago (CST).
**Scope added:** locate a claimed completion of both Theorem E branches, a new quadratic-discriminant attack on `N = r₁² r₂² t` with an expanded quadratic in `S = r₁ + r₂`, and Lean fragments for a cubic lock, a 2-adic lock, and excess bounds. Search was over every remote branch of `BenFrohman/p2q-jumps-lean` after `git fetch --prune`, the three open PRs (#32, #33, #34), the working tree at `/workspace/p2q-theorem-e-sync-2026-11-30/repo`, and today's local p2q workdirs. Still no local `lake build`, no TeX build, no Zenodo writes.

**The claim that both branches are complete is not supported by the repository.** The hard-gate verdict on current `main` remains **FAIL** (`b3801c74`, official runs 46129961655 / 46129961513 / 46129961638). No new official green run has appeared. No open or merged PR proves `R2S2TEmpty` or `R2S2TUEmpty`.

### Declarations requested or implied by t498u

| Name / content | Where | Status | CI on a commit that contains it |
|---|---|---|---|
| Emptiness of the two-repeated-prime shapes (`N ≠ r₁² r₂² t` and `N ≠ r₁² r₂² t u`) | `R2S2TEmpty` (`ThreeRegimes.lean:133`), `R2S2TUEmpty` (`H2Reduction.lean:24`), and the local wrapper `TheoremETwoRep` (see below) | **open proposition** (`def`, no proof). The module header of `R2S2T.lean` and `NOTES/r2s2t_status.md` (16 Nov 2026) both state that `r² s² t` remains open. | The *definitions* are on `main` and were present at last-green `7690f248` (kernel [45479612386](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/45479612386), Lean certificate [45479613162](https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/45479613162)). Those runs certify the constraint lemmas, not emptiness. Current `main` CI is red. |
| Quadratic-discriminant attack on `N = r₁² r₂² t`; expanded quadratic in `S = r₁ + r₂` | **absent** from every remote branch, every open PR, and every tracked file. No Lean declaration, no TeX section, no script implements an expanded quadratic in `S = r₁ + r₂` for this shape. | **absent** | no commit, no CI |
| Strategy note only | `NOTES/r2s2t_status.md:24` | Not a proof. The note says any proof of emptiness “must use arithmetic (integrality of `t` and `q`, or that `r, s` are the roots of `x² − (r+s)x + rs` with a square discriminant)”, and records that real (non-integral) solutions exist, so size inequalities do not close the shape. | File is on `main` and at `7690f248`. |
| Complementary-discriminant proofs for *other* shapes | `theorem28_discriminant` / `theorem28_holds` (`ClosedShapes.lean`) for `N = r s t`; written discriminant argument for `r² s t` in `NOTES/R3_closure.md` (already superseded in Lean by `r2st_empty`) | proved for those shapes (7690f248 cert for `theorem28_holds` and `r2st_empty`). These are not an attack on `N = r₁² r₂² t`. | `7690f248` runs 45479612386 / 45479613162 |
| Cubic lock | No declaration named `cubic_lock` on any GitHub ref. The content is `P2qJumps.theoremE_v` (`TheoremsBE.lean:129`): `r³ ∣ N` implies `r² ∣ L(p) = p³ − p² − 12`. | **proved (7690f248 cert)**; `#print axioms`: only `propext`, `Classical.choice`, `Quot.sound`. | `7690f248` runs 45479612386 / 45479613162 |
| `cubic_lock_of_r3_dvd`, `a_ge_four_impossible`, `theorem_E_single_rep`, `theorem_E_single_rep'` | Untracked local file only: `/workspace/p2q-theorem-e-sync-2026-11-30/repo/P2qJumps/TheoremESingleRep.lean` (139 lines). Not on any remote branch and not in a PR. The file is a thin wrapper: `cubic_lock_of_r3_dvd` is `theoremE_v`, `a_ge_four_impossible` is `theoremE_i`, and `theorem_E_single_rep` packages `N_ne_ras`, `N_ne_r2st` and `r3st_empty` for `ω(V) ∈ {1,2}`. The same file defines `TheoremETwoRep : Prop := R2S2TEmpty ∧ R2S2TUEmpty` and states that the two-repeated-prime branch is **open**. | **proved in an untracked local wrapper, uncertified**; two-rep part is a named hypothesis. No `sorry` in the file. | **no CI** — the file is not in the repository |
| 2-adic lock | No declaration named `two_adic_lock` / `2-adic lock` on any GitHub ref. Closest certified results are `P2qJumps.H3_twoAdic` and `P2qJumps.H3_of_mod4` (`H3TwoAdic.lean:24, 63`), and `P2qJumps.theoremF` / `theoremF_v2`. `H3_twoAdic` is a necessary condition for an H3 counterexample (`R(N) ≠ ∅` and `j(N) ≥ 3`): `2^{j-1} ∣ T(p)` and `p ≡ 3 (mod 4)`; H3 holds for `p ≡ 1 (mod 4)`. The file header states “H3 itself is not proved here.” This is not an emptiness proof of `N = r₁² r₂² t`. | **proved (7690f248 cert)** as those named theorems, not as a 2-adic lock closing the two-rep branch. Axioms: only `propext`, `Classical.choice`, `Quot.sound`. | `7690f248` runs 45479612386 / 45479613162 |
| Excess bounds | **absent**. The string `excess` does not occur in the repository (Lean, NOTES, or paper TeX). No declaration, no fragment. | **absent** | no commit, no CI |

### What this means for a v1.5 draft

- The single-repeated-prime branch with cofactor `ω(V) ∈ {1,2}` is already certified at `7690f248`. A packaged theorem under the name `theorem_E_single_rep` exists only as an untracked local file and has no official run.
- The two-repeated-prime branch is **not** closed. `R2S2TEmpty` and `R2S2TUEmpty` are still unproved. A quadratic-discriminant attack in `S = r₁ + r₂` is not in the Lean sources, on any branch or PR.
- `ω(V) ≥ 3` (H3) remains open except for the conditional 2-adic constraint `H3_twoAdic` / `H3_of_mod4`.
- A paper that states Theorem E is complete in both branches, or that a quadratic-discriminant attack has been formalized, would overclaim. The hard gate does not pass for any commit that could support that wording.

Github Actions: if the quadratic-discriminant attack, 2-adic lock, or excess bounds exist as Lean fragments outside this repo, they need to be committed, proved without `sorry` or `native_decide`, and given an official green kernel-certificate, Lean-certificate and truth-gate before they can be cited as kernel-checked. Do not treat the untracked `TheoremESingleRep.lean` wrappers as a certificate, and do not mark `TheoremETwoRep` as proved.

