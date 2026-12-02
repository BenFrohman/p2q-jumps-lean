# Curve 3936.b1: unfinished statements (NOT PROVED)

Copyright (c) 2026 Benjamin Stanley Frohman. Licensed under Apache-2.0 as described
in the file LICENSE. This note is not a certificate and proves nothing.

Status: **UNFINISHED. Nothing in this file is proved or machine-checked.** These
statements were on `main` (`b3801c74`) as `sorry`, as a `True` placeholder, or as a
`decide` lemma that does not close. They were moved out of the Lean sources so `main`
contains no `sorry`, as Benjamin Stanley Frohman requested. Do not cite any of them
as results.

## 1. `Curve3936b1.lean`, `sorry`

```lean
theorem no_integral_point_of_y_sq_dvd_disc (x y : ℤ)
    (hcurve : y ^ 2 = x ^ 3 - x ^ 2 - 12)
    (hdvd : y = 0 ∨ y ^ 2 ∣ (-62976 : ℤ)) : False := by
  -- The exhaustive check over the finite candidate set is kernel-verified by decide
  -- on the list deltaCandidates. The proof is the standard finite search.
  sorry
```

A related lemma, without `sorry`, is
`P2qJumps.Curve3936.no_point_y_zero_or_sq_dvd_delta` in `P2qJumps/Curve3936Finite.lean`.

## 2. `Curve3936b1.lean`, `sorry`

```lean
/-- Every rational point has x-denominator a square and y-denominator a cube. -/
theorem rat_den_square_cube {x y : ℚ} (hcurve : y ^ 2 = x ^ 3 - x ^ 2 - 12) :
    ∃ d : ℕ, 1 ≤ d ∧ x.den = d ^ 2 ∧ y.den = d ^ 3 := by
  -- The proof via clearing denominators and the cube=square lemma is standard.
  -- It is recorded here as the structural form of the denominators.
  sorry
```

## 3. `Curve3936b1Complete.lean`, `sorry`

```lean
theorem cubic_no_rat_root (x : ℚ) : x ^ 3 - x ^ 2 - 12 ≠ 0 := by
  intro h0
  -- Finite check on possible integer candidates after clearing denominators
  sorry
```

## 4. `P2qJumps/Curve3936Torsion.lean`, `sorry`

```lean
/-- No rational roots of the cubic, so no 2-torsion. -/
theorem cubic_no_rat_root (x : ℚ) : x ^ 3 - x ^ 2 - 12 ≠ 0 := by
  sorry -- finite check on possible denominators; to be completed with the existing exclusion
```

## 5. `P2qJumps/Curve3936Torsion.lean`, `sorry`

```lean
/-- Multiplicative height growth under doubling. -/
theorem mulHeight_two_nsmul_ge {x y : ℚ} (hns : E.Nonsingular x y) :
    (max x.num.natAbs x.den) ^ 4 ≤ max ((x ^ 4 + 96 * x - 48) / (4 * y ^ 2)).num.natAbs
      ((x ^ 4 + 96 * x - 48) / (4 * y ^ 2)).den * (2 ^ 38 * 1968 ^ 2) := by
  sorry -- reduced-denominator analysis of the duplication formula
```

## 6. `P2qJumps/Curve3936Torsion.lean`, placeholder

Removed because a theorem named `torsion_trivial` that proves `True` could be read as
the torsion result. It proves nothing about the curve.

```lean
/-- The totient collapse and finite verification remain to be completed against the Point API. -/
theorem torsion_trivial : True := by
  trivial -- placeholder; the full argument is the composition of the above lemmas
```

## 7. `Curve3936b1/HeightBox.lean`, `decide` does not close

Moved whole to `NOTES/unverified-HeightBox.lean.txt`. On the merge of PR #33 with
`main`, CI failed with:

```
error: Curve3936b1/HeightBox.lean:38:2: Tactic `decide` failed for proposition
  heightBoxCheck = true
```

The finite box check is therefore not machine-verified. The argument that every
torsion point satisfies the bound was already marked as not included in that file.

## 8. `Curve3936b1/SexticJacobian.lean`, does not compile

