/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import P2qJumps.H1
import P2qJumps.ClosedShapes

/-!
# Unconditional forms of theorems that still take `H1` or `Theorem28` as a hypothesis

The named Props `H1` (`P2qJumps/ImpliesCorrected.lean`) and `Theorem28`
(`P2qJumps/Statement.lean`) are proved in this repository (`H1_holds`,
`theorem28_holds`). Exactly two theorems still take one of them as a hypothesis:

* `implies_corrected_of_H1 (h1 : H1) : Conjecture3 ↔ H2 ∧ H3`;
* `theorem28_from_paper (h : Theorem28) … : p ^ 2 * q + 12 ≠ r * s * t`.

The theorems below cite those proofs and drop the corresponding hypothesis. The original
conditional statements and the locked statements are unchanged. For `H1`, the same
unconditional conclusion was already recorded as `conjecture_iff_H2_H3`
(`P2qJumps/H1.lean`); `implies_corrected_unconditional` restates it in the release form.
Nothing here proves `H2`, `H3` or Conjecture 3, which remain open.
-/

namespace P2qJumps

/-- **Proved, no hypothesis Props.** `Conjecture3 ↔ H2 ∧ H3`, obtained from
`implies_corrected_of_H1` by citing `H1_holds`. -/
theorem implies_corrected_unconditional : Conjecture3 ↔ H2 ∧ H3 :=
  implies_corrected_of_H1 H1_holds

/-- **Proved, no hypothesis Props.** If both jumps hold at `n = p ^ 2 * q`, then
`N = n + 12` is not a product of three distinct primes, obtained from
`theorem28_from_paper` by citing `theorem28_holds`. -/
theorem theorem28_from_paper_unconditional {p q r s t : ℕ}
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (hs : s.Prime) (ht : t.Prime)
    (hpq : p ≠ q) (hrs : r ≠ s) (hrt : r ≠ t) (hst : s ≠ t) (hJ : Jumps (p ^ 2 * q)) :
    p ^ 2 * q + 12 ≠ r * s * t :=
  theorem28_from_paper theorem28_holds hp hq hr hs ht hpq hrs hrt hst hJ

end P2qJumps
