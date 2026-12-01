import sympy as sp
from math import isqrt
x,t=sp.symbols('d t')
def Dl(m): return (3*x**2+2*x)**2-4*m*(x**3+x**2+12)
data=[]
def val(P,d):
    return P.subs(x,d)
for m in range(1,45):
    dmin=1
    while 3*dmin*dmin+2*dmin<=m*10**6: dmin+=1
    b=((36-36*m)-(6-2*m)**2)//18
    Q=9*x**2+(6-2*m)*x+b
    eq=sp.Poly(sp.expand(9*Dl(m)-Q**2),x)
    # eq is degree<=2 with leading coeff >=0 ; find sign pattern on [dmin,inf)
    lastneg=None
    if eq.eval(dmin)<0:
        lastneg=dmin
        hi=10**7
        assert eq.eval(hi)!=0
        if eq.eval(hi)<0: lastneg=None  # negative throughout (linear/neg) - check monotone below
        else:
            lo_,hi_=dmin,hi
            while hi_-lo_>1:
                mid=(lo_+hi_)//2
                if eq.eval(mid)<0: lo_=mid
                else: hi_=mid
            lastneg=lo_
            assert eq.eval(lastneg+1)>0
        segs=[(dmin,lastneg,-1),(lastneg+1,None,0)] if lastneg is not None else [(dmin,None,-1)]
        if lastneg is None:
            c=eq.all_coeffs()
            assert (len(c)<=2 or c[0]==0), (m,c)
    else:
        assert eq.eval(dmin)>0
        segs=[(dmin,None,0)]
    data.append((m,dmin,b,segs))
    print(m,dmin,b,segs)
