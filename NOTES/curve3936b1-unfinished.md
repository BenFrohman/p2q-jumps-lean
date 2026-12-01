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
