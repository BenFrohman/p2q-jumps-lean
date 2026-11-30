# Theorem E (H2 classification): Lean status — 30 Nov 2026, 5:35 PM CT (America/Chicago)

Read-only findings, BenFrohman/p2q-jumps-lean. Last green main: 7690f248 (runs 45479613162, 45479612386; Lean 4.26.0).
HEAD main b3801c7 is red. PR 32 head 5d310ec: CI in progress at time of writing.

## Requested names
`theorem_E_single_rep`, `a_ge_four_impossible`, `cubic_lock_of_r3_dvd` do NOT exist anywhere on the box
(rg over / for *.lean, all of /workspace and /home/box, and `git log --all -S` in the repo: zero hits).
No source for them was found. Their mathematical content is already kernel-proved under other names (below).
The sync PR adds them as genuine theorems in a NEW file `P2qJumps/TheoremESingleRep.lean`, each proved
from the certified lemmas below (no sorry / native_decide / new axioms). They are NOT certified until a green
official CI run on the PR commit.

## Single-repeated-prime branch (H2 scope: one repeated prime r, j(N) ∈ {1,2})
Shapes: N = r^a·V, V squarefree, gcd(r,V)=1, ω(V) ∈ {1,2}.
| content | existing Lean name | file:line (main) | in green cert 7690f248 print-axioms |
|---|---|---|---|
| a ≥ 4 impossible (E(i)) | `P2qJumps.theoremE_i` | P2qJumps/TheoremsBE.lean:60 (core `P2qExclusions.theoremE_i` Ext/Exclusions/TheoremE.lean:306) | yes, standard 3 axioms |
| r^3 ∣ N ⇒ r^2 ∣ L(p)=p^3−p^2−12 (E(v), "cubic lock") | `P2qJumps.theoremE_v` | P2qJumps/TheoremsBE.lean:129 | yes |
| ω(V)=1: N ≠ r^a s, a ≥ 2 (Theorem A) | `P2qJumps.N_ne_ras` | P2qJumps/TheoremA.lean:62 | yes |
| ω(V)=2, a=2: N ≠ r^2 s t | `P2qJumps.N_ne_r2st` | P2qJumps/ClosedLedger.lean:319 (also `r2st_empty` Main.lean:92, needs r,s,t ≥ 5) | yes |
| ω(V)=2, a=3: N ≠ r^3 s t | `P2qJumps.r3st_empty` | P2qJumps/R3ST.lean:217 | yes |
| shape classification (Theorem E final sentence) | `P2qJumps.theoremE_shapes` | P2qJumps/ThmEShapes.lean:45 | yes |
Verdict: every single-repeated-prime shape with j ∈ {1,2} is excluded by certified theorems (0 sorry, axioms
propext/Classical.choice/Quot.sound, run 45479613162 @ 7690f248). There was no single packaged theorem
stating the branch; `H2_of_shapes` (H2Reduction.lean:70, certified) does the case split inline.
Scope caveat: with j ≥ 3 (r^2·V, ω(V) ≥ 3) this is H3, still OPEN. "Completed" applies only to j ∈ {1,2}.

## Two-repeated-prime branch: OPEN
- `R2S2TEmpty` (ThreeRegimes.lean:133, N ≠ r^2 s^2 t) — def, no proof. Open.
- `R2S2TUEmpty` (H2Reduction.lean:24, N ≠ r^2 s^2 t u) — def, no proof. Open.
- `H2_of_shapes : R2S2TEmpty → R2S2TUEmpty → H2` (H2Reduction.lean:70) — proved, certified (conditional).
- Proved constraints: `theoremE_ii` (q > 5p^2−4p−3), `theoremE_iii` (≤ 2 repeated primes), `theoremE_iv`/`theoremE_iv_dvd`
  (exponents both 2, r1 r2 ∣ L(p)), `r2s2t_rs_dvd_L`, `threeRegimes_iff_r2s2t` — all in cert 7690f248.
- `h2_p_lt_1e6` (H2K.lean:57): H2 for p < 10^6 via `decide +kernel` checker — exists on main; in cert 7690f248 print-axioms (standard 3 axioms).
- NOTES/r2s2t_status.md: real-variable scans show size inequalities alone cannot close r^2 s^2 t.

## Truth Gate
- Main lock `Semantics.lean` (Theorem L): paper_claim is an independent transcription with quote + sha256; not an alias.
- `SemanticsPartA.lean` (incl. `paper_claim_theoremE` / `intended_correspondence_theoremE`, lines 370–440) was merged
  via PR 19 whose checks ALL FAILED; it is not in 7690f248. So the Theorem E lock has never passed an official green run.
  paper_claim_theoremE is written with φ/σ directly, formal side uses `Jumps`; not an alias. No lock exists yet for
  the single-rep branch statement; the PR adds `paper_claim_theoremE_single_rep` + correspondence.
