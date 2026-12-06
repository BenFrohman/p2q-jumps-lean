/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import P2qJumps.StripExt.Chunk00
import P2qJumps.StripExt.Chunk01
import P2qJumps.StripExt.Chunk02
import P2qJumps.StripExt.Chunk03
import P2qJumps.StripExt.Chunk04
import P2qJumps.StripExt.Chunk05
import P2qJumps.StripExt.Chunk06
import P2qJumps.StripExt.Chunk07
import P2qJumps.StripExt.Chunk08
import P2qJumps.StripExt.Chunk09
import P2qJumps.StripExt.Chunk10
import P2qJumps.StripExt.Chunk11
import P2qJumps.StripExt.Chunk12
import P2qJumps.StripExt.Chunk13
import P2qJumps.StripExt.Chunk14
import P2qJumps.StripExt.Chunk15

/-!
# Strip extension: primes `10000 ≤ p ≤ 20000`

For every prime `10000 ≤ p ≤ 20000`, no prime `r > p` has `r^2 ∣ L(p) = p^3 - p^2 - 12`.
Together with `P2qJumps.Cert.strip_le_10000` this gives the strip (and hence wide R2) for all
primes `5 ≤ p ≤ 20000`. Assembled from the sharded chunks by
`.github/workflows/strip-ext-sharded.yml`. It does not close wide R2 for `p > 20000`.
-/

namespace P2qJumps.Cert

/-- **Strip, `10000 ≤ p ≤ 20000`.** -/
theorem strip_10000_20000 {p : ℕ} (hp : p.Prime) (hp5 : 5 ≤ p) (hlo : 10000 ≤ p)
    (hle : p ≤ 20000) : ∀ r : ℕ, r.Prime → p < r → ¬ ((r : ℤ) ^ 2 ∣ Lpoly p) := by
  by_cases h00 : p < 10625
  · exact gstripLoop_sound 625 10000 cert_strip_ext_00 p hp hp5 (by omega) (by omega)
  by_cases h01 : p < 11250
  · exact gstripLoop_sound 625 10625 cert_strip_ext_01 p hp hp5 (by omega) (by omega)
  by_cases h02 : p < 11875
  · exact gstripLoop_sound 625 11250 cert_strip_ext_02 p hp hp5 (by omega) (by omega)
  by_cases h03 : p < 12500
  · exact gstripLoop_sound 625 11875 cert_strip_ext_03 p hp hp5 (by omega) (by omega)
  by_cases h04 : p < 13125
  · exact gstripLoop_sound 625 12500 cert_strip_ext_04 p hp hp5 (by omega) (by omega)
  by_cases h05 : p < 13750
  · exact gstripLoop_sound 625 13125 cert_strip_ext_05 p hp hp5 (by omega) (by omega)
  by_cases h06 : p < 14375
  · exact gstripLoop_sound 625 13750 cert_strip_ext_06 p hp hp5 (by omega) (by omega)
  by_cases h07 : p < 15000
  · exact gstripLoop_sound 625 14375 cert_strip_ext_07 p hp hp5 (by omega) (by omega)
  by_cases h08 : p < 15625
  · exact gstripLoop_sound 625 15000 cert_strip_ext_08 p hp hp5 (by omega) (by omega)
  by_cases h09 : p < 16250
  · exact gstripLoop_sound 625 15625 cert_strip_ext_09 p hp hp5 (by omega) (by omega)
  by_cases h10 : p < 16875
  · exact gstripLoop_sound 625 16250 cert_strip_ext_10 p hp hp5 (by omega) (by omega)
  by_cases h11 : p < 17500
  · exact gstripLoop_sound 625 16875 cert_strip_ext_11 p hp hp5 (by omega) (by omega)
  by_cases h12 : p < 18125
  · exact gstripLoop_sound 625 17500 cert_strip_ext_12 p hp hp5 (by omega) (by omega)
  by_cases h13 : p < 18750
  · exact gstripLoop_sound 625 18125 cert_strip_ext_13 p hp hp5 (by omega) (by omega)
  by_cases h14 : p < 19375
  · exact gstripLoop_sound 625 18750 cert_strip_ext_14 p hp hp5 (by omega) (by omega)
  exact gstripLoop_sound 626 19375 cert_strip_ext_15 p hp hp5 (by omega) (by omega)

end P2qJumps.Cert

#print axioms P2qJumps.Cert.strip_10000_20000
