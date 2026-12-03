The identity is elementary linear algebra.

Expanding both sides yields the same linear polynomial 137984q + 33792. The multipliers 2405 and 899 are the unique solution of the 2x2 system
57x + y = 137984, 69x - 147y = 33792.

The calculation 8448x = 20317440 implies x = 2405, y = 137984 - 137085 = 899 is exact. Because the identity holds for every integer q, it imposes no new Diophantine obstruction by itself; it is a convenient exact upper bound for the abundancy ratio when p=7 and q≥147.

In the paper this bound is used only as a pruning step inside the finite boxes for p=7. The residual regimes R2, R3, and ω(N)≥4 remain open. The zero-import Lean theorems already encode the identity.

Canonical Reference Map (PhiSigmaBox/Certificate.lean):
- Single-File Structure: Everything lives inside PhiSigmaBox/Certificate.lean.
- Exact names: sumFrom, sigma, sigmaForm, phiForm, IsSix, IsPhiSigmaHit, BoxEmpty.
- BoxEmpty 7 6, BoxEmpty 7 7, BoxEmpty 7 8 remain definitions.
