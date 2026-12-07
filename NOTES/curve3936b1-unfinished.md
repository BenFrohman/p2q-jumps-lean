# Curve 3936.b1: unfinished statements (NOT PROVED)

> **Update after merging `main` (3 Dec 2026, America/Chicago).** `main` now builds the library
> `Curve3936b1` at the repository root (`Curve3936b1/*.lean`, `Curve3936b1.lean`,
> `Curve3936b1Complete.lean`), including `ArithmeticCore`, `DenominatorForm`, `DenominatorGrowth`
> and `SexticJacobian`, and `P2qJumps/Curve3936Torsion.lean` proves the former `sorry` statements.
> This branch adopted that layout and dropped its own moved copies under `P2qJumps/Curve3936b1*`.
> The items below are therefore kept only as a historical record of what this branch moved out of
> the sources on 2026-11-30; items 1 to 7 are not unfinished on the merged tree. Item 8 and the
> doubling-step lemmas of `P2qJumps/Curve3936Finite.lean` are unchanged. E(ℚ)_tors = {O} remains
> NOT proved by that route (Nagell–Lutz is not in Mathlib); update 7 Dec 2026: it is now proved by a different route, `P2qJumps.Curve3936TorsionTrivial.torsion_trivial` (see `NOTES/curve3936-torsion-plan.md`), pending the CI kernel certificate.

Status: **UNFINISHED. Nothing in this file is proved or machine-checked.** These are the
statements that were committed on 2026-11-25 (America/Chicago) on branch
`feat/curve-3936b1-nagell-lutz` with `sorry`, or as a placeholder, or in a file that does not
compile. They were moved out of the Lean sources on 2026-11-30 so the branch contains no `sorry`,
as Benjamin Stanley Frohman requested. The statements are quoted verbatim from the files and
commits named below. Do not cite any of them as results.

## 1. `Curve3936b1.lean` line 49 (commit 55c088b), `sorry`

```lean
theorem no_integral_point_of_y_sq_dvd_disc (x y : ℤ)
    (hcurve : y ^ 2 = x ^ 3 - x ^ 2 - 12)
    (hdvd : y = 0 ∨ y ^ 2 ∣ (-62976 : ℤ)) : False := by
  -- The exhaustive check over the finite candidate set is kernel-verified by decide
  -- on the list deltaCandidates. The proof is the standard finite search.
  sorry
```

The same content is proved, without `sorry`, as
`P2qJumps.Curve3936.no_point_y_zero_or_sq_dvd_delta` in `P2qJumps/Curve3936Finite.lean`
(statement `¬ (y = 0 ∨ y ^ 2 ∣ 62976)`; note `y ^ 2 ∣ -62976 ↔ y ^ 2 ∣ 62976`).

## 2. `Curve3936b1.lean` line 56 (commit 55c088b), `sorry`

```lean
/-- Every rational point has x-denominator a square and y-denominator a cube. -/
theorem rat_den_square_cube {x y : ℚ} (hcurve : y ^ 2 = x ^ 3 - x ^ 2 - 12) :
    ∃ d : ℕ, 1 ≤ d ∧ x.den = d ^ 2 ∧ y.den = d ^ 3 := by
  -- The proof via clearing denominators and the cube=square lemma is standard.
  -- It is recorded here as the structural form of the denominators.
  sorry
```

## 3. `Curve3936b1Complete.lean` line 46 (commit b18bbdb), `sorry`

```lean
theorem cubic_no_rat_root (x : ℚ) : x ^ 3 - x ^ 2 - 12 ≠ 0 := by
  intro h0
  -- Finite check on possible integer candidates after clearing denominators
  sorry
```

## 4. `P2qJumps/Curve3936Torsion.lean` line 34 (commit d60b728), `sorry`