L=[]
L.append('''/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Mathlib.Tactic
import P2qJumps.R3S

/-!
# The narrow Hensel strip for `N = r^3 V`: Runge squeeze

`narrow_hensel_strip_empty`: there are no integers `p, r` with `10^6 < r`, `p < r`,
`(r - p)^2 < 15 p` and `r^2 ∣ L(p) = p^3 - p^2 - 12` (no primality needed).

Proof (Runge's method). Put `d = r - p`. Since
`L(r - d) = r^3 - (3d+1) r^2 + (3d^2+2d) r - (d^3+d^2+12)`, `r^2 ∣ L(p)` gives an integer `m`
with `m r^2 = (3d^2+2d) r - (d^3+d^2+12)`. The strip hypothesis forces `1 ≤ m ≤ 44` and
`m * 10^6 < 3d^2+2d`. Then `y = 2mr - (3d^2+2d)` satisfies
`y^2 = Δ_m(d) = (3d^2+2d)^2 - 4m(d^3+d^2+12)`, and for each `m` the number `9 Δ_m(d)` lies
strictly between `a^2` and `(a+1)^2` for an explicit integer quadratic `a = a_m(d)`
(Ben's `Q_m = 9d^2 + (6-2m)d + b_m`, `b_m = ((36-36m)-(6-2m)^2)/18` rounded down, or `Q_m - 1`).
So `3|y|` would lie strictly between consecutive integers. No finite search is needed: the
range `d ≤ 4492` where Ben's squeeze could fail is excluded by `m * 10^6 < 3d^2+2d` for
`m ≤ 44`, and `m = 45` is excluded by the strip.

The hypothesis `(r - p)^2 < 15 p` is **assumed**, not proved; the wide part of the strip
(`(r-p)^2 ≥ 15 p`) is untouched by this file.
-/

namespace P2qJumps.HenselRunge

/-- No integer square strictly between consecutive squares. -/
theorem no_sq_between {a z : ℤ} (ha : 0 ≤ a) (h1 : a ^ 2 < z ^ 2) (h2 : z ^ 2 < (a + 1) ^ 2) :
    False := by
  have k1 : |a| < |z| := sq_lt_sq.mp h1
  have k2 : |z| < |a + 1| := sq_lt_sq.mp h2
  rw [abs_of_nonneg ha] at k1
  rw [abs_of_nonneg (show (0 : ℤ) ≤ a + 1 by linarith)] at k2
  linarith [Int.add_one_le_of_lt k1]
''')
for (m,dmin,b,segs) in data:
    body=[]
    def win(off,lo,hi,indent):
        c=b+off
        a=f"9 * d ^ 2 + ({6-2*m}) * d + ({c})"
        hints="mul_nonneg hl hl" + (", mul_nonneg hl hu, hu" if hi is not None else "")
        out=[]
        out.append(f"{indent}have hl : 0 ≤ d - {lo} := by linarith")
        if hi is not None: out.append(f"{indent}have hu : 0 ≤ {hi} - d := by linarith")
        out.append(f"{indent}refine no_sq_between (a := {a}) (z := 3 * y) ?_ ?_ ?_")
        out.append(f"{indent}· nlinarith [{hints}]")
        out.append(f"{indent}· rw [h9]; nlinarith [{hints}]")
        out.append(f"{indent}· rw [h9]; nlinarith [{hints}]")
        return out
    if len(segs)==1:
        body+=win(segs[0][2],segs[0][0],None,"  ")
    else:
        (l1,h1,o1),(l2,_,o2)=segs
        body.append(f"  rcases le_or_gt d {h1} with hs | hs")
        body.append("  · "+"\n    ".join(win(o1,l1,h1,"")))
        body.append("  · "+"\n    ".join(win(o2,l2,None,"")))
    L.append(f'''theorem tail_{m} (d y : ℤ) (hd0 : 0 < d) (hd : {m} * 10 ^ 6 < 3 * d ^ 2 + 2 * d)
    (hy : y ^ 2 = (3 * d ^ 2 + 2 * d) ^ 2 - 4 * {m} * (d ^ 3 + d ^ 2 + 12)) : False := by
  have hdm : ({dmin} : ℤ) ≤ d := by
    by_contra h
    push_neg at h
    nlinarith
  have h9 : (3 * y) ^ 2 = 9 * ((3 * d ^ 2 + 2 * d) ^ 2 - 4 * {m} * (d ^ 3 + d ^ 2 + 12)) := by
    rw [mul_pow, hy]; norm_num
'''+"\n".join(body)+"\n")
L.append('''/-- **Narrow Hensel strip, unconditional.** No integers `p, r` with `10^6 < r`, `p < r`,
`(r - p)^2 < 15 p` and `r^2 ∣ p^3 - p^2 - 12`. -/
theorem narrow_hensel_strip_empty (p r : ℤ) (hr : 10 ^ 6 < r) (hpr : p < r)
    (hstrip : (r - p) ^ 2 < 15 * p) (hdiv : r ^ 2 ∣ Lpoly p) : False := by
  obtain ⟨d, rfl⟩ : ∃ d, p = r - d := ⟨r - p, by ring⟩
  have hd0 : 0 < d := by linarith
  have hs : d ^ 2 < 15 * (r - d) := by simpa using hstrip
  have hr0 : 0 < r := by linarith
  have hL : Lpoly (r - d) = r ^ 2 * (r - 3 * d - 1) +
      ((3 * d ^ 2 + 2 * d) * r - (d ^ 3 + d ^ 2 + 12)) := by
    unfold Lpoly; ring
  obtain ⟨m, hm⟩ : r ^ 2 ∣ (3 * d ^ 2 + 2 * d) * r - (d ^ 3 + d ^ 2 + 12) := by
    have := dvd_sub hdiv (dvd_mul_right (r ^ 2) (r - 3 * d - 1))
    rw [hL] at this
    simpa using this
  have hC : 0 < d ^ 3 + d ^ 2 + 12 := by positivity
  -- `m ≤ 44`
  have hB : 3 * d ^ 2 + 2 * d < 45 * r := by nlinarith
  have hm44 : m ≤ 44 := by
    by_contra h
    push_neg at h
    have : 45 * r ^ 2 ≤ r ^ 2 * m := by nlinarith
    nlinarith
  -- `1 ≤ m`
  have hm1 : 1 ≤ m := by
    by_contra h
    push_neg at h
    have hle : (3 * d ^ 2 + 2 * d) * r ≤ d ^ 3 + d ^ 2 + 12 := by nlinarith
    rcases le_or_gt d 4 with h4 | h4
    · interval_cases d <;> nlinarith
    · have : d ^ 3 < 15 * d * r := by nlinarith
      nlinarith
  -- `m * 10^6 < 3d^2 + 2d`
  have hmr : m * r < 3 * d ^ 2 + 2 * d := by
    by_contra h
    push_neg at h
    nlinarith
  have hbig : m * 10 ^ 6 < 3 * d ^ 2 + 2 * d := by nlinarith
  have hy : (2 * m * r - (3 * d ^ 2 + 2 * d)) ^ 2 =
      (3 * d ^ 2 + 2 * d) ^ 2 - 4 * m * (d ^ 3 + d ^ 2 + 12) := by
    linear_combination (-4 * m) * hm
  interval_cases m''')
for (m,_,_,_) in data:
    L.append(f"  · exact tail_{m} d _ hd0 hbig hy")
L.append('''
/-- The narrow strip in the natural-number form used by `R3VHenselStrip`. -/
theorem narrow_hensel_strip_empty_nat {p r : ℕ} (hr : 10 ^ 6 < r) (hpr : p < r)
    (hstrip : (r - p) ^ 2 < 15 * p) : ¬ ((r : ℤ) ^ 2 ∣ Lpoly p) := by
  intro h
  refine narrow_hensel_strip_empty p r (by exact_mod_cast hr) (by exact_mod_cast hpr) ?_ h
  have : ((r - p : ℕ) : ℤ) = (r : ℤ) - p := by push_cast [hpr.le]; ring
  rw [← this]
  exact_mod_cast hstrip

end P2qJumps.HenselRunge
''')
open('P2qJumps/HenselStripRunge.lean','w').write("\n".join(L))
