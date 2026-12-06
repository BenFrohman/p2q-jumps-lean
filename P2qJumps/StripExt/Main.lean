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
import P2qJumps.StripExt.Chunk16
import P2qJumps.StripExt.Chunk17
import P2qJumps.StripExt.Chunk18
import P2qJumps.StripExt.Chunk19
import P2qJumps.StripExt.Chunk20
import P2qJumps.StripExt.Chunk21
import P2qJumps.StripExt.Chunk22
import P2qJumps.StripExt.Chunk23
import P2qJumps.StripExt.Chunk24
import P2qJumps.StripExt.Chunk25
import P2qJumps.StripExt.Chunk26
import P2qJumps.StripExt.Chunk27
import P2qJumps.StripExt.Chunk28
import P2qJumps.StripExt.Chunk29
import P2qJumps.StripExt.Chunk30
import P2qJumps.StripExt.Chunk31
import P2qJumps.StripExt.Chunk32
import P2qJumps.StripExt.Chunk33
import P2qJumps.StripExt.Chunk34
import P2qJumps.StripExt.Chunk35
import P2qJumps.StripExt.Chunk36
import P2qJumps.StripExt.Chunk37
import P2qJumps.StripExt.Chunk38
import P2qJumps.StripExt.Chunk39
import P2qJumps.StripExt.Chunk40
import P2qJumps.StripExt.Chunk41
import P2qJumps.StripExt.Chunk42
import P2qJumps.StripExt.Chunk43
import P2qJumps.StripExt.Chunk44
import P2qJumps.StripExt.Chunk45
import P2qJumps.StripExt.Chunk46
import P2qJumps.StripExt.Chunk47

/-!
# Strip extension: primes `10000 ≤ p ≤ 100000`

For every prime `10000 ≤ p ≤ 100000`, no prime `r > p` has `r^2 ∣ L(p) = p^3 - p^2 - 12`.
Together with `P2qJumps.Cert.strip_le_10000` this gives the strip (and hence wide R2) for all
primes `5 ≤ p ≤ 100000`. Assembled from the sharded chunks by
`.github/workflows/strip-ext-sharded.yml`. It does not close wide R2 for `p > 100000`.
-/

namespace P2qJumps.Cert

/-- **Strip, `10000 ≤ p ≤ 20000`.** No prime `r > p` has `r^2 ∣ L(p)`. -/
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