```lean
/-- No rational roots of the cubic, so no 2-torsion. -/
theorem cubic_no_rat_root (x : ℚ) : x ^ 3 - x ^ 2 - 12 ≠ 0 := by
  sorry -- finite check on possible denominators; to be completed with the existing exclusion
```

## 5. `P2qJumps/Curve3936Torsion.lean` line 40 (commit d60b728), `sorry`

```lean
/-- Multiplicative height growth under doubling. -/
theorem mulHeight_two_nsmul_ge {x y : ℚ} (hns : E.Nonsingular x y) :
    (max x.num.natAbs x.den) ^ 4 ≤ max ((x ^ 4 + 96 * x - 48) / (4 * y ^ 2)).num.natAbs
      ((x ^ 4 + 96 * x - 48) / (4 * y ^ 2)).den * (2 ^ 38 * 1968 ^ 2) := by
  sorry -- reduced-denominator analysis of the duplication formula
```

## 6. `P2qJumps/Curve3936Torsion.lean` lines 42–44 (commit d60b728), placeholder

Removed because a theorem named `torsion_trivial` that proves `True` could be read as the torsion
result. It proves nothing about the curve.

```lean
/-- The totient collapse and finite verification remain to be completed against the Point API. -/
theorem torsion_trivial : True := by
  trivial -- placeholder; the full argument is the composition of the above lemmas
```

The real target is still
`torsion_trivial (P : E.Point) (hP : IsOfFinOrder P) : P = 0` on Mathlib's
`WeierstrassCurve.Affine.Point`; see `NOTES/curve3936-torsion-plan.md`.

## 7. `Curve3936b1/SexticJacobian.lean` (commit e5a88c1), does not compile

Moved whole to `NOTES/unverified-SexticJacobian.lean.txt`. With Lean v4.26.0 and Mathlib
2df2f01 it fails: `jacPoincare` depends on `Polynomial.semiring`, which has no executable code,
and `decide` cannot evaluate `Polynomial.coeff`, so the claimed values
`hTotal 4 = 1`, `hTotal 3 = 426`, `hPrim 2 = 1751`, `hTotal 2 = 1752` are NOT machine-verified
(the commit message "h^{2,2}_prim = 1751 by decide" is not true of this file). A provable version
would need a computable coefficient function (for example list convolution) together with a proof
that it agrees with `Polynomial.coeff`. This file is unrelated to curve 3936.b1.

## 8. Claimed in a commit message but not present in any file

Commit 3aafe89 says "fourth-power lower bound (multHeight x)^4 ≤ 700608 * multHeight x₂". No
such theorem is in `Curve3936b1/HeightDuplication.lean`; the file ends with the comment
"Upper bound and lower bound theorems follow the same pattern as previously verified. The full
file is as provided by the user." Only the two Sylvester identities there are proved.

## Other changes made in the same commit (no statement weakened)

- The remaining Lean content was moved under `P2qJumps/` with distinct namespaces so all of it is
  imported by `P2qJumps.lean` (the root files reused `Curve3936b1.E` and would clash):
  `P2qJumps.Curve3936b1`, `P2qJumps.Curve3936b1Complete`,
  `P2qJumps.Curve3936b1.DenominatorGrowth`, `P2qJumps.Curve3936b1.HeightDuplication`.
- Headers now follow the repo rule (copyright first, module docstring after the imports).
- Compile fixes: `Curve3936Height.lean`, `Curve3936HeightDuplication.lean` and
  `Curve3936b1/DenominatorGrowth.lean` now `import Mathlib` (ℝ, `abs_pow`, `positivity` were
  missing); the proofs of `doubling_x_formula` and of the triangle-inequality steps in
  `dup_upper_bounds` were rewritten because the original tactic scripts did not close the goals.
  The statements are unchanged.
- Still unverified prose: the docstring of `Curve3936Height.lean` says "for y² = x³ - x² - 12 one
  may take C = 3", and `noRationalPointWithDenLe14` only checks `2 ≤ d ∧ d ≤ 14`, not any point.