Moved whole to `NOTES/unverified-SexticJacobian.lean.txt`, as on the
`feat/curve-3936b1-nagell-lutz` branch. With Lean v4.26.0 and Mathlib,
`jacPoincare` depends on `Polynomial.semiring`, which has no executable
code, and `decide` cannot evaluate `Polynomial.coeff`, so the claimed
values `hTotal 4 = 1`, `hTotal 3 = 426`, `hPrim 2 = 1751`,
`hTotal 2 = 1752` are NOT machine-verified. A provable version would
need a computable coefficient function (for example list convolution)
together with a proof that it agrees with `Polynomial.coeff`. This file
is unrelated to curve 3936.b1.

## 9. `Curve3936b1/ArithmeticCore.lean`, does not compile

Moved whole to `NOTES/unverified-ArithmeticCore.lean.txt`. A single-module
`lake build P2qJumps.Curve3936b1.ArithmeticCore` failed with:

```
error: P2qJumps/Curve3936b1/ArithmeticCore.lean:33:17: Unknown constant `Rat.natCast_den`
error: P2qJumps/Curve3936b1/ArithmeticCore.lean:35:31: failed to prove positivity/nonnegativity/nonzeroness
error: P2qJumps/Curve3936b1/ArithmeticCore.lean:60:48: No goals to be solved
error: P2qJumps/Curve3936b1/ArithmeticCore.lean:60:4: unsolved goals
case left
a : ℤ
h : a ^ 3 - a ^ 2 - 12 = 0
hlt : ¬-3 ≤ a
this : a ≤ -4
⊢ False
error: P2qJumps/Curve3936b1/ArithmeticCore.lean:61:47: No goals to be solved
error: P2qJumps/Curve3936b1/ArithmeticCore.lean:61:4: unsolved goals
case right
a : ℤ
h : a ^ 3 - a ^ 2 - 12 = 0
hgt : ¬a ≤ 3
this : 4 ≤ a
⊢ False
```

The statements were not rewritten.

## 10. `Curve3936b1/DenominatorForm.lean`, does not compile

Moved whole to `NOTES/unverified-DenominatorForm.lean.txt`. A single-module
`lake build P2qJumps.Curve3936b1.DenominatorForm` failed with:

```
error: P2qJumps/Curve3936b1/DenominatorForm.lean:35:17: Unknown constant `Rat.natCast_den`
error: P2qJumps/Curve3936b1/DenominatorForm.lean:37:31: failed to prove positivity/nonnegativity/nonzeroness
```

The statements were not rewritten.

## 11. `Curve3936b1/DenominatorGrowth.lean`, does not compile

Moved whole to `NOTES/unverified-DenominatorGrowth.lean.txt`. A single-module
`lake build P2qJumps.Curve3936b1.DenominatorGrowth` failed with:

```
error: P2qJumps/Curve3936b1/DenominatorGrowth.lean:42:2: ring failed, ring expressions not equal
x y : ℚ
hcurve : y ^ 2 = x ^ 3 - x ^ 2 - 12
hy0 : y ≠ 0
hy2 : 4 * y ^ 2 ≠ 0
⊢ 240 + (-(x * 480) - x * y ^ 2 * 40) + (x ^ 2 * 20 - x ^ 3 * 60) + x ^ 4 * 40 + y ^ 2 * 20 = 0
```

The statement of `doubling_x_formula` was not rewritten.

## 12. Claimed in a commit message but not present in any file

Commit 3aafe89 says "fourth-power lower bound (multHeight x)^4 ≤ 700608 * multHeight x₂".
No such theorem is in `P2qJumps/Curve3936b1/HeightDuplication.lean`; the file ends with
the comment "Upper bound and lower bound theorems follow the same pattern as previously
verified. The full file is as provided by the user." Only the two Sylvester identities
there are proved.

## Other changes (no statement weakened)

The remaining Lean content of the uncovered root `Curve3936b1*` files that compiled
under a single-module check was moved under `P2qJumps/` with distinct namespaces so
the modules can be imported together without clashing on `Curve3936b1.E` and the
shared resultant identities:

- `P2qJumps.Curve3936b1`
- `P2qJumps.Curve3936b1Complete`
- `P2qJumps.Curve3936b1.FiniteExclusion`
- `P2qJumps.Curve3936b1.HeightDuplication`

Headers follow the repo rule (copyright first, module docstring after the imports).