/-- **Strip, `20000 ≤ p ≤ 100000`.** No prime `r > p` has `r^2 ∣ L(p)`. -/
theorem strip_20000_100000 {p : ℕ} (hp : p.Prime) (hp5 : 5 ≤ p) (hlo : 20000 ≤ p)
    (hle : p ≤ 100000) : ∀ r : ℕ, r.Prime → p < r → ¬ ((r : ℤ) ^ 2 ∣ Lpoly p) := by
  by_cases h16 : p < 22500
  · exact gstripLoop_sound 2500 20000 cert_strip_ext_16 p hp hp5 (by omega) (by omega)
  by_cases h17 : p < 25000
  · exact gstripLoop_sound 2500 22500 cert_strip_ext_17 p hp hp5 (by omega) (by omega)
  by_cases h18 : p < 27500
  · exact gstripLoop_sound 2500 25000 cert_strip_ext_18 p hp hp5 (by omega) (by omega)
  by_cases h19 : p < 30000
  · exact gstripLoop_sound 2500 27500 cert_strip_ext_19 p hp hp5 (by omega) (by omega)
  by_cases h20 : p < 32500
  · exact gstripLoop_sound 2500 30000 cert_strip_ext_20 p hp hp5 (by omega) (by omega)
  by_cases h21 : p < 35000
  · exact gstripLoop_sound 2500 32500 cert_strip_ext_21 p hp hp5 (by omega) (by omega)
  by_cases h22 : p < 37500
  · exact gstripLoop_sound 2500 35000 cert_strip_ext_22 p hp hp5 (by omega) (by omega)
  by_cases h23 : p < 40000
  · exact gstripLoop_sound 2500 37500 cert_strip_ext_23 p hp hp5 (by omega) (by omega)
  by_cases h24 : p < 42500
  · exact gstripLoop_sound 2500 40000 cert_strip_ext_24 p hp hp5 (by omega) (by omega)
  by_cases h25 : p < 45000
  · exact gstripLoop_sound 2500 42500 cert_strip_ext_25 p hp hp5 (by omega) (by omega)
  by_cases h26 : p < 47500
  · exact gstripLoop_sound 2500 45000 cert_strip_ext_26 p hp hp5 (by omega) (by omega)
  by_cases h27 : p < 50000
  · exact gstripLoop_sound 2500 47500 cert_strip_ext_27 p hp hp5 (by omega) (by omega)
  by_cases h28 : p < 52500
  · exact gstripLoop_sound 2500 50000 cert_strip_ext_28 p hp hp5 (by omega) (by omega)
  by_cases h29 : p < 55000
  · exact gstripLoop_sound 2500 52500 cert_strip_ext_29 p hp hp5 (by omega) (by omega)
  by_cases h30 : p < 57500
  · exact gstripLoop_sound 2500 55000 cert_strip_ext_30 p hp hp5 (by omega) (by omega)
  by_cases h31 : p < 60000
  · exact gstripLoop_sound 2500 57500 cert_strip_ext_31 p hp hp5 (by omega) (by omega)
  by_cases h32 : p < 62500
  · exact gstripLoop_sound 2500 60000 cert_strip_ext_32 p hp hp5 (by omega) (by omega)
  by_cases h33 : p < 65000
  · exact gstripLoop_sound 2500 62500 cert_strip_ext_33 p hp hp5 (by omega) (by omega)
  by_cases h34 : p < 67500
  · exact gstripLoop_sound 2500 65000 cert_strip_ext_34 p hp hp5 (by omega) (by omega)
  by_cases h35 : p < 70000
  · exact gstripLoop_sound 2500 67500 cert_strip_ext_35 p hp hp5 (by omega) (by omega)
  by_cases h36 : p < 72500
  · exact gstripLoop_sound 2500 70000 cert_strip_ext_36 p hp hp5 (by omega) (by omega)
  by_cases h37 : p < 75000
  · exact gstripLoop_sound 2500 72500 cert_strip_ext_37 p hp hp5 (by omega) (by omega)
  by_cases h38 : p < 77500
  · exact gstripLoop_sound 2500 75000 cert_strip_ext_38 p hp hp5 (by omega) (by omega)
  by_cases h39 : p < 80000
  · exact gstripLoop_sound 2500 77500 cert_strip_ext_39 p hp hp5 (by omega) (by omega)
  by_cases h40 : p < 82500
  · exact gstripLoop_sound 2500 80000 cert_strip_ext_40 p hp hp5 (by omega) (by omega)
  by_cases h41 : p < 85000
  · exact gstripLoop_sound 2500 82500 cert_strip_ext_41 p hp hp5 (by omega) (by omega)
  by_cases h42 : p < 87500
  · exact gstripLoop_sound 2500 85000 cert_strip_ext_42 p hp hp5 (by omega) (by omega)
  by_cases h43 : p < 90000
  · exact gstripLoop_sound 2500 87500 cert_strip_ext_43 p hp hp5 (by omega) (by omega)
  by_cases h44 : p < 92500
  · exact gstripLoop_sound 2500 90000 cert_strip_ext_44 p hp hp5 (by omega) (by omega)
  by_cases h45 : p < 95000
  · exact gstripLoop_sound 2500 92500 cert_strip_ext_45 p hp hp5 (by omega) (by omega)
  by_cases h46 : p < 97500
  · exact gstripLoop_sound 2500 95000 cert_strip_ext_46 p hp hp5 (by omega) (by omega)
  exact gstripLoop_sound 2501 97500 cert_strip_ext_47 p hp hp5 (by omega) (by omega)

end P2qJumps.Cert

#print axioms P2qJumps.Cert.strip_10000_20000
#print axioms P2qJumps.Cert.strip_20000_100000
