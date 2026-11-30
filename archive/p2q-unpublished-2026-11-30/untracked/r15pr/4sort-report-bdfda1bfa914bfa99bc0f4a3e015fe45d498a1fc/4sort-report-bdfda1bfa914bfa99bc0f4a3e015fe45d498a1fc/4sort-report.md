# Final 4-sort check: HALT

- lean_status_source: `live Lean query on the built oleans`
- repo: `BenFrohman/p2q-jumps-lean`
- commit: `bdfda1bfa914bfa99bc0f4a3e015fe45d498a1fc`
- paper: `paper/p2q-jumps-v1.4.tex`
- paper_sha256: `ece393e8a7b7196c51bc9a3e69440992b13b4093ea91e1c324b9878455d4c71b`
- claim_map: `final-check/claim-map.json`
- claim_map_sha256: `297fe1670d884a7ae82b9e06d0464ec596e230fd424ad85e74f43487a9578eb0`
- lean_toolchain: `leanprover/lean4:v4.26.0`
- lake_manifest_sha256: `4d3ae22e8ed4d49aca48ed63bd17a6e491c1a7d22469f20494b7c147a85f0dcc`
- generated: `2026-11-24 06:46:36 UTC`

| class | count |
|---|---|
| OVERCLAIM | 0 |
| WRONGLY-RETRACTED | 0 |
| WORDING-DRIFT | 0 |
| UNMAPPED | 0 |
| UNJUDGED | 100 |
| MAP-ORPHAN | 0 |
| PROVED | 0 |
| EXTERNAL | 2 |
| NOT-CLAIMED | 23 |

Fix routes of the halt items: PAPER-FIX=0, HUMAN=0, RE-REVIEW=100

- **PAPER-FIX**: paper-fixable: Lean proves it exactly or more strongly; state the Lean theorem in the paper verbatim (keep every hypothesis, range and symbol), rebuild and commit the PDF, rerun the 4-sort
- **HUMAN**: needs the human: the paper says more than Lean proves, or matching Lean would weaken/cloak the claim; either formalize the missing part or the author decides the wording; never weaken silently
- **RE-REVIEW**: re-review: record (or re-record) the paper-vs-Lean alignment in the claim map with both pinned hashes; the item then routes as PAPER-FIX or HUMAN

## HALT items

Each item names the claim, where it is in the paper, the Lean declaration(s), the class and the exact mismatch. Nothing was changed; the fix is the author's decision (never weaken a statement to pass).

## UNJUDGED (100)

### `thm:L` (theorem) at paper/theorem-L.tex:3
- title: Theorem~L: Lean-certified statement, v1.4
- paper statement: [Theorem~L: Lean-certified statement, v1.4] Let \(p\) and \(q\) be distinct primes, \(n=p^2q\) and \(N=n+12\), and suppose \(\ph(N)=\ph(n)+12\) and \(\sig(N)=\sig(n)+12\). Then: \begin{enumerate} \item[\textup{(i)}] \(N\) is not prime, and \(N\) is not a product of two distinct primes; \item[\textup{(ii)}] \(N\) is not a product of three distinct primes; \item[\textup{(iii)}] \(N\) is not of the form \(r^2st\) with pairwise distinct primes \(r,s,t\ge 5\); \item[\textup{(iv)}] if \(N=r^3s\) with distinct primes \(r,s\ge 5\), then \(p<r\), \(r^2\) divides \(p^3-p^2-12\), and \(p>10^4\); \item[\textup{(v)}] \(n>10^4\). \end{enumerate}
- Lean `P2qJumps.Semantics.theorem_L`: `P2qJumps.Semantics.paper_claim` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.Semantics.theorem_L is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: theorem_L : paper_claim; paper_claim is the locked transcription of paper/theorem-L.tex (Truth Gate, verify-lock.sh)

### `thm:L2` (theorem) at paper/theorem-L2.tex:3
- title: Theorem~L2: strengthened Lean-certified statement, v1.4
- paper statement: [Theorem~L2: strengthened Lean-certified statement, v1.4] Let \(p\) and \(q\) be distinct primes, \(n=p^2q\) and \(N=n+12\), and suppose \(\ph(N)=\ph(n)+12\) and \(\sig(N)=\sig(n)+12\). Then: \begin{enumerate} \item[\textup{(i)}] \(N\) is not prime, and \(N\) is not a product of two distinct primes; \item[\textup{(ii)}] \(N\) is not a product of three distinct primes; \item[\textup{(iii)}] \(N\) is not of the form \(r^2st\) with pairwise distinct primes \(r,s,t\ge 5\); \item[\textup{(iv)}] \(N\) is not of the form \(r^3s\) with distinct primes \(r,s\); \item[\textup{(v)}] \(n>10^4\); \item[\textup{(vi)}] \(N\) is not of the form \(r^k\) with \(r\) prime and \(k\ge 1\), and \(N\) is not of th
- Lean `P2qJumps.Semantics2.theorem_L2`: `P2qJumps.Semantics2.paper_claim2` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.Semantics2.theorem_L2 is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: theorem_L2 : paper_claim2; locked transcription of paper/theorem-L2.tex

### `lem:A-values` (lemma) at paper/p2q-jumps-v1.4.tex:106
- title: Values of \(\ph\) and \(\sig\)
- paper statement: [Values of \(\ph\) and \(\sig\)] For distinct primes \(p,q\), pairwise distinct primes \(r,s,t\), and distinct primes \(r,s\) respectively, \begin{align*} \ph(p^2q)&=p(p-1)(q-1), & \sig(p^2q)&=(p^2+p+1)(q+1);\\ \ph(r^2st)&=r(r-1)(s-1)(t-1), & \sig(r^2st)&=(r^2+r+1)(s+1)(t+1);\\ \ph(r^3s)&=r^2(r-1)(s-1), & \sig(r^3s)&=(r^3+r^2+r+1)(s+1). \end{align*} In Lean these are three lemmas.
- Lean `P2qJumps.totient_sigma_p2q`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → ↑(p ^ 2 * q).totient = ↑p * (↑p - 1) * (↑q - 1) ∧ ↑((ArithmeticFunction.sigma 1) (p ^ 2 * q)) = (↑p ^ 2 + ↑p + 1) * (↑q + 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.totient_sigma_r2st`: `∀ {r s t : ℕ}, Nat.Prime r → Nat.Prime s → Nat.Prime t → r ≠ s → r ≠ t → s ≠ t → ↑(r ^ 2 * s * t).totient = ↑r * (↑r - 1) * (↑s - 1) * (↑t - 1) ∧ ↑((ArithmeticFunction.sigma 1) (r ^ 2 * s * t)) = (↑r ^ 2 + ↑r + 1) * (↑s + 1) * (↑t + 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.totient_sigma_r3s`: `∀ {r s : ℕ}, Nat.Prime r → Nat.Prime s → r ≠ s → ↑(r ^ 3 * s).totient = ↑r ^ 2 * (↑r - 1) * (↑s - 1) ∧ ↑((ArithmeticFunction.sigma 1) (r ^ 3 * s)) = (↑r ^ 3 + ↑r ^ 2 + ↑r + 1) * (↑s + 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of totient_sigma_p2q, totient_sigma_r2st, totient_sigma_r3s is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: three lemmas, same hypotheses (distinct primes), integer identities

### `lem:A-jumps` (lemma) at paper/p2q-jumps-v1.4.tex:121
- title: The jumps as integer identities
- paper statement: [The jumps as integer identities] Under~\eqref{eq:jumps}, \begin{equation} \ph(N)=p(p-1)(q-1)+12,\qquad \sig(N)=(p^2+p+1)(q+1)+12. \end{equation}
- Lean `P2qJumps.jumps_p2q_int`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ↑(p ^ 2 * q + 12).totient = ↑p * (↑p - 1) * (↑q - 1) + 12 ∧ ↑((ArithmeticFunction.sigma 1) (p ^ 2 * q + 12)) = (↑p ^ 2 + ↑p + 1) * (↑q + 1) + 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of jumps_p2q_int is not pinned in the claim map (the report shows it; pin it after comparing)

### `lem:A-p5` (lemma) at paper/p2q-jumps-v1.4.tex:134
- title: \(p\ge 5\) and \(p\nmid N\)
- paper statement: [\(p\ge 5\) and \(p\nmid N\)] If \(N=p^2q+12\) is divisible neither by \(2\) nor by \(3\), then \(p\ge 5\) and \(p\nmid N\).
- Lean `P2qJumps.p_ge_five_of_dvd`: `∀ {p q N : ℕ}, Nat.Prime p → p ^ 2 * q + 12 = N → ¬2 ∣ N → ¬3 ∣ N → 5 ≤ p ∧ ¬p ∣ N` axioms ['propext', 'Classical.choice', 'Quot.sound']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of p_ge_five_of_dvd is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: p prime from the Part A setting

### `lem:A-coprime6` (lemma) at paper/p2q-jumps-v1.4.tex:143
- paper statement: A prime \(r\ge 5\) is divisible by neither \(2\) nor \(3\). Consequently, if \(N=r^2st\) or \(N=r^3s\) with all displayed primes \(\ge 5\), then \(2\nmid N\) and \(3\nmid N\) (a prime dividing a product divides one factor), and Lemma~\ref{lem:A-p5} gives \(p\ge 5\) and \(p\nmid N\).
- Lean `P2qJumps.prime_ge_five_not_dvd`: `∀ {r : ℕ}, Nat.Prime r → 5 ≤ r → ∀ (d : ℕ), d = 2 ∨ d = 3 → ¬d ∣ r` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.coprime6_r2st`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime r → Nat.Prime s → Nat.Prime t → 5 ≤ r → 5 ≤ s → 5 ≤ t → p ^ 2 * q + 12 = r ^ 2 * s * t → ¬2 ∣ p ^ 2 * q + 12 ∧ ¬3 ∣ p ^ 2 * q + 12 ∧ 5 ≤ p ∧ ¬p ∣ p ^ 2 * q + 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.coprime6_r3s`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime r → Nat.Prime s → 5 ≤ r → 5 ≤ s → p ^ 2 * q + 12 = r ^ 3 * s → ¬2 ∣ p ^ 2 * q + 12 ∧ ¬3 ∣ p ^ 2 * q + 12 ∧ 5 ≤ p ∧ ¬p ∣ p ^ 2 * q + 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of prime_ge_five_not_dvd, P2qJumps.coprime6_r2st, P2qJumps.coprime6_r3s is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: the 'Consequently' sentence is coprime6_r2st / coprime6_r3s

### `lem:A-totdiv` (lemma) at paper/p2q-jumps-v1.4.tex:153
- paper statement: If a prime \(r\) divides \(m\), then \(\ph(m)+m/r\le m\).
- Lean `P2qJumps.totient_add_div_le`: `∀ {m r : ℕ}, Nat.Prime r → r ∣ m → m.totient + m / r ≤ m` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.totient_add_div_le is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: m/r is natural division in both

### `lem:A-compA` (lemma) at paper/p2q-jumps-v1.4.tex:162
- paper statement: Let \(m>1\) be composite with \(m\le\ph(m)+d\), and let \(r\) be the least prime factor of \(m\). Then \(r^2\le m\) and \(m<r(d+1)\).
- Lean `P2qJumps.composite_small_A`: `∀ {m d : ℕ}, 1 < m → ¬Nat.Prime m → m ≤ m.totient + d → m.minFac * m.minFac ≤ m ∧ m < m.minFac * (d + 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.composite_small_A is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: least prime factor = Nat.minFac

### `prop:A-preamble` (proposition) at paper/p2q-jumps-v1.4.tex:171
- paper statement: If~\eqref{eq:jumps} holds, then \(p\ge 5\), \(q\ge 5\), \(N\) is odd, \(N\) is not a square, and \(\gcd(N,6pq)=1\).
- Lean `P2qJumps.preamble`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → 5 ≤ p ∧ 5 ≤ q ∧ Odd (p ^ 2 * q + 12) ∧ ¬IsSquare (p ^ 2 * q + 12) ∧ (p ^ 2 * q + 12).Coprime (6 * p * q)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.preamble is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:A-notprime` (proposition) at paper/p2q-jumps-v1.4.tex:197
- title: \(N\) is not prime
- paper statement: [\(N\) is not prime] \(N\) is not prime.
- Lean `P2qJumps.N_not_prime`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ¬Nat.Prime (p ^ 2 * q + 12)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.N_not_prime is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:A-rs` (proposition) at paper/p2q-jumps-v1.4.tex:210
- title: \(N\) is not a product of two distinct primes
- paper statement: [\(N\) is not a product of two distinct primes] \(N\ne rs\) for distinct primes \(r,s\).
- Lean `P2qJumps.N_ne_rs`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r * s` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.N_ne_rs is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:A-rst` (proposition) at paper/p2q-jumps-v1.4.tex:230
- title: Theorem~28
- paper statement: [Theorem~28] \(N\ne rst\) for pairwise distinct primes \(r,s,t\) (no lower bound on \(r,s,t\) is assumed).
- Lean `P2qJumps.theorem28_discriminant`: `∀ (p q r s t : ℕ), Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r * s * t` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theorem28_holds`: `P2qJumps.Theorem28` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of theorem28_discriminant, theorem28_holds is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: theorem28_discriminant states N != rst with no lower bound on r,s,t

### `prop:A-r2st-red` (proposition) at paper/p2q-jumps-v1.4.tex:283
- paper statement: Under the above hypotheses, \(r=p+4\) and \[ (p+4)^2(p+12)^2(s-t)^2=2F(p), \] where \[ F(p)=p^8+20p^7+158p^6+685p^5+2064p^4+4836p^3+7976p^2+5760p-2808 . \]
- Lean `P2qJumps.r2st_reduction`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → 5 ≤ r → 5 ≤ s → 5 ≤ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 2 * s * t → r = p + 4 ∧ (↑p + 4) ^ 2 * (↑p + 12) ^ 2 * (↑s - ↑t) ^ 2 = 2 * P2qJumps.F8 ↑p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of r2st_reduction is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: F(p) displayed = def F8 (R2ST.lean:48) term by term; F8 itself is a definition and is not listed as a proof

### `prop:A-r2st-bound` (proposition) at paper/p2q-jumps-v1.4.tex:359
- paper statement: Under the above hypotheses, \(r=p+4\) and \(p>10^4\).
- Lean `P2qJumps.r2st_bound`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → 5 ≤ r → 5 ≤ s → 5 ≤ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 2 * s * t → r = p + 4 ∧ 10000 < p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.r2st_bound is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:A-r2st-empty` (theorem) at paper/p2q-jumps-v1.4.tex:371
- title: \(r^2st\) is impossible
- paper statement: [\(r^2st\) is impossible] \(N\ne r^2st\) for pairwise distinct primes \(r,s,t\ge 5\).
- Lean `P2qJumps.r2st_empty`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → 5 ≤ r → 5 ≤ s → 5 ≤ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r ^ 2 * s * t` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.r2st_empty is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:A-r3s-red` (proposition) at paper/p2q-jumps-v1.4.tex:403
- title: Reduction
- paper statement: [Reduction] If \(N=r^3s\) with distinct primes \(r,s\ge 5\), then \(p<r\) and \(r^2\mid L(p)\).
- Lean `P2qJumps.r3s_reduction`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → 5 ≤ r → 5 ≤ s → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 3 * s → p < r ∧ ↑r ^ 2 ∣ P2qJumps.Lpoly ↑p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of r3s_reduction is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: L(p) = Lpoly p = p^3-p^2-12

### `prop:A-r3s-bound` (proposition) at paper/p2q-jumps-v1.4.tex:443
- title: The bound \(p>10^4\)
- paper statement: [The bound \(p>10^4\)] If \(N=r^3s\) with distinct primes \(r,s\ge 5\), then \(p<r\), \(r^2\mid L(p)\) and \(p>10^4\).
- Lean `P2qJumps.r3s_bound`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → 5 ≤ r → 5 ≤ s → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 3 * s → p < r ∧ ↑r ^ 2 ∣ P2qJumps.Lpoly ↑p ∧ 10000 < p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.r3s_bound is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:A-pairs` (proposition) at paper/p2q-jumps-v1.4.tex:455
- paper statement: If \(p\ne q\) are primes with \(p^2q\le 10^4\), then~\eqref{eq:jumps} fails at \(n=p^2q\).
- Lean `P2qJumps.Cert.no_jumps_p2q_le_10000`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → p ^ 2 * q ≤ 10000 → ¬P2qJumps.Jumps (p ^ 2 * q)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of no_jumps_p2q_le_10000 is not pinned in the claim map (the report shows it; pin it after comparing)

### `lem:A-2M` (lemma) at paper/p2q-jumps-v1.4.tex:476
- paper statement: For every \(M\ge 1\), \(2M\le\sig(M)+\ph(M)\).
- Lean `P2qJumps.two_mul_le_sigma_add_totient`: `∀ {M : ℕ}, M ≠ 0 → 2 * M ≤ (ArithmeticFunction.sigma 1) M + M.totient` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.two_mul_le_sigma_add_totient is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: M>=1 vs M != 0 over N

### `lem:A-pair` (lemma) at paper/p2q-jumps-v1.4.tex:485
- title: Pair inequality
- paper statement: [Pair inequality] If \(a\ne b\) are primes dividing \(N\ge 1\), then \(2N\le\delta(N)\,ab\).
- Lean `P2qJumps.delta_pair`: `∀ {N a b : ℕ}, N ≠ 0 → Nat.Prime a → Nat.Prime b → a ≠ b → a ∣ N → b ∣ N → 2 * ↑N ≤ (↑((ArithmeticFunction.sigma 1) N) + ↑N.totient - 2 * ↑N) * (↑a * ↑b)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.delta_pair is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: delta(N) = sigma(N)+phi(N)-2N (paper line 474)

### `lem:A-four` (lemma) at paper/p2q-jumps-v1.4.tex:498
- paper statement: If \(N\ge 1\) has four pairwise distinct prime factors \(a,b,c,d\), then \(\delta(N)^2\ge 4N\).
- Lean `P2qJumps.four_primes_delta_sq`: `∀ {N a b c d : ℕ}, N ≠ 0 → Nat.Prime a → Nat.Prime b → Nat.Prime c → Nat.Prime d → a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → a ∣ N → b ∣ N → c ∣ N → d ∣ N → 4 * ↑N ≤ (↑((ArithmeticFunction.sigma 1) N) + ↑N.totient - 2 * ↑N) ^ 2` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.four_primes_delta_sq is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:A-omega4` (theorem) at paper/p2q-jumps-v1.4.tex:507
- title: \(\omega(N)\ge 4\) constraints
- paper statement: [\(\omega(N)\ge 4\) constraints] Assume~\eqref{eq:jumps}. If \(N\) has at least four distinct prime factors, then \(q\ge 3p^2\) and every prime factor \(r\) of \(N\) satisfies \(r>p\). In particular \(N>p^4\).
- Lean `P2qJumps.omega4_constraints`: `∀ {p q a b c d : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime a → Nat.Prime b → Nat.Prime c → Nat.Prime d → a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → a ∣ p ^ 2 * q + 12 → b ∣ p ^ 2 * q + 12 → c ∣ p ^ 2 * q + 12 → d ∣ p ^ 2 * q + 12 → 3 * p ^ 2 ≤ q ∧ ∀ (r : ℕ), Nat.Prime r → r ∣ p ^ 2 * q + 12 → p < r` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.omega4_N_gt_p4`: `∀ {p q a b c d : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime a → Nat.Prime b → Nat.Prime c → Nat.Prime d → a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → a ∣ p ^ 2 * q + 12 → b ∣ p ^ 2 * q + 12 → c ∣ p ^ 2 * q + 12 → d ∣ p ^ 2 * q + 12 → p ^ 4 < p ^ 2 * q + 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.omega4_constraints, P2qJumps.omega4_N_gt_p4 is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: 'In particular N > p^4' is omega4_N_gt_p4

### `thm:A-r3s-empty` (theorem) at paper/p2q-jumps-v1.4.tex:531
- paper statement: Assume~\eqref{eq:jumps}. Then \(N\) is not of the form \(r^3s\) with distinct primes \(r,s\).
- Lean `P2qJumps.r3s_empty`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r ^ 3 * s` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.r3s_empty is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:A-primepower` (proposition) at paper/p2q-jumps-v1.4.tex:566
- paper statement: Assume~\eqref{eq:jumps}. Then \(N\ne r^k\) for every prime \(r\) and \(k\ge 1\).
- Lean `P2qJumps.N_ne_prime_pow`: `∀ {p q r k : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → p ≠ q → 1 ≤ k → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r ^ k` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.N_ne_prime_pow is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:A-ras` (theorem) at paper/p2q-jumps-v1.4.tex:575
- title: Theorem~A
- paper statement: [Theorem~A] Assume~\eqref{eq:jumps}. Then \(N\ne r^as\) for all distinct primes \(r,s\) and all \(a\ge 2\). (Since \(r^as=s\,r^a\), this also excludes \(rs^a\).)
- Lean `P2qJumps.N_ne_ras`: `∀ {p q r s a : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → 2 ≤ a → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r ^ a * s` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.N_ne_ras is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:A-r3st-empty` (theorem) at paper/p2q-jumps-v1.4.tex:608
- paper statement: Assume~\eqref{eq:jumps}. Then \(N\) is not of the form \(r^3st\) with pairwise distinct primes \(r,s,t\). There is no bound on \(p\).
- Lean `P2qJumps.r3st_empty`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r ^ 3 * s * t` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.r3st_empty is not pinned in the claim map (the report shows it; pin it after comparing)

### `lem:A-omega2` (lemma) at paper/p2q-jumps-v1.4.tex:693
- title: \(\omega(N)\ge 2\)
- paper statement: [\(\omega(N)\ge 2\)] Assume~\eqref{eq:jumps}. Then \(N\) has at least two distinct prime factors.
- Lean `P2qJumps.two_le_omega`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → 2 ≤ (p ^ 2 * q + 12).primeFactors.card` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.two_le_omega is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: omega(N) = card of primeFactors

### `lem:A-L1Q` (lemma) at paper/p2q-jumps-v1.4.tex:701
- title: L1, Lemma Q and \(\delta(N)\)
- paper statement: [L1, Lemma Q and \(\delta(N)\)] \textup{(a)} For every \(x\ge 1\), \(\delta(x)=\sum(1+\mu(a))\,b\), the sum over pairs \(ab=x\) with \(a\ne 1\); every term is \(\ge 0\). \textup{(b)} \(\delta(p^2q)=q+2p+1\) and \(Q(p^2q)=p^4+pq^2-p\), where \(Q(x)=x^2-\sig(x)\ph(x)\). \textup{(c)} Under~\eqref{eq:jumps}, \(\delta(N)=\delta(n)=q+2p+1\) and \(Q(N)=Q(n)-12\delta(n)=p^4+pq^2-p-12(2p+q+1)>0\). \textup{(d)} If \(r\) is prime and \(r^2\mid N\), then \(N\le r^2(q+2p+1)\).
- Lean `P2qExtensions.lemmaL1`: `∀ (N : ℕ), 0 < N → P2qExtensions.delta N = ∑ x ∈ N.divisorsAntidiagonal.erase (1, N), (1 + ArithmeticFunction.moebius x.1) * ↑x.2` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qExtensions.delta_Q_p2q`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qExtensions.delta (p ^ 2 * q) = ↑q + 2 * ↑p + 1 ∧ P2qExtensions.Qinv (p ^ 2 * q) = ↑p ^ 4 + ↑p * ↑q ^ 2 - ↑p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qExtensions.lemmaQ`: `∀ {p q : ℕ}, P2qStructural.Jump p q → P2qExtensions.Qinv (p ^ 2 * q + 12) = P2qExtensions.Qinv (p ^ 2 * q) - 12 * P2qExtensions.delta (p ^ 2 * q) ∧ P2qExtensions.delta (p ^ 2 * q + 12) = P2qExtensions.delta (p ^ 2 * q)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.lemmaQ_formula`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → P2qExtensions.Qinv (p ^ 2 * q + 12) = ↑p ^ 4 + ↑p * ↑q ^ 2 - ↑p - 12 * (2 * ↑p + ↑q + 1) ∧ 0 < P2qExtensions.Qinv (p ^ 2 * q + 12)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qExtensions.repeated_prime_bound`: `∀ {p q r : ℕ}, P2qStructural.Jump p q → Nat.Prime r → r ^ 2 ∣ p ^ 2 * q + 12 → ↑(p ^ 2 * q + 12) ≤ ↑r ^ 2 * (↑q + 2 * ↑p + 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.lemmaL1_terms_nonneg`: `∀ (x : ℕ), ∀ e ∈ x.divisorsAntidiagonal.erase (1, x), 0 ≤ (1 + ArithmeticFunction.moebius e.1) * ↑e.2` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qExtensions.lemmaL1, P2qExtensions.delta_Q_p2q, P2qExtensions.lemmaQ, P2qJumps.lemmaQ_formula, P2qExtensions.repeated_prime_bound, P2qJumps.lemmaL1_terms_nonneg is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: (a) every term >= 0 for every x is lemmaL1_terms_nonneg

### `lem:A-K` (lemma) at paper/p2q-jumps-v1.4.tex:715
- title: Lemma K
- paper statement: [Lemma K] Assume~\eqref{eq:jumps}. There is an integer \(m\ge 1\) with \(U-P=pm\), \(Km=p+q-1\) and \(K(p^2m-U)=L(p)\). In particular \(K\mid L(p)\). If \(r\) is prime and \(r^{e+1}\mid N\), then \(r^e\mid K\).
- Lean `P2qJumps.lemmaK_param`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ∃ m, 1 ≤ m ∧ ↑(P2qStructural.rad (p ^ 2 * q + 12)) - ↑(P2qExclusions.Pm1 (p ^ 2 * q + 12)) = ↑p * m ∧ ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) * m = ↑p + ↑q - 1 ∧ ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) * (↑p ^ 2 * m - ↑(P2qStructural.rad (p ^ 2 * q + 12))) = P2qStructural.L ↑p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.lemmaK`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) ∣ ↑p ^ 3 - ↑p ^ 2 - 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.pow_dvd_K`: `∀ {N r e : ℕ}, N ≠ 0 → Nat.Prime r → r ^ (e + 1) ∣ N → r ^ e ∣ N / P2qStructural.rad N` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.lemmaK_param, P2qJumps.lemmaK, P2qJumps.pow_dvd_K is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: lemmaK_param states it under the jumps alone (5 <= p from preamble)

### `thm:A-B` (theorem) at paper/p2q-jumps-v1.4.tex:729
- title: Theorem~B
- paper statement: [Theorem~B] Assume~\eqref{eq:jumps}. Then \(N\) is not powerful with \(\omega(N)\ge 2\). Together with Lemma~\ref{lem:A-omega2}: \(N\) is not powerful.
- Lean `P2qJumps.theoremB`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → (∀ ℓ ∈ (p ^ 2 * q + 12).primeFactors, ℓ ^ 2 ∣ p ^ 2 * q + 12) → 2 ≤ (p ^ 2 * q + 12).primeFactors.card → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.N_not_powerful`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ¬∀ ℓ ∈ (p ^ 2 * q + 12).primeFactors, ℓ ^ 2 ∣ p ^ 2 * q + 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.theoremB, P2qJumps.N_not_powerful is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: powerful = every prime factor squared divides N

### `thm:A-E` (theorem) at paper/p2q-jumps-v1.4.tex:745
- title: Theorem~E
- paper statement: [Theorem~E] Assume~\eqref{eq:jumps} and write \(\delta=q+2p+1\). Let \(r,r_1,r_2,t\) and \(a,b,c\) denote primes. \begin{enumerate} \item[\textup{(i)}] \(r^4\nmid N\). \item[\textup{(ii)}] If \(r_1\ne r_2\), \(r_1^2,r_2^2\mid N\), and \(t\mid N\) with \(t\ne r_1,r_2\), then \(q>5p^2-4p-3\). \item[\textup{(iii)}] There are no pairwise distinct \(a,b,c\) with \(a^2,b^2,c^2\mid N\). \item[\textup{(iv)}] Under the hypotheses of \textup{(ii)}: \(r_1^3\nmid N\) (and likewise \(r_2^3\nmid N\)); \(r_1r_2\mid L(p)\); \(N\le r_i^2\delta\); and \(N/\delta>\sqrt{L(p)}\). \item[\textup{(v)}] If \(r^3\mid N\), then \(r^2\mid L(p)\). \end{enumerate}
- Lean `P2qJumps.theoremE_i`: `∀ {p q r : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r → ¬r ^ 4 ∣ p ^ 2 * q + 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_ii`: `∀ {p q r₁ r₂ t : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r₁ → Nat.Prime r₂ → Nat.Prime t → r₁ ≠ r₂ → t ≠ r₁ → t ≠ r₂ → r₁ ^ 2 ∣ p ^ 2 * q + 12 → r₂ ^ 2 ∣ p ^ 2 * q + 12 → t ∣ p ^ 2 * q + 12 → 5 * ↑p ^ 2 - 4 * ↑p - 3 < ↑q` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_iii`: `∀ {p q a b c : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime a → Nat.Prime b → Nat.Prime c → a ≠ b → a ≠ c → b ≠ c → a ^ 2 ∣ p ^ 2 * q + 12 → b ^ 2 ∣ p ^ 2 * q + 12 → c ^ 2 ∣ p ^ 2 * q + 12 → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_iv`: `∀ {p q r₁ r₂ t : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r₁ → Nat.Prime r₂ → Nat.Prime t → r₁ ≠ r₂ → t ≠ r₁ → t ≠ r₂ → r₁ ^ 3 ∣ p ^ 2 * q + 12 → r₂ ^ 2 ∣ p ^ 2 * q + 12 → t ∣ p ^ 2 * q + 12 → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_iv_dvd`: `∀ {p q r₁ r₂ : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r₁ → Nat.Prime r₂ → r₁ ≠ r₂ → r₁ ^ 2 ∣ p ^ 2 * q + 12 → r₂ ^ 2 ∣ p ^ 2 * q + 12 → ↑(r₁ * r₂) ∣ ↑p ^ 3 - ↑p ^ 2 - 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_iv_size`: `∀ {p q r : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r → r ^ 2 ∣ p ^ 2 * q + 12 → ↑(p ^ 2 * q + 12) ≤ ↑r ^ 2 * (↑q + 2 * ↑p + 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_iv_sqrt`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → 5 * ↑p ^ 2 - 4 * ↑p - 3 < ↑q → √(↑p ^ 3 - ↑p ^ 2 - 12) < ↑(p ^ 2 * q + 12) / (↑q + 2 * ↑p + 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_v`: `∀ {p q r : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r → r ^ 3 ∣ p ^ 2 * q + 12 → ↑r ^ 2 ∣ ↑p ^ 3 - ↑p ^ 2 - 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.theoremE_i, P2qJumps.theoremE_ii, P2qJumps.theoremE_iii, P2qJumps.theoremE_iv, P2qJumps.theoremE_iv_dvd, P2qJumps.theoremE_iv_size, P2qJumps.theoremE_iv_sqrt, P2qJumps.theoremE_v is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: (i)-(v) clause by clause; the N/delta > sqrt(L(p)) clause of (iv) is theoremE_iv_sqrt under q > 5p^2-4p-3, which (ii) supplies under the hypotheses of (ii)

### `thm:A-D` (theorem) at paper/p2q-jumps-v1.4.tex:780
- title: Theorem~D
- paper statement: [Theorem~D] Assume~\eqref{eq:jumps}, \(N\) squarefree and \(k=\omega(N)\ge 4\). Then \(q\ge p^2(k^2-k-1)^2\ge 121p^2\) and \(k\ge p\). In particular \(k=4\) is impossible.
- Lean `P2qJumps.theoremD`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Squarefree (p ^ 2 * q + 12) → 4 ≤ (p ^ 2 * q + 12).primeFactors.card → p ^ 2 * ((p ^ 2 * q + 12).primeFactors.card ^ 2 - (p ^ 2 * q + 12).primeFactors.card - 1) ^ 2 ≤ q ∧ 121 * p ^ 2 ≤ p ^ 2 * ((p ^ 2 * q + 12).primeFactors.card ^ 2 - (p ^ 2 * q + 12).primeFactors.card - 1) ^ 2 ∧ p ≤ (p ^ 2 * q + 12).primeFactors.card` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremD_four`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Squarefree (p ^ 2 * q + 12) → (p ^ 2 * q + 12).primeFactors.card = 4 → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.theoremD, P2qJumps.theoremD_four is not pinned in the claim map (the report shows it; pin it after comparing)

### `cor:A-F1` (corollary) at paper/p2q-jumps-v1.4.tex:792
- title: Corollary~F1
- paper statement: [Corollary~F1] Assume~\eqref{eq:jumps}, \(N\) squarefree and \(\omega(N)\ge 4\). Then \(p=7\) and \(7\le\omega(N)\le 9\).
- Lean `P2qJumps.corollaryF1`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Squarefree (p ^ 2 * q + 12) → 4 ≤ (p ^ 2 * q + 12).primeFactors.card → p = 7 ∧ 7 ≤ (p ^ 2 * q + 12).primeFactors.card ∧ (p ^ 2 * q + 12).primeFactors.card ≤ 9` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.corollaryF1 is not pinned in the claim map (the report shows it; pin it after comparing)

### `cor:A-omega4-five` (corollary) at paper/p2q-jumps-v1.4.tex:802
- paper statement: Assume~\eqref{eq:jumps} and \(\omega(N)\ge 4\). Then \(5\nmid N\).
- Lean `P2qJumps.omega4_five_not_dvd`: `∀ {p q a b c d : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime a → Nat.Prime b → Nat.Prime c → Nat.Prime d → a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → a ∣ p ^ 2 * q + 12 → b ∣ p ^ 2 * q + 12 → c ∣ p ^ 2 * q + 12 → d ∣ p ^ 2 * q + 12 → ¬5 ∣ p ^ 2 * q + 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.omega4_five_not_dvd is not pinned in the claim map (the report shows it; pin it after comparing)

### `lem:A-equiv` (lemma) at paper/p2q-jumps-v1.4.tex:815
- title: Lemma~\ref{lem:equiv}
- paper statement: [Lemma~\ref{lem:equiv}] For every \(n\), \(\ph(n+12)=\ph(n)+12\) and \(\sig(n+12)=\sig(n)+12\) hold if and only if \(A(n+12)=A(n)\) and \(B(n+12)=B(n)\); they imply \(\delta(n+12)=\delta(n)\).
- Lean `P2qJumps.jumps_iff_AB`: `∀ (n : ℕ), P2qJumps.Jumps n ↔ ↑(n + 12) - ↑(n + 12).totient = ↑n - ↑n.totient ∧ ↑((ArithmeticFunction.sigma 1) (n + 12)) - ↑(n + 12) = ↑((ArithmeticFunction.sigma 1) n) - ↑n` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.jumps_delta`: `∀ (n : ℕ), P2qJumps.Jumps n → ↑((ArithmeticFunction.sigma 1) (n + 12)) + ↑(n + 12).totient - 2 * ↑(n + 12) = ↑((ArithmeticFunction.sigma 1) n) + ↑n.totient - 2 * ↑n` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.jumps_iff_AB, P2qJumps.jumps_delta is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: A(m)=m-phi(m), B(m)=sigma(m)-m

### `lem:A-AB` (lemma) at paper/p2q-jumps-v1.4.tex:825
- title: Lemma~\ref{lem:AB}
- paper statement: [Lemma~\ref{lem:AB}] If \(p\ne q\) are primes, then \(A(p^2q)=p(p+q-1)\), \(B(p^2q)=(1+p)(1+q)+p^2\) and \(\delta(p^2q)=2p+q+1\).
- Lean `P2qJumps.AB_p2q`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → ↑(p ^ 2 * q) - ↑(p ^ 2 * q).totient = ↑p * (↑p + ↑q - 1) ∧ ↑((ArithmeticFunction.sigma 1) (p ^ 2 * q)) - ↑(p ^ 2 * q) = (1 + ↑p) * (1 + ↑q) + ↑p ^ 2 ∧ ↑((ArithmeticFunction.sigma 1) (p ^ 2 * q)) + ↑(p ^ 2 * q).totient - 2 * ↑(p ^ 2 * q) = 2 * ↑p + ↑q + 1` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.AB_p2q is not pinned in the claim map (the report shows it; pin it after comparing)

### `lem:A-cot` (lemma) at paper/p2q-jumps-v1.4.tex:833
- title: Lemmas~\ref{lem:Ark} and~\ref{lem:cot}
- paper statement: [Lemmas~\ref{lem:Ark} and~\ref{lem:cot}] \textup{(a)} For a prime \(r\) and \(k\ge 1\), \(A(r^k)=r^{k-1}\). \textup{(b)} For \(m>1\) with least prime factor \(r\), \(m/r\le A(m)\) (natural division). \textup{(c)} Equality \(A(m)=m/r\) holds if and only if \(m\) is a power of \(r\).
- Lean `P2qJumps.A_prime_pow`: `∀ {r k : ℕ}, Nat.Prime r → 1 ≤ k → ↑(r ^ k) - ↑(r ^ k).totient = ↑r ^ (k - 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.cot_le`: `∀ {m : ℕ}, 1 < m → m / m.minFac ≤ m - m.totient` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.cot_eq_iff`: `∀ {m : ℕ}, 1 < m → (m - m.totient = m / m.minFac ↔ ∃ k, m = m.minFac ^ k)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.A_prime_pow, P2qJumps.cot_le, P2qJumps.cot_eq_iff is not pinned in the claim map (the report shows it; pin it after comparing)

### `lem:A-radscale` (lemma) at paper/p2q-jumps-v1.4.tex:845
- title: Lemma~\ref{lem:L2}, radical scaling
- paper statement: [Lemma~\ref{lem:L2}, radical scaling] For every \(N\), with \(U=\mathrm{rad}(N)\) and \(K=N/U\): \(\ph(N)=K\ph(U)\) and \(A(N)=K\,A(U)\).
- Lean `P2qJumps.radical_scaling`: `∀ (N : ℕ), N.totient = N / P2qStructural.rad N * (P2qStructural.rad N).totient ∧ N - N.totient = N / P2qStructural.rad N * (P2qStructural.rad N - (P2qStructural.rad N).totient)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.radical_scaling is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: A(N)=N-phi(N); K=N/rad N

### `lem:A-G` (lemma) at paper/p2q-jumps-v1.4.tex:853
- title: Lemma~\ref{lem:G}, remaining clauses
- paper statement: [Lemma~\ref{lem:G}, remaining clauses] Under~\eqref{eq:jumps}, \(\gcd(\ph(N),\sig(N))\mid 2T(p)\); and \(T(p)>0\) for every integer \(p\ge 5\).
- Lean `P2qJumps.lemmaG_gcd`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ↑((p ^ 2 * q + 12).totient.gcd ((ArithmeticFunction.sigma 1) (p ^ 2 * q + 12))) ∣ 2 * (↑p ^ 4 - 13 * ↑p - 6)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.T_pos`: `∀ {p : ℤ}, 5 ≤ p → 0 < p ^ 4 - 13 * p - 6` axioms ['propext', 'Classical.choice', 'Quot.sound']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.lemmaG_gcd, P2qJumps.T_pos is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: T(p)=p^4-13p-6

### `lem:A-twist` (lemma) at paper/p2q-jumps-v1.4.tex:861
- title: Link with the shape \(r^3s\), Section~\ref{sec:v14-curve}
- paper statement: [Link with the shape \(r^3s\), Section~\ref{sec:v14-curve}] Let \(p,r,s,k\) be integers. \textup{(a)} If \(L(p)=kr^2\), then \((X,Y)=(kp,k^2r)\) satisfies \(Y^2=X^3-kX^2-12k^3\). \textup{(b)} If \(p\ge 5\) and \(r^2\mid L(p)\), then \(r^2<p^3\). \textup{(c)} If \(p\) is prime, \(p\nmid r\), \(p\mid r^2(r+s-1)\) and \(p\mid r^3s-12\), then \(p\mid r+s-1\) and \(p\mid r^4-r^3+12\).
- Lean `P2qJumps.twist_point`: `∀ {p k r : ℤ}, p ^ 3 - p ^ 2 - 12 = k * r ^ 2 → (k ^ 2 * r) ^ 2 = (k * p) ^ 3 - k * (k * p) ^ 2 - 12 * k ^ 3` axioms ['propext', 'Quot.sound']
- Lean `P2qJumps.twist_r_bound`: `∀ {p r : ℤ}, 5 ≤ p → r ^ 2 ∣ p ^ 3 - p ^ 2 - 12 → r ^ 2 < p ^ 3` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `P2qJumps.twist_link_congr`: `∀ {p r s : ℤ}, Prime p → ¬p ∣ r → p ∣ r ^ 2 * (r + s - 1) → p ∣ r ^ 3 * s - 12 → p ∣ r + s - 1 ∧ p ∣ r ^ 4 - r ^ 3 + 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.twist_point, P2qJumps.twist_r_bound, P2qJumps.twist_link_congr is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:A-rad` (proposition) at paper/p2q-jumps-v1.4.tex:869
- title: Soundness note on \(\mathrm{rad}\)
- paper statement: [Soundness note on \(\mathrm{rad}\)] \textup{(a)} For \(N\ne 0\), \(N/\gcd(N,\ph(N))\) divides \(\mathrm{rad}(N)\). \textup{(b)} The identity \(\mathrm{rad}(N)=N/\gcd(N,\ph(N))\) is false: \(\mathrm{rad}(12)=6\) and \(12/\gcd(12,\ph(12))=3\).
- Lean `P2qJumps.div_gcd_totient_dvd_rad`: `∀ {N : ℕ}, N ≠ 0 → N / N.gcd N.totient ∣ P2qStructural.rad N` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rad_ne_div_gcd_totient`: `P2qStructural.rad 12 = 6 ∧ 12 / Nat.gcd 12 (Nat.totient 12) = 3` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.div_gcd_totient_dvd_rad, P2qJumps.rad_ne_div_gcd_totient is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:A-pure` (proposition) at paper/p2q-jumps-v1.4.tex:882
- title: Pure statements
- paper statement: [Pure statements] \textup{(a)} If \(p,p+2,p+6,p+8\) are prime, then \(n=p(p+8)\) satisfies~\eqref{eq:jumps}. \textup{(b)} \(D(p,\rho)>0\) for all integers \(p,\rho\ge 5\); and \((2\rho^3-2p\rho^2+2p^2\rho-\rho^2-\rho-24)-\rho D(p,\rho)=C(\rho)\). \textup{(c)} \(\Phi(p,\rho)<0\) for all integers \(p\ge 5\), \(\rho\ge 2p\). \textup{(d)} \(N(p,k)<0\) for all integers \(p\ge 5\) and \(k\in[5-p,p-1]\setminus\{0\}\). \textup{(e)} The values \(T(5),\dots,T(19)\) and their \(2\)-adic valuations listed in Corollary~\ref{cor:F1}; and \(T(m)<m^4<2^{m-1}\) for every integer \(m\ge 23\). \textup{(f)} For the model \([0,-1,0,0,-12]\) of \(E\): \(\Delta=-62976=-2^9\cdot 3\cdot 41\), \(c_4^3/\Delta=-8/123\)
- Lean `P2qJumps.quadruplet_jumps`: `∀ {p : ℕ}, Nat.Prime p → Nat.Prime (p + 2) → Nat.Prime (p + 6) → Nat.Prime (p + 8) → P2qJumps.Jumps (p * (p + 8))` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.D_pos`: `∀ {p ρ : ℤ}, 5 ≤ p → 5 ≤ ρ → 0 < 2 * p ^ 2 - 2 * p * ρ + ρ ^ 2 - ρ` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `P2qJumps.C_identity`: `∀ (p ρ : ℤ), 2 * ρ ^ 3 - 2 * p * ρ ^ 2 + 2 * p ^ 2 * ρ - ρ ^ 2 - ρ - 24 - ρ * (2 * p ^ 2 - 2 * p * ρ + ρ ^ 2 - ρ) = (ρ - 3) * (ρ ^ 2 + 3 * ρ + 8)` axioms ['propext', 'Quot.sound']
- Lean `P2qJumps.Phi_neg`: `∀ {p ρ : ℤ}, 5 ≤ p → 2 * p ≤ ρ → -ρ ^ 4 + (2 * p + 1) * ρ ^ 3 - (2 * p ^ 3 + p ^ 2 - 12) * ρ + 2 * p ^ 4 - p ^ 2 - 24 * p - 12 < 0` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.Nfar_neg`: `∀ {p k : ℤ}, 5 ≤ p → 5 - p ≤ k → k ≤ p - 1 → k ≠ 0 → P2qJumps.Nfar p k < 0` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `P2qJumps.T_values`: `5 ^ 4 - 13 * 5 - 6 = 554 ∧ 7 ^ 4 - 13 * 7 - 6 = 2304 ∧ 11 ^ 4 - 13 * 11 - 6 = 14492 ∧ 13 ^ 4 - 13 * 13 - 6 = 28386 ∧ 17 ^ 4 - 13 * 17 - 6 = 83294 ∧ 19 ^ 4 - 13 * 19 - 6 = 130068 ∧ padicValNat 2 554 = 1 ∧ padicValNat 2 2304 = 8 ∧ padicValNat 2 14492 = 2 ∧ padicValNat 2 28386 = 1 ∧ padicValNat 2 83294 = 1 ∧ padicValNat 2 130068 = 2` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `P2qJumps.F1_tail`: `∀ (m : ℕ), 23 ≤ m → ↑m ^ 4 - 13 * ↑m - 6 < ↑m ^ 4 ∧ m ^ 4 < 2 ^ (m - 1)` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `P2qJumps.pow_gt_T`: `∀ (m : ℕ), 23 ≤ m → m ^ 4 < 2 ^ (m - 1)` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `P2qJumps.curve_disc`: `{ a₁ := 0, a₂ := -1, a₃ := 0, a₄ := 0, a₆ := -12 }.Δ = -62976` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `P2qJumps.curve_j`: `{ a₁ := 0, a₂ := -1, a₃ := 0, a₄ := 0, a₆ := -12 }.c₄ ^ 3 / { a₁ := 0, a₂ := -1, a₃ := 0, a₄ := 0, a₆ := -12 }.Δ = -8 / 123` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `P2qJumps.curve_factorizations`: `62976 = 2 ^ 9 * 3 * 41 ∧ 3936 = 2 ^ 5 * 3 * 41` axioms ['propext']
- Lean `P2qJumps.curve_points`: `6 ^ 2 = 4 ^ 3 - 4 ^ 2 - 12 ∧ 1378746 ^ 2 = 12388 ^ 3 - 12388 ^ 2 - 12` axioms ['propext']
- Lean `P2qJumps.F_mod16`: `∀ (x : ZMod 16), (x = 1 ∨ x = 9 → 2 * (x ^ 8 + 20 * x ^ 7 + 158 * x ^ 6 + 685 * x ^ 5 + 2064 * x ^ 4 + 4836 * x ^ 3 + 7976 * x ^ 2 + 5760 * x - 2808) = 8) ∧ (x = 3 ∨ x = 11 → 2 * (x ^ 8 + 20 * x ^ 7 + 158 * x ^ 6 + 685 * x ^ 5 + 2064 * x ^ 4 + 4836 * x ^ 3 + 7976 * x ^ 2 + 5760 * x - 2808) = 12) ∧ (x = 5 ∨ x = 13 → 2 * (x ^ 8 + 20 * x ^ 7 + 158 * x ^ 6 + 685 * x ^ 5 + 2064 * x ^ 4 + 4836 * x ^ 3 + 7976 * x ^ 2 + 5760 * x - 2808) = 0) ∧ (x = 7 ∨ x = 15 → 2 * (x ^ 8 + 20 * x ^ 7 + 158 * x ^ 6 + 685 * x ^ 5 + 2064 * x ^ 4 + 4836 * x ^ 3 + 7976 * x ^ 2 + 5760 * x - 2808) = 4)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.sq_mod16`: `∀ (y : ZMod 16), y ^ 2 = 0 ∨ y ^ 2 = 1 ∨ y ^ 2 = 4 ∨ y ^ 2 = 9` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.F_even`: `∀ (x : ZMod 2), x = 1 → x ^ 8 + 20 * x ^ 7 + 158 * x ^ 6 + 685 * x ^ 5 + 2064 * x ^ 4 + 4836 * x ^ 3 + 7976 * x ^ 2 + 5760 * x - 2808 = 0` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.quartic_gt_six`: `∀ (t : ℝ), 6 < 4 * t ^ 4 + 4 * t ^ 3 + 11 * t ^ 2 + 6 * t + 7` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `P2qJumps.sq_mod16_exact`: `∀ (y : ZMod 16), (∃ x, x ^ 2 = y) ↔ y = 0 ∨ y = 1 ∨ y = 4 ∨ y = 9` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.quadruplet_jumps, P2qJumps.D_pos, P2qJumps.C_identity, P2qJumps.Phi_neg, P2qJumps.Nfar_neg, P2qJumps.T_values, P2qJumps.F1_tail, P2qJumps.pow_gt_T, P2qJumps.curve_disc, P2qJumps.curve_j, P2qJumps.curve_factorizations, P2qJumps.curve_points, P2qJumps.F_mod16, P2qJumps.sq_mod16, P2qJumps.F_even, P2qJumps.quartic_gt_six, P2qJumps.sq_mod16_exact is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: (g) the squares modulo 16 are exactly 0,1,4,9: sq_mod16_exact

### `prop:A-vacuous` (proposition) at paper/p2q-jumps-v1.4.tex:903
- title: Statements about shapes that do not occur
- paper statement: [Statements about shapes that do not occur] Assume~\eqref{eq:jumps}. The statements of Part~\ref{part:B} listed below concern shapes of \(N\) that are proved impossible, and each is kernel-checked, with the paper's conclusion stated in Lean, as a consequence of that impossibility (so it holds vacuously). \textup{(a)} \(N=rst\) (excluded by Theorem~\ref{thm:L}(ii)): Lemma~\ref{lem:e123}; Lemmas~\ref{lem:qform}, \ref{lem:C}, the first two clauses of Lemma~\ref{lem:Phi} and Theorem~\ref{thm:rigid}(a); Proposition~\ref{prop:balanced} and Theorem~\ref{thm:closed}(5); Proposition~\ref{prop:pm2}, Theorem~\ref{thm:closed}(6) and Theorem~\ref{thm:rst-off}; the clauses \(5-p\le k<p\), \(k\ne0\), the d
- Lean `P2qJumps.rst_false`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.lem_e123`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → ↑r + ↑s + ↑t = ↑p + (↑q + 1) / 2 ∧ ↑r * ↑s + ↑r * ↑t + ↑s * ↑t = ↑p ^ 2 + ↑p * ↑q + (↑q - 1) / 2 ∧ Odd q` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.lem_qform_C_Phi`: `∀ {p q r s t ρ : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → ρ = r ∨ ρ = s ∨ ρ = t → have D := 2 * ↑p ^ 2 - 2 * ↑p * ↑ρ + ↑ρ ^ 2 - ↑ρ; have C := (↑ρ - 3) * (↑ρ ^ 2 + 3 * ↑ρ + 8); have Φ := -↑ρ ^ 4 + (2 * ↑p + 1) * ↑ρ ^ 3 - (2 * ↑p ^ 3 + ↑p ^ 2 - 12) * ↑ρ + 2 * ↑p ^ 4 - ↑p ^ 2 - 24 * ↑p - 12; ↑q = ↑(2 * ↑ρ ^ 3 - 2 * ↑p * ↑ρ ^ 2 + 2 * ↑p ^ 2 * ↑ρ - ↑ρ ^ 2 - ↑ρ - 24) / ↑D ∧ ↑q - ↑ρ = ↑C / ↑D ∧ D ∣ C ∧ ↑(p ^ 2 * q + 12) - ↑ρ ^ 3 = ↑ρ * ↑Φ / ↑D ∧ (ρ ^ 3 ≤ p ^ 2 * q + 12 ↔ 0 ≤ Φ)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rst_balanced`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → r < 2 * p ∨ s < 2 * p ∨ t < 2 * p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rst_off`: `∀ {p q r s t ρ : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → ρ = r ∨ ρ = s ∨ ρ = t → ∀ (d : ℤ), d = 2 ∨ d = 4 ∨ d = 6 ∨ d = 8 → ↑ρ ≠ ↑p + d ∧ ↑ρ ≠ ↑p - d` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rst_far`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → r < s ∧ r < t → have k := ↑r - ↑p; 5 - ↑p ≤ k ∧ k < ↑p ∧ k ≠ 0 ∧ (↑s - ↑t) ^ 2 = ↑(P2qJumps.Nfar (↑p) k) / (↑p ^ 2 - ↑p + ↑k * (↑k - 1)) ^ 2 ∧ False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.r3s_statements`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 3 * s → r ^ 2 ∣ p + q - 1 ∧ (∀ (m : ℕ), p + q - 1 = r ^ 2 * m → 1 ≤ m ∧ ↑s = ↑p * ↑m - ↑r + 1 ∧ ↑q = ↑r ^ 2 * ↑m - ↑p + 1 ∧ ↑p * ↑m * ↑r ^ 2 * (↑r - ↑p) = ↑r ^ 3 * (↑r - 1) - ↑p ^ 2 * (↑p - 1) + 12) ∧ ↑p ∣ ↑r ^ 4 - ↑r ^ 3 + 12 ∧ ↑r ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ ↑r ^ 2 ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ p < r ∧ r ^ 2 < p ^ 3 ∧ ↑r ≠ ↑p - 4 ∧ ↑r ≠ ↑p - 2 ∧ ↑r ≠ ↑p + 2 ∧ ↑r ≠ ↑p + 4` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.r2st_false`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 2 * s * t → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.r2st_statements`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 2 * s * t → ↑s + ↑t = -(↑p ^ 3 - ↑p ^ 2 * ↑r - ↑p ^ 2 + 2 * ↑p * ↑r ^ 3 + ↑p * ↑r ^ 2 - 2 * ↑p * ↑r + ↑r ^ 3 - ↑r ^ 2 - 12) / (↑r * (↑p * ↑r + 2 * ↑p - ↑r ^ 2 + ↑r)) ∧ ↑s * ↑t = (2 * ↑p ^ 4 * ↑r + ↑p ^ 4 - 2 * ↑p ^ 3 * ↑r ^ 2 - ↑p ^ 3 + 2 * ↑p ^ 2 * ↑r ^ 4 - ↑p ^ 2 * ↑r ^ 2 - ↑p ^ 2 * ↑r - 24 * ↑p * ↑r - 12 * ↑p + 12 * ↑r ^ 2 - 12 * ↑r) / (↑r * (↑p - ↑r) * (↑p * ↑r + 2 * ↑p - ↑r ^ 2 + ↑r)) ∧ ↑q = (2 * ↑p ^ 2 * ↑r ^ 2 + ↑p ^ 2 * ↑r - 2 * ↑p * ↑r ^ 3 - ↑p * ↑r + 2 * ↑r ^ 5 - ↑r ^ 3 - ↑r ^ 2 - 12 * ↑r - 24) / ((↑p - ↑r) * (↑p ` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.four_false`: `∀ {p q r s t u : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → Nat.Prime u → p ≠ q → r ≠ s → r ≠ t → r ≠ u → s ≠ t → s ≠ u → t ≠ u → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t * u → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.four_statements`: `∀ {p q r s t u : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → Nat.Prime u → p ≠ q → r ≠ s → r ≠ t → r ≠ u → s ≠ t → s ≠ u → t ≠ u → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t * u → ↑(r * s + r * t + r * u + s * t + s * u + t * u) = ↑p + (↑q - 1) / 2 ∧ 6 * √↑(p ^ 2 * q + 12) ≤ ↑(r * s + r * t + r * u + s * t + s * u + t * u) ∧ ¬(r = 5 ∧ s = 7)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.four_vacuous`: `∀ {p q r s t u : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → Nat.Prime u → p ≠ q → r ≠ s → r ≠ t → r ≠ u → s ≠ t → s ≠ u → t ≠ u → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t * u → ∀ (P : Prop), P` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rigid_finite_candidates`: `∀ (ρ : ℤ), 5 ≤ ρ → {p | 5 ≤ p ∧ 2 * p ^ 2 - 2 * p * ρ + ρ ^ 2 - ρ ∣ (ρ - 3) * (ρ ^ 2 + 3 * ρ + 8)}.Finite` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.r2st_offset_sigma_neg`: `∀ (p r : ℤ), 5 ≤ p → r = p + 2 ∨ r = p - 2 → -(↑p ^ 3 - ↑p ^ 2 * ↑r - ↑p ^ 2 + 2 * ↑p * ↑r ^ 3 + ↑p * ↑r ^ 2 - 2 * ↑p * ↑r + ↑r ^ 3 - ↑r ^ 2 - 12) / (↑r * (↑p * ↑r + 2 * ↑p - ↑r ^ 2 + ↑r)) < 0` axioms ['propext', 'Classical.choice', 'Quot.sound']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.rst_false, P2qJumps.lem_e123, P2qJumps.lem_qform_C_Phi, P2qJumps.rst_balanced, P2qJumps.rst_off, P2qJumps.rst_far, P2qJumps.r3s_statements, P2qJumps.r2st_false, P2qJumps.r2st_statements, P2qJumps.four_false, P2qJumps.four_statements, P2qJumps.four_vacuous, P2qJumps.rigid_finite_candidates, P2qJumps.r2st_offset_sigma_neg is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: non-vacuous sentences of thm:rigid(a),(c): rigid_finite_candidates, r2st_offset_sigma_neg

### `thm:A-E-shapes` (theorem) at paper/p2q-jumps-v1.4.tex:917
- title: final sentence of Theorem~\ref{thm:E}
- paper statement: [final sentence of Theorem~\ref{thm:E}] Assume~\eqref{eq:jumps} and that \(r^2\mid N\) for some prime \(r\). Then one of the following holds. \begin{enumerate} \item[\textup{(a)}] \(N=r^2V\) or \(N=r^3V\) for a prime \(r\) and a squarefree \(V\) with \(\gcd(r,V)=1\) and \(\omega(V)\ge 2\). \item[\textup{(b)}] \(N=r_1^2r_2^2V\) for distinct primes \(r_1,r_2\) and a squarefree \(V\) with \(\gcd(r_1r_2,V)=1\) and \(\omega(V)\ge 1\); moreover \(r_1r_2\mid L(p)\) and \(q>5p^2-4p-3\). \end{enumerate}
- Lean `P2qJumps.theoremE_shapes`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → (∃ r, Nat.Prime r ∧ r ^ 2 ∣ p ^ 2 * q + 12) → (∃ r V, Nat.Prime r ∧ Squarefree V ∧ r.Coprime V ∧ 2 ≤ V.primeFactors.card ∧ (p ^ 2 * q + 12 = r ^ 2 * V ∨ p ^ 2 * q + 12 = r ^ 3 * V)) ∨ ∃ r₁ r₂ V, Nat.Prime r₁ ∧ Nat.Prime r₂ ∧ r₁ ≠ r₂ ∧ Squarefree V ∧ (r₁ * r₂).Coprime V ∧ 1 ≤ V.primeFactors.card ∧ p ^ 2 * q + 12 = r₁ ^ 2 * r₂ ^ 2 * V ∧ ↑(r₁ * r₂) ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ 5 * ↑p ^ 2 - 4 * ↑p - 3 < ↑q` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.theoremE_shapes is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:A-C-K` (proposition) at paper/p2q-jumps-v1.4.tex:947
- title: the divisor \(K\)
- paper statement: [the divisor \(K\)] Assume~\eqref{eq:jumps} and \(r^2\mid N\) for some prime \(r\). Then \(K=N/\mathrm{rad}(N)\) satisfies \(K>1\), \(K\mid L(p)\) and \(\gcd(K,6p)=1\).
- Lean `P2qJumps.propC_K`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → (∃ r, Nat.Prime r ∧ r ^ 2 ∣ p ^ 2 * q + 12) → 1 < (p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12) ∧ ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ ((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)).Coprime (6 * p)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.propC_K is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: f=phi(M), a=p(p-1), g=sigma(M), b=p^2+p+1

### `prop:A-C-j1` (proposition) at paper/p2q-jumps-v1.4.tex:960
- title: the system for \(j=1\)
- paper statement: [the system for \(j=1\)] Assume~\eqref{eq:jumps} and \(N=Ms\) with \(s\) prime and \(\gcd(M,s)=1\). Then \[ Ms-p^2q=12,\qquad fs-aq=f-a+12,\qquad gs-bq=b+12-g, \] the determinant \(p^2f-aM\) of the first two equations in the unknowns \((s,q)\) is nonzero, and \((s,q)\) is the only rational solution \((x,y)\) of \(Mx-p^2y=12\), \(fx-ay=f-a+12\).
- Lean `P2qJumps.propC_j1`: `∀ {p q M s : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime s → M.Coprime s → p ^ 2 * q + 12 = M * s → (↑M * ↑s - ↑p ^ 2 * ↑q = 12 ∧ ↑M.totient * ↑s - ↑p * (↑p - 1) * ↑q = ↑M.totient - ↑p * (↑p - 1) + 12 ∧ ↑((ArithmeticFunction.sigma 1) M) * ↑s - (↑p ^ 2 + ↑p + 1) * ↑q = ↑p ^ 2 + ↑p + 1 + 12 - ↑((ArithmeticFunction.sigma 1) M)) ∧ ↑p ^ 2 * ↑M.totient - ↑p * (↑p - 1) * ↑M ≠ 0 ∧ ∀ (x y : ℚ), ↑M * x - ↑p ^ 2 * y = 12 → ↑M.totient * x - ↑p * (↑p - 1) * y = ↑M.totient - ↑p * (↑p - 1) + 12 → x = ↑s ∧ y = ↑q` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.propC_j1 is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: f=phi(M), a=p(p-1), g=sigma(M), b=p^2+p+1; determinant and unique rational solution clause by clause

### `prop:A-C-j2` (proposition) at paper/p2q-jumps-v1.4.tex:979
- title: the system for \(j=2\)
- paper statement: [the system for \(j=2\)] Assume~\eqref{eq:jumps} and \(N=Mst\) with \(s\ne t\) prime and \(\gcd(M,st)=1\). Put \(S=s+t\), \(\Pi=st\). Then \[ M\Pi-p^2q=12,\qquad f\Pi-fS-aq=12-a-f,\qquad g\Pi+gS-bq=b+12-g, \] the determinant \(\Delta=M(ag+bf)-2p^2fg\) of this system in the unknowns \((q,S,\Pi)\) is nonzero, and \((q,S,\Pi)\) is its only rational solution.
- Lean `P2qJumps.propC_j2`: `∀ {p q M s t : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime s → Nat.Prime t → s ≠ t → M.Coprime (s * t) → p ^ 2 * q + 12 = M * s * t → (↑M * (↑s * ↑t) - ↑p ^ 2 * ↑q = 12 ∧ ↑M.totient * (↑s * ↑t) - ↑M.totient * (↑s + ↑t) - ↑p * (↑p - 1) * ↑q = 12 - ↑p * (↑p - 1) - ↑M.totient ∧ ↑((ArithmeticFunction.sigma 1) M) * (↑s * ↑t) + ↑((ArithmeticFunction.sigma 1) M) * (↑s + ↑t) - (↑p ^ 2 + ↑p + 1) * ↑q = ↑p ^ 2 + ↑p + 1 + 12 - ↑((ArithmeticFunction.sigma 1) M)) ∧ ↑M * (↑p * (↑p - 1) * ↑((ArithmeticFunction.sigma 1) M) + (↑p ^ 2 + ↑p + 1) * ↑M.totient) - 2 * ↑p ^ 2 * ↑M.totient * ↑((ArithmeticFunction.sigma 1) M) ≠ 0 ∧ ∀ (x S P : ℚ), ↑M * P - ↑p ^ 2 * x = 12 → ↑M.totie` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.propC_j2 is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: Delta = M(ag+bf)-2p^2 fg with the same f,a,g,b; unknowns (q,S,Pi)

### `thm:A-implies` (theorem) at paper/p2q-jumps-v1.4.tex:1012
- title: Proposition~\ref{prop:implies-corrected}
- paper statement: [Proposition~\ref{prop:implies-corrected}] Conjecture~\ref{conj:vanish} (\texttt{Conjecture3}) holds if and only if H1, H2 and H3 hold. Consequently, if H1 holds, Conjecture~\ref{conj:vanish} holds if and only if H2 and H3 hold.
- Lean `P2qJumps.prop_implies_corrected`: `P2qJumps.Conjecture3 ↔ P2qJumps.H1 ∧ P2qJumps.H2 ∧ P2qJumps.H3` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.implies_corrected_of_H1`: `P2qJumps.H1 → (P2qJumps.Conjecture3 ↔ P2qJumps.H2 ∧ P2qJumps.H3)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.prop_implies_corrected, P2qJumps.implies_corrected_of_H1 is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:A-three` (theorem) at paper/p2q-jumps-v1.4.tex:1040
- title: reduction to \(\omega(N)\ge 4\) or \(r^2s^2t\)
- paper statement: [reduction to \(\omega(N)\ge 4\) or \(r^2s^2t\)] \begin{enumerate} \item[\textup{(a)}] Assume~\eqref{eq:jumps}. Then \(\omega(N)\ge 4\), or \(N=r^2s^2t\) for pairwise distinct primes \(r,s,t\). \item[\textup{(b)}] The claim ``every solution has \(N=r^3s\), \(N=r^2st\) or \(\omega(N)\ge 4\)'' (\texttt{ThreeRegimes}) holds if and only if no solution has \(N=r^2s^2t\) with pairwise distinct primes \(r,s,t\) (\texttt{R2S2TEmpty}). \end{enumerate} Neither \texttt{ThreeRegimes} nor \texttt{R2S2TEmpty} is proved.
- Lean `P2qJumps.omega4_or_r2s2t`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → 4 ≤ (p ^ 2 * q + 12).primeFactors.card ∨ ∃ r s t, Nat.Prime r ∧ Nat.Prime s ∧ Nat.Prime t ∧ r ≠ s ∧ r ≠ t ∧ s ≠ t ∧ p ^ 2 * q + 12 = r ^ 2 * s ^ 2 * t` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.threeRegimes_iff_r2s2t`: `P2qJumps.ThreeRegimes ↔ P2qJumps.R2S2TEmpty` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.omega4_or_r2s2t, P2qJumps.threeRegimes_iff_r2s2t is not pinned in the claim map (the report shows it; pin it after comparing)
- acknowledged status sentence at paper/p2q-jumps-v1.4.tex:2472 (reviewed, not hidden): ['is open']: "\(r^3st\) is now excluded ( <REF> ), and by <SELF> the claim is equivalent to the emptiness of \(r^2s^2t\), which is open" (reason: 'is open' is said of the emptiness of r^2s^2t, not of Theorem A-three, which is proved)
- claim-map note: ThreeRegimes and R2S2TEmpty as defined in ThreeRegimes.lean

### `prop:A-p7` (proposition) at paper/p2q-jumps-v1.4.tex:1068
- title: the \(p=7\) equations
- paper statement: [the \(p=7\) equations] Let \(p=7\) and let \(q\ne 7\) be prime with~\eqref{eq:jumps}. Then, in \(\mathbb Z\), \[ \ph(N)=42q-30,\quad \sig(N)=57q+69,\quad 7\ph(N)=6N-282,\quad 49\sig(N)=57N+2697, \] \[ 42\sig(N)-57\ph(N)=4608,\qquad 343\,\ph(N)\sig(N)=342N^2+108N-760554 . \] Moreover \(N\equiv 5\) and \(\ph(N)\equiv 5\pmod 7\); in particular \(7\nmid\ph(N)\).
- Lean `P2qJumps.p7_identities`: `∀ {q : ℕ}, Nat.Prime q → q ≠ 7 → P2qJumps.Jumps (7 ^ 2 * q) → ↑(7 ^ 2 * q + 12).totient = 42 * ↑q - 30 ∧ ↑((ArithmeticFunction.sigma 1) (7 ^ 2 * q + 12)) = 57 * ↑q + 69 ∧ 7 * ↑(7 ^ 2 * q + 12).totient = 6 * ↑(7 ^ 2 * q + 12) - 282 ∧ 49 * ↑((ArithmeticFunction.sigma 1) (7 ^ 2 * q + 12)) = 57 * ↑(7 ^ 2 * q + 12) + 2697 ∧ 42 * ↑((ArithmeticFunction.sigma 1) (7 ^ 2 * q + 12)) - 57 * ↑(7 ^ 2 * q + 12).totient = 4608 ∧ 343 * ↑(7 ^ 2 * q + 12).totient * ↑((ArithmeticFunction.sigma 1) (7 ^ 2 * q + 12)) = 342 * ↑(7 ^ 2 * q + 12) ^ 2 + 108 * ↑(7 ^ 2 * q + 12) - 760554` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.p7_mod`: `∀ {q : ℕ}, Nat.Prime q → q ≠ 7 → P2qJumps.Jumps (7 ^ 2 * q) → (7 ^ 2 * q + 12) % 7 = 5 ∧ (7 ^ 2 * q + 12).totient % 7 = 5 ∧ ¬7 ∣ (7 ^ 2 * q + 12).totient` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.p7_identities, P2qJumps.p7_mod is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:A-p7-ge11` (proposition) at paper/p2q-jumps-v1.4.tex:1092
- title: no prime \(\le 7\) when \(\omega(N)\ge 4\)
- paper statement: [no prime \(\le 7\) when \(\omega(N)\ge 4\)] With \(p=7\) and four pairwise distinct primes dividing \(N\), every prime factor of \(N\) is at least \(11\); in particular \(5\nmid N\).
- Lean `P2qJumps.p7_omega4_ge11`: `∀ {q a b c d : ℕ}, Nat.Prime q → q ≠ 7 → P2qJumps.Jumps (7 ^ 2 * q) → Nat.Prime a → Nat.Prime b → Nat.Prime c → Nat.Prime d → a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → a ∣ 7 ^ 2 * q + 12 → b ∣ 7 ^ 2 * q + 12 → c ∣ 7 ^ 2 * q + 12 → d ∣ 7 ^ 2 * q + 12 → (∀ (r : ℕ), Nat.Prime r → r ∣ 7 ^ 2 * q + 12 → 11 ≤ r) ∧ ¬5 ∣ 7 ^ 2 * q + 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.p7_omega4_ge11 is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:A-p7-prefix` (proposition) at paper/p2q-jumps-v1.4.tex:1101
- title: prefix bound
- paper statement: [prefix bound] Let \(b,h,s,M,F_-,F_+\) be integers with \(b,h,s,M\ge 0\) and \(F_-F_+\le M^2\). If \(343(hF_-)(sF_+)=342(bM)^2+108bM-760554\) and \(342b^2-343hs\ge 1\), then \(M\le 872\). Since \(872<11\cdot 13\cdot 17\), no prefix with \(342b^2-343\ph(b)\sig(b)\ge 1\) can be completed by three or more further distinct primes \(\ge 11\).
- Lean `P2qJumps.p7_prefix_bound`: `∀ (b h s M Fm Fp : ℤ), 0 ≤ b → 0 ≤ h → 0 ≤ s → 0 ≤ M → Fm * Fp ≤ M ^ 2 → 343 * (h * Fm) * (s * Fp) = 342 * (b * M) ^ 2 + 108 * (b * M) - 760554 → 1 ≤ 342 * b ^ 2 - 343 * h * s → M ≤ 872` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `P2qJumps.p7_prune_threshold`: `872 < 11 * 13 * 17` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `P2qJumps.p7_prefix_no_completion`: `∀ {q b : ℕ} (S : Finset ℕ), Nat.Prime q → q ≠ 7 → P2qJumps.Jumps (7 ^ 2 * q) → (∀ r ∈ S, Nat.Prime r ∧ 11 ≤ r ∧ ¬r ∣ b) → 3 ≤ S.card → 7 ^ 2 * q + 12 = b * ∏ r ∈ S, r → 342 * ↑b ^ 2 - 343 * ↑b.totient * ↑((ArithmeticFunction.sigma 1) b) < 1` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.p7_prefix_bound, P2qJumps.p7_prune_threshold, P2qJumps.p7_prefix_no_completion is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: the concluding sentence is p7_prefix_no_completion

### `thm:A-p7-descent` (theorem) at paper/p2q-jumps-v1.4.tex:1125
- title: \(p=7\) descent; \path{p7_squarefree_empty}, \path{p7_squarefree_7_8_9}
- paper statement: [\(p=7\) descent; \path{p7_squarefree_empty}, \path{p7_squarefree_7_8_9}] Let \(q\neq 7\) be prime, \(n=49q\), \(N=n+12\), and suppose~\eqref{eq:jumps}. If \(N\) is squarefree, then \(\omega(N)\notin\{7,8,9\}\).
- Lean `P2qJumps.p7_squarefree_empty`: `∀ {q : ℕ}, Nat.Prime q → q ≠ 7 → P2qJumps.Jumps (7 ^ 2 * q) → Squarefree (7 ^ 2 * q + 12) → 7 ≤ (7 ^ 2 * q + 12).primeFactors.card → (7 ^ 2 * q + 12).primeFactors.card ≤ 9 → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.p7_squarefree_7_8_9`: `∀ (q : ℕ), Nat.Prime q → q ≠ 7 → 5 ≤ q → (49 * q + 12).totient = (49 * q).totient + 12 → (ArithmeticFunction.sigma 1) (49 * q + 12) = (ArithmeticFunction.sigma 1) (49 * q) + 12 → Squarefree (49 * q + 12) → (49 * q + 12).primeFactors.card = 7 ∨ (49 * q + 12).primeFactors.card = 8 ∨ (49 * q + 12).primeFactors.card = 9 → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of p7_squarefree_empty, p7_squarefree_7_8_9 is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: p7_squarefree_empty: 7 <= omega <= 9 -> False

### `thm:A-H1` (theorem) at paper/p2q-jumps-v1.4.tex:1134
- title: H1; \path{H1_holds}, \path{no_squarefree}
- paper statement: [H1; \path{H1_holds}, \path{no_squarefree}] Under~\eqref{eq:jumps} with \(n=p^2q\), \(N=n+12\) is not squarefree. In particular H1 holds, and Conjecture~\ref{conj:vanish} holds if and only if H2 and H3 hold (\path{conjecture_iff_H2_H3}).
- Lean `P2qJumps.no_squarefree`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ¬Squarefree (p ^ 2 * q + 12)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.H1_holds`: `P2qJumps.H1` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.conjecture_iff_H2_H3`: `P2qJumps.Conjecture3 ↔ P2qJumps.H2 ∧ P2qJumps.H3` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of no_squarefree, H1_holds, P2qJumps.conjecture_iff_H2_H3 is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:A-r2s2t-dvd` (theorem) at paper/p2q-jumps-v1.4.tex:1150
- title: \(r^2s^2t\) forces \(rs\mid L(p)\)
- paper statement: [\(r^2s^2t\) forces \(rs\mid L(p)\)] Assume~\eqref{eq:jumps}. If \(N=r^2s^2t\) with pairwise distinct primes \(r,s,t\), then \(rs\mid L(p)\) and \(rs\le L(p)\).
- Lean `P2qJumps.r2s2t_rs_dvd_L`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 2 * s ^ 2 * t → ↑(r * s) ∣ P2qJumps.Lpoly ↑p ∧ r * s ≤ p ^ 3 - p ^ 2 - 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.r2s2t_rs_dvd_L is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: rs <= L(p) is stated with natural subtraction in Lean; equal to the integer L(p) since p >= 5

### `thm:A-H2-shapes` (theorem) at paper/p2q-jumps-v1.4.tex:1160
- title: Reduction of H2
- paper statement: [Reduction of H2] If no solution of~\eqref{eq:jumps} has \(N=r^2s^2t\) with pairwise distinct primes (\texttt{R2S2TEmpty}) and no solution has \(N=r^2s^2tu\) with pairwise distinct primes (\texttt{R2S2TUEmpty}), then H2 holds.
- Lean `P2qJumps.H2_of_shapes`: `P2qJumps.R2S2TEmpty → P2qJumps.R2S2TUEmpty → P2qJumps.H2` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.H2_of_shapes is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: H2, R2S2TEmpty, R2S2TUEmpty as defined in ImpliesCorrected.lean / H2Reduction.lean

### `thm:A-H3` (theorem) at paper/p2q-jumps-v1.4.tex:1168
- title: Two-adic condition for H3
- paper statement: [Two-adic condition for H3] Assume~\eqref{eq:jumps}. If \(j(N)\ge 3\), then \(2^{j(N)-1}\mid T(p)\) and \(p\equiv 3\pmod 4\). Consequently H3 holds for every \(p\equiv 1\pmod 4\): there is no solution with \(p\equiv 1\pmod 4\), \(R(N)\ne\emptyset\) and \(j(N)\ge 3\).
- Lean `P2qJumps.H3_twoAdic`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → 3 ≤ P2qJumps.simpleCount (p ^ 2 * q + 12) → 2 ^ (P2qJumps.simpleCount (p ^ 2 * q + 12) - 1) ∣ P2qStructural.T ↑p ∧ p % 4 = 3` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.H3_of_mod4`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → p % 4 = 1 → ¬((P2qJumps.repPrimes (p ^ 2 * q + 12)).Nonempty ∧ 3 ≤ P2qJumps.simpleCount (p ^ 2 * q + 12))` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.H3_twoAdic, P2qJumps.H3_of_mod4 is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: j(N) = simpleCount N; second sentence = H3_of_mod4

### `thm:closed` (theorem) at paper/p2q-jumps-v1.4.tex:1233
- title: Closed shapes
- paper statement: [Closed shapes] Let \(p\) and \(q\) be distinct primes, \(n=p^2q\), and \(N=n+12\). Suppose~\eqref{eq:jumps} holds. Then \(p,q\ge 5\), the integer \(N\) is odd, coprime to \(6pq\), and not a square, and \(N\) is of none of the following forms: \begin{enumerate} \item a prime; \item a prime power \(r^k\) with \(k\ge 2\); \item a product of two distinct primes; \item \(r^2s\) or \(rs^2\) with distinct primes \(r,s\); \item a product of three distinct primes each at least \(2p\); \item a product of three distinct primes of which one equals \(p-2\). \end{enumerate} In particular there is no solution with \(\{p,q\}\cap\{2,3\}\ne\emptyset\).
- Lean `P2qJumps.theorem_closed`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → 5 ≤ p ∧ 5 ≤ q ∧ Odd (p ^ 2 * q + 12) ∧ (p ^ 2 * q + 12).Coprime (6 * p * q) ∧ ¬IsSquare (p ^ 2 * q + 12) ∧ ¬Nat.Prime (p ^ 2 * q + 12) ∧ (∀ (r k : ℕ), Nat.Prime r → 2 ≤ k → p ^ 2 * q + 12 ≠ r ^ k) ∧ (∀ (r s : ℕ), Nat.Prime r → Nat.Prime s → r ≠ s → p ^ 2 * q + 12 ≠ r * s) ∧ (∀ (r s : ℕ), Nat.Prime r → Nat.Prime s → r ≠ s → p ^ 2 * q + 12 ≠ r ^ 2 * s ∧ p ^ 2 * q + 12 ≠ r * s ^ 2) ∧ (∀ (r s t : ℕ), Nat.Prime r → Nat.Prime s → Nat.Prime t → r ≠ s → r ≠ t → s ≠ t → 2 * p ≤ r → 2 * p ≤ s → 2 * p ≤ t → p ^ 2 * q + 12 ≠ r * s * t) ∧ (∀ (r s t : ℕ), Nat.Prime r → Nat.Prime s → Nat.Prime t → r ≠ s → r ≠ t → s ≠ t → p - 2 ∈ ` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rst_balanced`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → r < 2 * p ∨ s < 2 * p ∨ t < 2 * p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rst_off`: `∀ {p q r s t ρ : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → ρ = r ∨ ρ = s ∨ ρ = t → ∀ (d : ℤ), d = 2 ∨ d = 4 ∨ d = 6 ∨ d = 8 → ↑ρ ≠ ↑p + d ∧ ↑ρ ≠ ↑p - d` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of theorem_closed, rst_balanced, rst_off is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: items 1-6 and the closing sentence are conjuncts of theorem_closed

### `thm:rigid` (theorem) at paper/p2q-jumps-v1.4.tex:1250
- title: Rigidity equations
- paper statement: [Rigidity equations] Assume the hypotheses of Theorem~\ref{thm:closed}. \begin{enumerate} \item[\textup{(a)}] If \(N=rst\) with distinct primes \(r,s,t\ge 5\) and \(\rho\) denotes any one of them, then \begin{equation} q=\rho+\frac{C(\rho)}{D(p,\rho)},\qquad C(\rho)=(\rho-3)(\rho^2+3\rho+8),\qquad D(p,\rho)=2p^2-2p\rho+\rho^2-\rho. \end{equation} In particular \(D(p,\rho)\) divides the \(p\)-free integer \(C(\rho)\). For each prime \(\rho\) there are only finitely many candidate values of \(p\). \item[\textup{(b)}] If \(N=r^3s\) with distinct primes \(r,s\ge 5\), then \(r^2\) divides \(p+q-1\). Writing \(p+q-1=r^2m\) with an integer \(m\ge 1\), one has \(s=pm-r+1\), \(q=r^2m-p+1\), and \begi
- Lean `P2qJumps.lem_qform_C_Phi`: `∀ {p q r s t ρ : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → ρ = r ∨ ρ = s ∨ ρ = t → have D := 2 * ↑p ^ 2 - 2 * ↑p * ↑ρ + ↑ρ ^ 2 - ↑ρ; have C := (↑ρ - 3) * (↑ρ ^ 2 + 3 * ↑ρ + 8); have Φ := -↑ρ ^ 4 + (2 * ↑p + 1) * ↑ρ ^ 3 - (2 * ↑p ^ 3 + ↑p ^ 2 - 12) * ↑ρ + 2 * ↑p ^ 4 - ↑p ^ 2 - 24 * ↑p - 12; ↑q = ↑(2 * ↑ρ ^ 3 - 2 * ↑p * ↑ρ ^ 2 + 2 * ↑p ^ 2 * ↑ρ - ↑ρ ^ 2 - ↑ρ - 24) / ↑D ∧ ↑q - ↑ρ = ↑C / ↑D ∧ D ∣ C ∧ ↑(p ^ 2 * q + 12) - ↑ρ ^ 3 = ↑ρ * ↑Φ / ↑D ∧ (ρ ^ 3 ≤ p ^ 2 * q + 12 ↔ 0 ≤ Φ)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.r3s_statements`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 3 * s → r ^ 2 ∣ p + q - 1 ∧ (∀ (m : ℕ), p + q - 1 = r ^ 2 * m → 1 ≤ m ∧ ↑s = ↑p * ↑m - ↑r + 1 ∧ ↑q = ↑r ^ 2 * ↑m - ↑p + 1 ∧ ↑p * ↑m * ↑r ^ 2 * (↑r - ↑p) = ↑r ^ 3 * (↑r - 1) - ↑p ^ 2 * (↑p - 1) + 12) ∧ ↑p ∣ ↑r ^ 4 - ↑r ^ 3 + 12 ∧ ↑r ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ ↑r ^ 2 ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ p < r ∧ r ^ 2 < p ^ 3 ∧ ↑r ≠ ↑p - 4 ∧ ↑r ≠ ↑p - 2 ∧ ↑r ≠ ↑p + 2 ∧ ↑r ≠ ↑p + 4` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.r2st_statements`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 2 * s * t → ↑s + ↑t = -(↑p ^ 3 - ↑p ^ 2 * ↑r - ↑p ^ 2 + 2 * ↑p * ↑r ^ 3 + ↑p * ↑r ^ 2 - 2 * ↑p * ↑r + ↑r ^ 3 - ↑r ^ 2 - 12) / (↑r * (↑p * ↑r + 2 * ↑p - ↑r ^ 2 + ↑r)) ∧ ↑s * ↑t = (2 * ↑p ^ 4 * ↑r + ↑p ^ 4 - 2 * ↑p ^ 3 * ↑r ^ 2 - ↑p ^ 3 + 2 * ↑p ^ 2 * ↑r ^ 4 - ↑p ^ 2 * ↑r ^ 2 - ↑p ^ 2 * ↑r - 24 * ↑p * ↑r - 12 * ↑p + 12 * ↑r ^ 2 - 12 * ↑r) / (↑r * (↑p - ↑r) * (↑p * ↑r + 2 * ↑p - ↑r ^ 2 + ↑r)) ∧ ↑q = (2 * ↑p ^ 2 * ↑r ^ 2 + ↑p ^ 2 * ↑r - 2 * ↑p * ↑r ^ 3 - ↑p * ↑r + 2 * ↑r ^ 5 - ↑r ^ 3 - ↑r ^ 2 - 12 * ↑r - 24) / ((↑p - ↑r) * (↑p ` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rst_false`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.r3s_empty`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r ^ 3 * s` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.r2st_false`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 2 * s * t → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rigid_finite_candidates`: `∀ (ρ : ℤ), 5 ≤ ρ → {p | 5 ≤ p ∧ 2 * p ^ 2 - 2 * p * ρ + ρ ^ 2 - ρ ∣ (ρ - 3) * (ρ ^ 2 + 3 * ρ + 8)}.Finite` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.r2st_offset_sigma_neg`: `∀ (p r : ℤ), 5 ≤ p → r = p + 2 ∨ r = p - 2 → -(↑p ^ 3 - ↑p ^ 2 * ↑r - ↑p ^ 2 + 2 * ↑p * ↑r ^ 3 + ↑p * ↑r ^ 2 - 2 * ↑p * ↑r + ↑r ^ 3 - ↑r ^ 2 - 12) / (↑r * (↑p * ↑r + 2 * ↑p - ↑r ^ 2 + ↑r)) < 0` axioms ['propext', 'Classical.choice', 'Quot.sound']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of lem_qform_C_Phi, r3s_statements, r2st_statements, P2qJumps.rst_false, P2qJumps.r3s_empty, P2qJumps.r2st_false, P2qJumps.rigid_finite_candidates, P2qJumps.r2st_offset_sigma_neg is not pinned in the claim map (the report shows it; pin it after comparing)

### `lem:equiv` (lemma) at paper/p2q-jumps-v1.4.tex:1301
- paper statement: The identities~\eqref{eq:jumps} are equivalent to \(A(N)=A(n)\) and \(B(N)=B(n)\), and they imply \(\delta(N)=\delta(n)\).
- Lean `P2qJumps.jumps_iff_AB`: `∀ (n : ℕ), P2qJumps.Jumps n ↔ ↑(n + 12) - ↑(n + 12).totient = ↑n - ↑n.totient ∧ ↑((ArithmeticFunction.sigma 1) (n + 12)) - ↑(n + 12) = ↑((ArithmeticFunction.sigma 1) n) - ↑n` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.jumps_delta`: `∀ (n : ℕ), P2qJumps.Jumps n → ↑((ArithmeticFunction.sigma 1) (n + 12)) + ↑(n + 12).totient - 2 * ↑(n + 12) = ↑((ArithmeticFunction.sigma 1) n) + ↑n.totient - 2 * ↑n` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of jumps_iff_AB, jumps_delta is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: corrected: jumps <-> (A,B equal) and jumps -> delta equal; the converse fails (remark, delta_eq_not_jumps_63)

### `lem:AB` (lemma) at paper/p2q-jumps-v1.4.tex:1318
- paper statement: If \(n=p^2q\) with distinct primes \(p,q\), then \begin{equation} A(n)=p(p+q-1),\qquad B(n)=(1+p)(1+q)+p^2,\qquad \delta(n)=2p+q+1. \end{equation}
- Lean `P2qJumps.AB_p2q`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → ↑(p ^ 2 * q) - ↑(p ^ 2 * q).totient = ↑p * (↑p + ↑q - 1) ∧ ↑((ArithmeticFunction.sigma 1) (p ^ 2 * q)) - ↑(p ^ 2 * q) = (1 + ↑p) * (1 + ↑q) + ↑p ^ 2 ∧ ↑((ArithmeticFunction.sigma 1) (p ^ 2 * q)) + ↑(p ^ 2 * q).totient - 2 * ↑(p ^ 2 * q) = 2 * ↑p + ↑q + 1` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of AB_p2q is not pinned in the claim map (the report shows it; pin it after comparing)

### `lem:cot` (lemma) at paper/p2q-jumps-v1.4.tex:1341
- paper statement: If \(m>1\) and \(r\) is the least prime factor of \(m\), then \(A(m)\ge m/r\), with equality if and only if \(m\) is a power of \(r\).
- Lean `P2qJumps.cot_le`: `∀ {m : ℕ}, 1 < m → m / m.minFac ≤ m - m.totient` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.cot_eq_iff`: `∀ {m : ℕ}, 1 < m → (m - m.totient = m / m.minFac ↔ ∃ k, m = m.minFac ^ k)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of cot_le, cot_eq_iff is not pinned in the claim map (the report shows it; pin it after comparing)

### `lem:Ark` (lemma) at paper/p2q-jumps-v1.4.tex:1352
- paper statement: If \(r\) is prime and \(k\ge 1\), then \(A(r^k)=r^{k-1}\).
- Lean `P2qJumps.A_prime_pow`: `∀ {r k : ℕ}, Nat.Prime r → 1 ≤ k → ↑(r ^ k) - ↑(r ^ k).totient = ↑r ^ (k - 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of A_prime_pow is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:23` (proposition) at paper/p2q-jumps-v1.4.tex:1366
- paper statement: No solution of~\eqref{eq:jumps} exists if \(2\mid n\) or \(3\mid n\).
- Lean `P2qJumps.prop_23`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ¬2 ∣ p ^ 2 * q ∧ ¬3 ∣ p ^ 2 * q` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of prop_23 is not pinned in the claim map (the report shows it; pin it after comparing)

### `cor:gcd` (corollary) at paper/p2q-jumps-v1.4.tex:1393
- paper statement: If~\eqref{eq:jumps} holds then \(p,q\ge 5\), \(N\) is odd, and \(\gcd(N,6pq)=1\).
- Lean `P2qJumps.cor_gcd`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → 5 ≤ p ∧ 5 ≤ q ∧ Odd (p ^ 2 * q + 12) ∧ (p ^ 2 * q + 12).Coprime (6 * p * q)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of cor_gcd is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:square` (proposition) at paper/p2q-jumps-v1.4.tex:1404
- paper statement: If~\eqref{eq:jumps} holds then \(N\) is not a square.
- Lean `P2qJumps.prop_square`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ¬IsSquare (p ^ 2 * q + 12)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of prop_square is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:primepower` (proposition) at paper/p2q-jumps-v1.4.tex:1415
- paper statement: If~\eqref{eq:jumps} holds then \(N\) is neither prime nor a prime power \(r^k\) with \(k\ge 2\).
- Lean `P2qJumps.prop_primepower`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ¬Nat.Prime (p ^ 2 * q + 12) ∧ ∀ (r k : ℕ), Nat.Prime r → 2 ≤ k → p ^ 2 * q + 12 ≠ r ^ k` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of prop_primepower is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:rs` (proposition) at paper/p2q-jumps-v1.4.tex:1426
- paper statement: If~\eqref{eq:jumps} holds then \(N\) is not a product of two distinct primes.
- Lean `P2qJumps.prop_rs`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ∀ {r s : ℕ}, Nat.Prime r → Nat.Prime s → r ≠ s → p ^ 2 * q + 12 ≠ r * s` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of prop_rs is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:r2s` (proposition) at paper/p2q-jumps-v1.4.tex:1435
- paper statement: If~\eqref{eq:jumps} holds then \(N\) is neither \(r^2s\) nor \(rs^2\).
- Lean `P2qJumps.prop_r2s`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ∀ {r s : ℕ}, Nat.Prime r → Nat.Prime s → r ≠ s → p ^ 2 * q + 12 ≠ r ^ 2 * s ∧ p ^ 2 * q + 12 ≠ r * s ^ 2` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of prop_r2s is not pinned in the claim map (the report shows it; pin it after comparing)

### `lem:e123` (lemma) at paper/p2q-jumps-v1.4.tex:1446
- paper statement: If~\eqref{eq:jumps} holds and \(N=rst\) with distinct primes \(r,s,t\), then \begin{align} r+s+t&=V:=p+\frac{q+1}{2},\\ rs+rt+st&=p^2+pq+\frac{q-1}{2},\\ rst&=p^2q+12. \end{align} In particular \(q\) is odd, and \(r,s,t\) are the roots of \(X^3-VX^2+\bigl(p^2+pq+(q-1)/2\bigr)X-(p^2q+12)=0\).
- Lean `P2qJumps.lem_e123`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → ↑r + ↑s + ↑t = ↑p + (↑q + 1) / 2 ∧ ↑r * ↑s + ↑r * ↑t + ↑s * ↑t = ↑p ^ 2 + ↑p * ↑q + (↑q - 1) / 2 ∧ Odd q` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rst_false`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of lem_e123, P2qJumps.rst_false is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: shape rst does not occur (rst_false); conclusion stated in Lean (prop:A-vacuous)

### `lem:qform` (lemma) at paper/p2q-jumps-v1.4.tex:1464
- paper statement: In the setting of Lemma~\ref{lem:e123}, if \(\rho\in\{r,s,t\}\) then \begin{equation} q=\frac{2\rho^3-2p\rho^2+2p^2\rho-\rho^2-\rho-24}{D(p,\rho)}, \end{equation} where \(D(p,\rho)=2p^2-2p\rho+\rho^2-\rho>0\) for all primes \(p,\rho\ge 5\).
- Lean `P2qJumps.lem_qform_C_Phi`: `∀ {p q r s t ρ : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → ρ = r ∨ ρ = s ∨ ρ = t → have D := 2 * ↑p ^ 2 - 2 * ↑p * ↑ρ + ↑ρ ^ 2 - ↑ρ; have C := (↑ρ - 3) * (↑ρ ^ 2 + 3 * ↑ρ + 8); have Φ := -↑ρ ^ 4 + (2 * ↑p + 1) * ↑ρ ^ 3 - (2 * ↑p ^ 3 + ↑p ^ 2 - 12) * ↑ρ + 2 * ↑p ^ 4 - ↑p ^ 2 - 24 * ↑p - 12; ↑q = ↑(2 * ↑ρ ^ 3 - 2 * ↑p * ↑ρ ^ 2 + 2 * ↑p ^ 2 * ↑ρ - ↑ρ ^ 2 - ↑ρ - 24) / ↑D ∧ ↑q - ↑ρ = ↑C / ↑D ∧ D ∣ C ∧ ↑(p ^ 2 * q + 12) - ↑ρ ^ 3 = ↑ρ * ↑Φ / ↑D ∧ (ρ ^ 3 ≤ p ^ 2 * q + 12 ↔ 0 ≤ Φ)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.D_pos`: `∀ {p ρ : ℤ}, 5 ≤ p → 5 ≤ ρ → 0 < 2 * p ^ 2 - 2 * p * ρ + ρ ^ 2 - ρ` axioms ['propext', 'Classical.choice', 'Quot.sound']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of lem_qform_C_Phi, D_pos is not pinned in the claim map (the report shows it; pin it after comparing)

### `lem:C` (lemma) at paper/p2q-jumps-v1.4.tex:1487
- paper statement: With the notation of Lemma~\ref{lem:qform}, \[ q-\rho=\frac{C(\rho)}{D(p,\rho)},\qquad C(\rho)=(\rho-3)(\rho^2+3\rho+8). \]
- Lean `P2qJumps.lem_qform_C_Phi`: `∀ {p q r s t ρ : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → ρ = r ∨ ρ = s ∨ ρ = t → have D := 2 * ↑p ^ 2 - 2 * ↑p * ↑ρ + ↑ρ ^ 2 - ↑ρ; have C := (↑ρ - 3) * (↑ρ ^ 2 + 3 * ↑ρ + 8); have Φ := -↑ρ ^ 4 + (2 * ↑p + 1) * ↑ρ ^ 3 - (2 * ↑p ^ 3 + ↑p ^ 2 - 12) * ↑ρ + 2 * ↑p ^ 4 - ↑p ^ 2 - 24 * ↑p - 12; ↑q = ↑(2 * ↑ρ ^ 3 - 2 * ↑p * ↑ρ ^ 2 + 2 * ↑p ^ 2 * ↑ρ - ↑ρ ^ 2 - ↑ρ - 24) / ↑D ∧ ↑q - ↑ρ = ↑C / ↑D ∧ D ∣ C ∧ ↑(p ^ 2 * q + 12) - ↑ρ ^ 3 = ↑ρ * ↑Φ / ↑D ∧ (ρ ^ 3 ≤ p ^ 2 * q + 12 ↔ 0 ≤ Φ)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.C_identity`: `∀ (p ρ : ℤ), 2 * ρ ^ 3 - 2 * p * ρ ^ 2 + 2 * p ^ 2 * ρ - ρ ^ 2 - ρ - 24 - ρ * (2 * p ^ 2 - 2 * p * ρ + ρ ^ 2 - ρ) = (ρ - 3) * (ρ ^ 2 + 3 * ρ + 8)` axioms ['propext', 'Quot.sound']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of lem_qform_C_Phi, C_identity is not pinned in the claim map (the report shows it; pin it after comparing)

### `lem:Phi` (lemma) at paper/p2q-jumps-v1.4.tex:1504
- paper statement: Write \[ \Phi(p,\rho)=-\rho^4+(2p+1)\rho^3-(2p^3+p^2-12)\rho+2p^4-p^2-24p-12. \] Then \(N-\rho^3=\rho\,\Phi(p,\rho)/D(p,\rho)\). Consequently \(\rho^3\le N\) if and only if \(\Phi(p,\rho)\ge 0\). Moreover \(\Phi(p,\rho)<0\) whenever \(p\ge 5\) and \(\rho\ge 2p\).
- Lean `P2qJumps.lem_qform_C_Phi`: `∀ {p q r s t ρ : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → ρ = r ∨ ρ = s ∨ ρ = t → have D := 2 * ↑p ^ 2 - 2 * ↑p * ↑ρ + ↑ρ ^ 2 - ↑ρ; have C := (↑ρ - 3) * (↑ρ ^ 2 + 3 * ↑ρ + 8); have Φ := -↑ρ ^ 4 + (2 * ↑p + 1) * ↑ρ ^ 3 - (2 * ↑p ^ 3 + ↑p ^ 2 - 12) * ↑ρ + 2 * ↑p ^ 4 - ↑p ^ 2 - 24 * ↑p - 12; ↑q = ↑(2 * ↑ρ ^ 3 - 2 * ↑p * ↑ρ ^ 2 + 2 * ↑p ^ 2 * ↑ρ - ↑ρ ^ 2 - ↑ρ - 24) / ↑D ∧ ↑q - ↑ρ = ↑C / ↑D ∧ D ∣ C ∧ ↑(p ^ 2 * q + 12) - ↑ρ ^ 3 = ↑ρ * ↑Φ / ↑D ∧ (ρ ^ 3 ≤ p ^ 2 * q + 12 ↔ 0 ≤ Φ)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.Phi_neg`: `∀ {p ρ : ℤ}, 5 ≤ p → 2 * p ≤ ρ → -ρ ^ 4 + (2 * p + 1) * ρ ^ 3 - (2 * p ^ 3 + p ^ 2 - 12) * ρ + 2 * p ^ 4 - p ^ 2 - 24 * p - 12 < 0` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of lem_qform_C_Phi, Phi_neg is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:balanced` (proposition) at paper/p2q-jumps-v1.4.tex:1523
- paper statement: If~\eqref{eq:jumps} holds and \(N=rst\), then \(\min(r,s,t)<2p\). In particular \(N\) cannot be a product of three primes each at least \(2p\).
- Lean `P2qJumps.prop_balanced`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ∀ {r s t : ℕ}, Nat.Prime r → Nat.Prime s → Nat.Prime t → r ≠ s → r ≠ t → s ≠ t → p ^ 2 * q + 12 = r * s * t → Min.min r (Min.min s t) < 2 * p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rst_balanced`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → r < 2 * p ∨ s < 2 * p ∨ t < 2 * p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theorem_closed`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → 5 ≤ p ∧ 5 ≤ q ∧ Odd (p ^ 2 * q + 12) ∧ (p ^ 2 * q + 12).Coprime (6 * p * q) ∧ ¬IsSquare (p ^ 2 * q + 12) ∧ ¬Nat.Prime (p ^ 2 * q + 12) ∧ (∀ (r k : ℕ), Nat.Prime r → 2 ≤ k → p ^ 2 * q + 12 ≠ r ^ k) ∧ (∀ (r s : ℕ), Nat.Prime r → Nat.Prime s → r ≠ s → p ^ 2 * q + 12 ≠ r * s) ∧ (∀ (r s : ℕ), Nat.Prime r → Nat.Prime s → r ≠ s → p ^ 2 * q + 12 ≠ r ^ 2 * s ∧ p ^ 2 * q + 12 ≠ r * s ^ 2) ∧ (∀ (r s t : ℕ), Nat.Prime r → Nat.Prime s → Nat.Prime t → r ≠ s → r ≠ t → s ≠ t → 2 * p ≤ r → 2 * p ≤ s → 2 * p ≤ t → p ^ 2 * q + 12 ≠ r * s * t) ∧ (∀ (r s t : ℕ), Nat.Prime r → Nat.Prime s → Nat.Prime t → r ≠ s → r ≠ t → s ≠ t → p - 2 ∈ ` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of prop_balanced, rst_balanced, theorem_closed is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:pm2` (proposition) at paper/p2q-jumps-v1.4.tex:1532
- paper statement: If~\eqref{eq:jumps} holds and \(N=rst\), then none of \(r,s,t\) equals \(p-2\).
- Lean `P2qJumps.prop_pm2`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ∀ {r s t : ℕ}, Nat.Prime r → Nat.Prime s → Nat.Prime t → r ≠ s → r ≠ t → s ≠ t → p ^ 2 * q + 12 = r * s * t → r ≠ p - 2 ∧ s ≠ p - 2 ∧ t ≠ p - 2` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rst_off`: `∀ {p q r s t ρ : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → ρ = r ∨ ρ = s ∨ ρ = t → ∀ (d : ℤ), d = 2 ∨ d = 4 ∨ d = 6 ∨ d = 8 → ↑ρ ≠ ↑p + d ∧ ↑ρ ≠ ↑p - d` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of prop_pm2, rst_off is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:r3sint` (theorem) at paper/p2q-jumps-v1.4.tex:1556
- title: Integrality criterion for \(r^3s\)
- paper statement: [Integrality criterion for \(r^3s\)] Assume the hypotheses of Theorem~\ref{thm:closed} and \(N=r^3s\). Write \(\lambda=(r^4-r^3+12)/p\) and \[ m=\frac{\lambda+p-p^2}{r^2(r-p)} \] as in Theorem~\ref{thm:rigid}(b). If \(m\) is an integer, then \[ r^2\mid(p^3-p^2-12). \] In particular there is no solution with \(r\in\{p-4,p-2,p+2,p+4\}\).
- Lean `P2qJumps.r3s_statements`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 3 * s → r ^ 2 ∣ p + q - 1 ∧ (∀ (m : ℕ), p + q - 1 = r ^ 2 * m → 1 ≤ m ∧ ↑s = ↑p * ↑m - ↑r + 1 ∧ ↑q = ↑r ^ 2 * ↑m - ↑p + 1 ∧ ↑p * ↑m * ↑r ^ 2 * (↑r - ↑p) = ↑r ^ 3 * (↑r - 1) - ↑p ^ 2 * (↑p - 1) + 12) ∧ ↑p ∣ ↑r ^ 4 - ↑r ^ 3 + 12 ∧ ↑r ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ ↑r ^ 2 ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ p < r ∧ r ^ 2 < p ^ 3 ∧ ↑r ≠ ↑p - 4 ∧ ↑r ≠ ↑p - 2 ∧ ↑r ≠ ↑p + 2 ∧ ↑r ≠ ↑p + 4` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.r3s_empty`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r ^ 3 * s` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of r3s_statements, P2qJumps.r3s_empty is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: Lean needs no integrality hypothesis; r3s does not occur

### `thm:four` (theorem) at paper/p2q-jumps-v1.4.tex:1628
- title: Four-prime rigidity
- paper statement: [Four-prime rigidity] Assume the hypotheses of Theorem~\ref{thm:closed} and suppose \(N\) is squarefree with four distinct prime factors. Write \(N=rstu\). Then: \begin{enumerate} \item \(\TT(N)=2(e_2+1)\), so \[ e_2=rs+rt+ru+st+su+tu=p+\frac{q-1}{2}. \] AM--GM gives \(e_2\ge 6\sqrt{N}\). Consequently there is no solution with \(q=O(p)\). Comparable-factor quadruples are compatible with this bound only if \(q\asymp 144p^2\). \item For any two of the prime factors, say \(r\) and \(s\), write \(\sigma=t+u\) and \(\pi=tu\). Then \[ \sigma=\frac{N_{\sigma}(p,r,s)}{D_{\sigma}(p,r,s)}, \] where \begin{align*} N_{\sigma}&=-(2p^4-2p^3(r+s)+2p^2rs(r+s)+p^2(rs-r-s+1)\\ &\qquad-2prs(rs)-24p-rs(rs-r-s)+
- Lean `P2qJumps.four_statements`: `∀ {p q r s t u : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → Nat.Prime u → p ≠ q → r ≠ s → r ≠ t → r ≠ u → s ≠ t → s ≠ u → t ≠ u → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t * u → ↑(r * s + r * t + r * u + s * t + s * u + t * u) = ↑p + (↑q - 1) / 2 ∧ 6 * √↑(p ^ 2 * q + 12) ≤ ↑(r * s + r * t + r * u + s * t + s * u + t * u) ∧ ¬(r = 5 ∧ s = 7)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.four_false`: `∀ {p q r s t u : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → Nat.Prime u → p ≠ q → r ≠ s → r ≠ t → r ≠ u → s ≠ t → s ≠ u → t ≠ u → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t * u → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.four_vacuous`: `∀ {p q r s t u : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → Nat.Prime u → p ≠ q → r ≠ s → r ≠ t → r ≠ u → s ≠ t → s ≠ u → t ≠ u → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t * u → ∀ (P : Prop), P` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of four_statements, four_false, four_vacuous is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: squarefree omega=4 does not occur (four_false); the conclusions are stated in Lean

### `thm:rst-off` (theorem) at paper/p2q-jumps-v1.4.tex:1715
- title: Nearby triple factors
- paper statement: [Nearby triple factors] If~\eqref{eq:jumps} holds and \(N=rst\), then none of \(r,s,t\) equals \(p\pm 2\), \(p\pm 4\), \(p\pm 6\), or \(p\pm 8\).
- Lean `P2qJumps.rst_off`: `∀ {p q r s t ρ : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → ρ = r ∨ ρ = s ∨ ρ = t → ∀ (d : ℤ), d = 2 ∨ d = 4 ∨ d = 6 ∨ d = 8 → ↑ρ ≠ ↑p + d ∧ ↑ρ ≠ ↑p - d` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of rst_off is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:rst-far` (theorem) at paper/p2q-jumps-v1.4.tex:1734
- title: Far triples
- paper statement: [Far triples] Assume~\eqref{eq:jumps} and \(N=rst\) with distinct primes \(r,s,t\ge 5\). Write \(\rho\) for the least prime factor of \(N\) and \(k=\rho-p\). Then \(5-p\le k<p\), \(k\neq 0\), and the complementary discriminant is \[ \Delta=\frac{N(p,k)}{\bigl(p^2-p+k(k-1)\bigr)^2}, \] where \begin{align*} N(p,k)&= -7p^6-6kp^5-11k^2p^4-4k^3p^3-4k^4p^2\\ &\quad+4k^4p+k^4+14k^3p^2-4k^3p-50k^3+22k^2p^3-6k^2p^2-2k^2p+73k^2\\ &\quad+20kp^4-12kp^3-76kp^2+2kp-24k+12p^5-2p^4+20p^3+p^2-24p+144. \end{align*} The polynomial \(N(p,k)\) is strictly negative for every prime \(p\ge 5\) and every integer \(k\) in \([5-p,p-1]\setminus\{0\}\). Hence \(\Delta<0\), and no such triple exists.
- Lean `P2qJumps.rst_far`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → r < s ∧ r < t → have k := ↑r - ↑p; 5 - ↑p ≤ k ∧ k < ↑p ∧ k ≠ 0 ∧ (↑s - ↑t) ^ 2 = ↑(P2qJumps.Nfar (↑p) k) / (↑p ^ 2 - ↑p + ↑k * (↑k - 1)) ^ 2 ∧ False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.Nfar_neg`: `∀ {p k : ℤ}, 5 ≤ p → 5 - p ≤ k → k ≤ p - 1 → k ≠ 0 → P2qJumps.Nfar p k < 0` axioms ['propext', 'Classical.choice', 'Quot.sound']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of rst_far, Nfar_neg is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: Nfar is the paper polynomial term by term

### `thm:r2st-off` (theorem) at paper/p2q-jumps-v1.4.tex:1782
- title: Nearby square factors
- paper statement: [Nearby square factors] If~\eqref{eq:jumps} holds and \(N=r^2st\), then \(r\notin\{p-6,p-4,p-2,p+2,p+6,p+8\}\).
- Lean `P2qJumps.r2st_statements`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 2 * s * t → ↑s + ↑t = -(↑p ^ 3 - ↑p ^ 2 * ↑r - ↑p ^ 2 + 2 * ↑p * ↑r ^ 3 + ↑p * ↑r ^ 2 - 2 * ↑p * ↑r + ↑r ^ 3 - ↑r ^ 2 - 12) / (↑r * (↑p * ↑r + 2 * ↑p - ↑r ^ 2 + ↑r)) ∧ ↑s * ↑t = (2 * ↑p ^ 4 * ↑r + ↑p ^ 4 - 2 * ↑p ^ 3 * ↑r ^ 2 - ↑p ^ 3 + 2 * ↑p ^ 2 * ↑r ^ 4 - ↑p ^ 2 * ↑r ^ 2 - ↑p ^ 2 * ↑r - 24 * ↑p * ↑r - 12 * ↑p + 12 * ↑r ^ 2 - 12 * ↑r) / (↑r * (↑p - ↑r) * (↑p * ↑r + 2 * ↑p - ↑r ^ 2 + ↑r)) ∧ ↑q = (2 * ↑p ^ 2 * ↑r ^ 2 + ↑p ^ 2 * ↑r - 2 * ↑p * ↑r ^ 3 - ↑p * ↑r + 2 * ↑r ^ 5 - ↑r ^ 3 - ↑r ^ 2 - 12 * ↑r - 24) / ((↑p - ↑r) * (↑p ` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of r2st_statements is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:rp4` (theorem) at paper/p2q-jumps-v1.4.tex:1809
- title: The line \(r=p+4\)
- paper statement: [The line \(r=p+4\)] If~\eqref{eq:jumps} holds and \(N=r^2st\) with \(r=p+4\), then \(p\not\equiv 1,3,9,11\pmod{16}\).
- Lean `P2qJumps.r2st_statements`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 2 * s * t → ↑s + ↑t = -(↑p ^ 3 - ↑p ^ 2 * ↑r - ↑p ^ 2 + 2 * ↑p * ↑r ^ 3 + ↑p * ↑r ^ 2 - 2 * ↑p * ↑r + ↑r ^ 3 - ↑r ^ 2 - 12) / (↑r * (↑p * ↑r + 2 * ↑p - ↑r ^ 2 + ↑r)) ∧ ↑s * ↑t = (2 * ↑p ^ 4 * ↑r + ↑p ^ 4 - 2 * ↑p ^ 3 * ↑r ^ 2 - ↑p ^ 3 + 2 * ↑p ^ 2 * ↑r ^ 4 - ↑p ^ 2 * ↑r ^ 2 - ↑p ^ 2 * ↑r - 24 * ↑p * ↑r - 12 * ↑p + 12 * ↑r ^ 2 - 12 * ↑r) / (↑r * (↑p - ↑r) * (↑p * ↑r + 2 * ↑p - ↑r ^ 2 + ↑r)) ∧ ↑q = (2 * ↑p ^ 2 * ↑r ^ 2 + ↑p ^ 2 * ↑r - 2 * ↑p * ↑r ^ 3 - ↑p * ↑r + 2 * ↑r ^ 5 - ↑r ^ 3 - ↑r ^ 2 - 12 * ↑r - 24) / ((↑p - ↑r) * (↑p ` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of r2st_statements is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:r3s-plarge` (theorem) at paper/p2q-jumps-v1.4.tex:1835
- title: No cube-times-prime with \(p>r\)
- paper statement: [No cube-times-prime with \(p>r\)] If~\eqref{eq:jumps} holds and \(N=r^3s\), then \(p<r\).
- Lean `P2qJumps.r3s_statements`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 3 * s → r ^ 2 ∣ p + q - 1 ∧ (∀ (m : ℕ), p + q - 1 = r ^ 2 * m → 1 ≤ m ∧ ↑s = ↑p * ↑m - ↑r + 1 ∧ ↑q = ↑r ^ 2 * ↑m - ↑p + 1 ∧ ↑p * ↑m * ↑r ^ 2 * (↑r - ↑p) = ↑r ^ 3 * (↑r - 1) - ↑p ^ 2 * (↑p - 1) + 12) ∧ ↑p ∣ ↑r ^ 4 - ↑r ^ 3 + 12 ∧ ↑r ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ ↑r ^ 2 ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ p < r ∧ r ^ 2 < p ^ 3 ∧ ↑r ≠ ↑p - 4 ∧ ↑r ≠ ↑p - 2 ∧ ↑r ≠ ↑p + 2 ∧ ↑r ≠ ↑p + 4` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of r3s_statements is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:r3s-strip` (theorem) at paper/p2q-jumps-v1.4.tex:1862
- title: Cube-times-prime strip
- paper statement: [Cube-times-prime strip] If~\eqref{eq:jumps} holds and \(N=r^3s\) with \(p<r\), then \[ p<r<p^{3/2}\qquad\text{and}\qquad r^2\mid(p^3-p^2-12). \] In particular, for each prime \(p\ge 5\) only finitely many primes \(r\) can occur, and each must be a prime whose square divides the single integer \(p^3-p^2-12\).
- Lean `P2qJumps.r3s_statements`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r ^ 3 * s → r ^ 2 ∣ p + q - 1 ∧ (∀ (m : ℕ), p + q - 1 = r ^ 2 * m → 1 ≤ m ∧ ↑s = ↑p * ↑m - ↑r + 1 ∧ ↑q = ↑r ^ 2 * ↑m - ↑p + 1 ∧ ↑p * ↑m * ↑r ^ 2 * (↑r - ↑p) = ↑r ^ 3 * (↑r - 1) - ↑p ^ 2 * (↑p - 1) + 12) ∧ ↑p ∣ ↑r ^ 4 - ↑r ^ 3 + 12 ∧ ↑r ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ ↑r ^ 2 ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ p < r ∧ r ^ 2 < p ^ 3 ∧ ↑r ≠ ↑p - 4 ∧ ↑r ≠ ↑p - 2 ∧ ↑r ≠ ↑p + 2 ∧ ↑r ≠ ↑p + 4` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of r3s_statements is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:R1` (theorem) at paper/p2q-jumps-v1.4.tex:1938
- title: Unbalanced triples are empty
- paper statement: [Unbalanced triples are empty] If~\eqref{eq:jumps} holds and \(n=p^2q\), then \(N\) is not a product of three distinct primes.
- Lean `P2qJumps.theorem28_holds`: `P2qJumps.Theorem28` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rst_false`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of theorem28_holds, P2qJumps.rst_false is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: Theorem28 = no rst solution of the jumps

### `hyp:R1` (hypothesis) at paper/p2q-jumps-v1.4.tex:2012
- title: R1
- paper statement: [R1] \itshape (Discharged by Theorem~\ref{thm:R1}.) There are no primes \(p,\rho\ge 5\) for which \(D(p,\rho)\) divides \(C(\rho)\), the resulting \(q\) in~\eqref{eq:qCD} is a new prime, and, with \(V=p+(q+1)/2\) as in Lemma~\ref{lem:e123} and \(N=p^2q+12\), \(X^2-(V-\rho)X+N/\rho\) splits into two further new primes.
- Lean `P2qJumps.hypR1_holds`: `∀ {p q ρ s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime ρ → Nat.Prime s → Nat.Prime t → p ≠ q → ρ ≠ s → ρ ≠ t → s ≠ t → (↑q - ↑ρ) * (2 * ↑p ^ 2 - 2 * ↑p * ↑ρ + ↑ρ ^ 2 - ↑ρ) = (↑ρ - 3) * (↑ρ ^ 2 + 3 * ↑ρ + 8) → 2 * (↑s + ↑t) = 2 * ↑p + ↑q + 1 - 2 * ↑ρ → ↑ρ * (↑s * ↑t) = ↑p ^ 2 * ↑q + 12 → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.hypR1_data_gives_jumps`: `∀ {p q ρ s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime ρ → Nat.Prime s → Nat.Prime t → p ≠ q → ρ ≠ s → ρ ≠ t → s ≠ t → (↑q - ↑ρ) * (2 * ↑p ^ 2 - 2 * ↑p * ↑ρ + ↑ρ ^ 2 - ↑ρ) = (↑ρ - 3) * (↑ρ ^ 2 + 3 * ↑ρ + 8) → 2 * (↑s + ↑t) = 2 * ↑p + ↑q + 1 - 2 * ↑ρ → ↑ρ * (↑s * ↑t) = ↑p ^ 2 * ↑q + 12 → p ^ 2 * q + 12 = ρ * s * t ∧ P2qJumps.Jumps (p ^ 2 * q)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.hypR1_holds, P2qJumps.hypR1_data_gives_jumps is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: V = p+(q+1)/2, N = p^2q+12; (q-rho)D = C, 2(s+t) = 2p+q+1-2rho, rho st = N; Lean needs no p,rho >= 5 and no newness beyond pairwise distinct primes; hypR1_data_gives_jumps gives an rst solution, rst_false refutes it

### `lem:L1` (lemma) at paper/p2q-jumps-v1.4.tex:2077
- title: M\"obius form of \(\delta\); L1
- paper statement: [M\"obius form of \(\delta\); L1] For every integer \(x>1\), \[ \delta(x)=\sum_{\substack{e\mid x\\ e>1}}(1+\mu(e))\,\frac{x}{e}. \] Every summand is nonnegative.
- Lean `P2qJumps.lemmaL1`: `∀ {x : ℕ}, 1 < x → P2qExtensions.delta x = ∑ e ∈ x.divisors.erase 1, (1 + ArithmeticFunction.moebius e) * ↑(x / e) ∧ ∀ e ∈ x.divisors.erase 1, 0 ≤ (1 + ArithmeticFunction.moebius e) * ↑(x / e)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qExtensions.lemmaL1`: `∀ (N : ℕ), 0 < N → P2qExtensions.delta N = ∑ x ∈ N.divisorsAntidiagonal.erase (1, N), (1 + ArithmeticFunction.moebius x.1) * ↑x.2` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.lemmaL1, P2qExtensions.lemmaL1 is not pinned in the claim map (the report shows it; pin it after comparing)

### `lem:L2` (lemma) at paper/p2q-jumps-v1.4.tex:2090
- title: Radical scaling; L2
- paper statement: [Radical scaling; L2] If \(N=KU\) with \(U=\mathrm{rad}(N)\), then \(\ph(N)=K\,\ph(U)\) and \(A(N)=K\,A(U)\).
- Lean `P2qJumps.radical_scaling`: `∀ (N : ℕ), N.totient = N / P2qStructural.rad N * (P2qStructural.rad N).totient ∧ N - N.totient = N / P2qStructural.rad N * (P2qStructural.rad N - (P2qStructural.rad N).totient)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of radical_scaling is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: phi(N)=K phi(U), A(N)=K A(U)

### `lem:K` (lemma) at paper/p2q-jumps-v1.4.tex:2099
- title: Lemma~K
- paper statement: [Lemma~K] Assume~\eqref{eq:jumps} with \(n=p^2q\) and \(K>1\). Then \(p\nmid K\), \(p\) divides \(A(U)\), and writing \(A(U)=pm\) one has \(p+q-1=Km\) and \[ K\,(p^2m-U)=L(p). \] In particular \(K\mid L(p)\). Consequently every repeated prime \(r\) of \(N\) satisfies \(r^{e_r-1}\mid L(p)\).
- Lean `P2qJumps.lemmaK_param`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ∃ m, 1 ≤ m ∧ ↑(P2qStructural.rad (p ^ 2 * q + 12)) - ↑(P2qExclusions.Pm1 (p ^ 2 * q + 12)) = ↑p * m ∧ ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) * m = ↑p + ↑q - 1 ∧ ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) * (↑p ^ 2 * m - ↑(P2qStructural.rad (p ^ 2 * q + 12))) = P2qStructural.L ↑p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.lemmaK`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) ∣ ↑p ^ 3 - ↑p ^ 2 - 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.pow_dvd_K`: `∀ {N r e : ℕ}, N ≠ 0 → Nat.Prime r → r ^ (e + 1) ∣ N → r ^ e ∣ N / P2qStructural.rad N` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.p_not_dvd_K`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ¬p ∣ (p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.lemmaK_param, lemmaK, pow_dvd_K, P2qJumps.p_not_dvd_K is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: lemmaK_param is under the jumps alone

### `thm:B` (theorem) at paper/p2q-jumps-v1.4.tex:2116
- title: Theorem~B: powerful \(N\) impossible; kernel-checked in v1.4, Theorem~\ref{thm:A-B}
- paper statement: [Theorem~B: powerful \(N\) impossible; kernel-checked in v1.4, Theorem~\ref{thm:A-B}] If~\eqref{eq:jumps} holds with \(n=p^2q\), then \(N\) is not powerful with \(\omega(N)\ge 2\).
- Lean `P2qJumps.theoremB`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → (∀ ℓ ∈ (p ^ 2 * q + 12).primeFactors, ℓ ^ 2 ∣ p ^ 2 * q + 12) → 2 ≤ (p ^ 2 * q + 12).primeFactors.card → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.theoremB is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:A` (theorem) at paper/p2q-jumps-v1.4.tex:2133
- title: Theorem~A: mixed powers \(r^as\); kernel-checked in v1.4, Theorem~\ref{thm:A-ras}
- paper statement: [Theorem~A: mixed powers \(r^as\); kernel-checked in v1.4, Theorem~\ref{thm:A-ras}] If~\eqref{eq:jumps} holds with \(n=p^2q\), then \(N\) is not of the form \(r^as\) with distinct primes \(r,s\) and an integer \(a\ge 2\). (The form \(rs^a\) is identical after renaming.)
- Lean `P2qJumps.N_ne_ras`: `∀ {p q r s a : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → 2 ≤ a → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r ^ a * s` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.N_ne_ras is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:C` (proposition) at paper/p2q-jumps-v1.4.tex:2166
- title: Finite per \(p\) for \(1\le j\le 2\); Proposition~C
- paper statement: [Finite per \(p\) for \(1\le j\le 2\); Proposition~C] Fix a prime \(p\ge 5\). Under~\eqref{eq:jumps} with \(R\neq\emptyset\) and \(j\in\{1,2\}\), every candidate arises from a divisor \(K\mid L(p)\) with \(K>1\) and \(\gcd(K,6p)=1\). The resulting linear systems in the remaining unknowns are nonsingular whenever they admit an integer solution, and for each such \(K\) there are only finitely many rational candidates. An independently reproduced exact enumeration finds no solution for any prime \(5\le p<10^6\). \DATAHTWO
- Lean `P2qJumps.propC_K`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → (∃ r, Nat.Prime r ∧ r ^ 2 ∣ p ^ 2 * q + 12) → 1 < (p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12) ∧ ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ ((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)).Coprime (6 * p)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.propC_j1`: `∀ {p q M s : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime s → M.Coprime s → p ^ 2 * q + 12 = M * s → (↑M * ↑s - ↑p ^ 2 * ↑q = 12 ∧ ↑M.totient * ↑s - ↑p * (↑p - 1) * ↑q = ↑M.totient - ↑p * (↑p - 1) + 12 ∧ ↑((ArithmeticFunction.sigma 1) M) * ↑s - (↑p ^ 2 + ↑p + 1) * ↑q = ↑p ^ 2 + ↑p + 1 + 12 - ↑((ArithmeticFunction.sigma 1) M)) ∧ ↑p ^ 2 * ↑M.totient - ↑p * (↑p - 1) * ↑M ≠ 0 ∧ ∀ (x y : ℚ), ↑M * x - ↑p ^ 2 * y = 12 → ↑M.totient * x - ↑p * (↑p - 1) * y = ↑M.totient - ↑p * (↑p - 1) + 12 → x = ↑s ∧ y = ↑q` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.propC_j2`: `∀ {p q M s t : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime s → Nat.Prime t → s ≠ t → M.Coprime (s * t) → p ^ 2 * q + 12 = M * s * t → (↑M * (↑s * ↑t) - ↑p ^ 2 * ↑q = 12 ∧ ↑M.totient * (↑s * ↑t) - ↑M.totient * (↑s + ↑t) - ↑p * (↑p - 1) * ↑q = 12 - ↑p * (↑p - 1) - ↑M.totient ∧ ↑((ArithmeticFunction.sigma 1) M) * (↑s * ↑t) + ↑((ArithmeticFunction.sigma 1) M) * (↑s + ↑t) - (↑p ^ 2 + ↑p + 1) * ↑q = ↑p ^ 2 + ↑p + 1 + 12 - ↑((ArithmeticFunction.sigma 1) M)) ∧ ↑M * (↑p * (↑p - 1) * ↑((ArithmeticFunction.sigma 1) M) + (↑p ^ 2 + ↑p + 1) * ↑M.totient) - 2 * ↑p ^ 2 * ↑M.totient * ↑((ArithmeticFunction.sigma 1) M) ≠ 0 ∧ ∀ (x S P : ℚ), ↑M * P - ↑p ^ 2 * x = 12 → ↑M.totie` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.propC_p_lt_1e6`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → p < 10 ^ 6 → ¬((P2qJumps.repPrimes (p ^ 2 * q + 12)).Nonempty ∧ (P2qJumps.simpleCount (p ^ 2 * q + 12) = 1 ∨ P2qJumps.simpleCount (p ^ 2 * q + 12) = 2))` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.propC_K, P2qJumps.propC_j1, P2qJumps.propC_j2, P2qJumps.propC_p_lt_1e6 is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: the enumeration clause p < 10^6 is propC_p_lt_1e6 (kernel-checked since PR #11)

### `lem:Q` (lemma) at paper/p2q-jumps-v1.4.tex:2178
- title: Lemma~Q
- paper statement: [Lemma~Q] Under~\eqref{eq:jumps}, writing \(Q(m)=m^2-\ph(m)\sig(m)\), \[ Q(N)=p^4+pq^2-p-12(2p+q+1)>0. \] For every \(m=\prod r_i^{e_i}\) one has \(Q(m)/m^2=1-\prod(1-r_i^{-e_i-1})\).
- Lean `P2qJumps.lemmaQ_formula`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → P2qExtensions.Qinv (p ^ 2 * q + 12) = ↑p ^ 4 + ↑p * ↑q ^ 2 - ↑p - 12 * (2 * ↑p + ↑q + 1) ∧ 0 < P2qExtensions.Qinv (p ^ 2 * q + 12)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qExtensions.sigma_mul_totient_prod`: `∀ (N : ℕ), N ≠ 0 → ↑((ArithmeticFunction.sigma 1) N * N.totient) = ∏ ℓ ∈ N.primeFactors, ↑ℓ ^ (N.factorization ℓ - 1) * (↑ℓ ^ (N.factorization ℓ + 1) - 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.lemmaQ_ratio`: `∀ (m : ℕ), m ≠ 0 → (↑m ^ 2 - ↑m.totient * ↑((ArithmeticFunction.sigma 1) m)) / ↑m ^ 2 = 1 - ∏ ℓ ∈ m.primeFactors, (1 - (↑ℓ ^ (m.factorization ℓ + 1))⁻¹)` axioms ['propext', 'Classical.choice', 'Quot.sound']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of lemmaQ_formula, P2qExtensions.sigma_mul_totient_prod, P2qJumps.lemmaQ_ratio is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: Q(m)/m^2 = 1 - prod(1-r^(-e-1)) is lemmaQ_ratio

### `thm:D` (theorem) at paper/p2q-jumps-v1.4.tex:2191
- title: Theorem~D
- paper statement: [Theorem~D] Suppose~\eqref{eq:jumps} holds and \(N\) is squarefree with \(k=\omega(N)\ge 4\). Then \[ q\ge p^2(k^2-k-1)^2\ge 121p^2,\qquad k\ge p. \] In particular the case \(k=4\) is impossible.
- Lean `P2qJumps.theoremD`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Squarefree (p ^ 2 * q + 12) → 4 ≤ (p ^ 2 * q + 12).primeFactors.card → p ^ 2 * ((p ^ 2 * q + 12).primeFactors.card ^ 2 - (p ^ 2 * q + 12).primeFactors.card - 1) ^ 2 ≤ q ∧ 121 * p ^ 2 ≤ p ^ 2 * ((p ^ 2 * q + 12).primeFactors.card ^ 2 - (p ^ 2 * q + 12).primeFactors.card - 1) ^ 2 ∧ p ≤ (p ^ 2 * q + 12).primeFactors.card` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremD_four`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Squarefree (p ^ 2 * q + 12) → (p ^ 2 * q + 12).primeFactors.card = 4 → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.theoremD, P2qJumps.theoremD_four is not pinned in the claim map (the report shows it; pin it after comparing)

### `thm:E` (theorem) at paper/p2q-jumps-v1.4.tex:2219
- title: Theorem~E; kernel-checked in v1.4, Theorem~\ref{thm:A-E}
- paper statement: [Theorem~E; kernel-checked in v1.4, Theorem~\ref{thm:A-E}] Assume~\eqref{eq:jumps} with \(n=p^2q\). Write \(\delta=\delta(N)=q+2p+1\). \begin{enumerate} \item Every prime of \(N\) has exponent at most~3. \item If \(r_1\ne r_2\) lie in \(R\) and \(N\) has a prime factor \(t\notin\{r_1,r_2\}\) (for instance if \(j\ge 1\)), then \(q>5p^2-4p-3\). \item \(|R|\le 2\). \item If \(j\ge 1\) and \(R=\{r_1,r_2\}\), then both exponents equal~2, \(r_1r_2\mid L(p)\), and each \(r_i\) satisfies \(r_i^2\ge N/\delta>\sqrt{L(p)}\). \item Any prime of exponent~3 satisfies \(r^2\mid L(p)\) (hence \(r<p^{3/2}\)); after excluding \(j=0\) via Theorems~\ref{thm:closed} and~\ref{thm:B}, this occurs only for \(|R|=1\
- Lean `P2qJumps.theoremE_i`: `∀ {p q r : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r → ¬r ^ 4 ∣ p ^ 2 * q + 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_iv_sqrt`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → 5 * ↑p ^ 2 - 4 * ↑p - 3 < ↑q → √(↑p ^ 3 - ↑p ^ 2 - 12) < ↑(p ^ 2 * q + 12) / (↑q + 2 * ↑p + 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_shapes`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → (∃ r, Nat.Prime r ∧ r ^ 2 ∣ p ^ 2 * q + 12) → (∃ r V, Nat.Prime r ∧ Squarefree V ∧ r.Coprime V ∧ 2 ≤ V.primeFactors.card ∧ (p ^ 2 * q + 12 = r ^ 2 * V ∨ p ^ 2 * q + 12 = r ^ 3 * V)) ∨ ∃ r₁ r₂ V, Nat.Prime r₁ ∧ Nat.Prime r₂ ∧ r₁ ≠ r₂ ∧ Squarefree V ∧ (r₁ * r₂).Coprime V ∧ 1 ≤ V.primeFactors.card ∧ p ^ 2 * q + 12 = r₁ ^ 2 * r₂ ^ 2 * V ∧ ↑(r₁ * r₂) ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ 5 * ↑p ^ 2 - 4 * ↑p - 3 < ↑q` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_v_lt`: `∀ {p q r : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r → r ^ 3 ∣ p ^ 2 * q + 12 → r ^ 2 < p ^ 3` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_i`: `∀ {p q r : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r → ¬r ^ 4 ∣ p ^ 2 * q + 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_ii`: `∀ {p q r₁ r₂ t : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r₁ → Nat.Prime r₂ → Nat.Prime t → r₁ ≠ r₂ → t ≠ r₁ → t ≠ r₂ → r₁ ^ 2 ∣ p ^ 2 * q + 12 → r₂ ^ 2 ∣ p ^ 2 * q + 12 → t ∣ p ^ 2 * q + 12 → 5 * ↑p ^ 2 - 4 * ↑p - 3 < ↑q` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_iii`: `∀ {p q a b c : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime a → Nat.Prime b → Nat.Prime c → a ≠ b → a ≠ c → b ≠ c → a ^ 2 ∣ p ^ 2 * q + 12 → b ^ 2 ∣ p ^ 2 * q + 12 → c ^ 2 ∣ p ^ 2 * q + 12 → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_iv`: `∀ {p q r₁ r₂ t : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r₁ → Nat.Prime r₂ → Nat.Prime t → r₁ ≠ r₂ → t ≠ r₁ → t ≠ r₂ → r₁ ^ 3 ∣ p ^ 2 * q + 12 → r₂ ^ 2 ∣ p ^ 2 * q + 12 → t ∣ p ^ 2 * q + 12 → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_iv_dvd`: `∀ {p q r₁ r₂ : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r₁ → Nat.Prime r₂ → r₁ ≠ r₂ → r₁ ^ 2 ∣ p ^ 2 * q + 12 → r₂ ^ 2 ∣ p ^ 2 * q + 12 → ↑(r₁ * r₂) ∣ ↑p ^ 3 - ↑p ^ 2 - 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_iv_size`: `∀ {p q r : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r → r ^ 2 ∣ p ^ 2 * q + 12 → ↑(p ^ 2 * q + 12) ≤ ↑r ^ 2 * (↑q + 2 * ↑p + 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_iv_sqrt`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → 5 * ↑p ^ 2 - 4 * ↑p - 3 < ↑q → √(↑p ^ 3 - ↑p ^ 2 - 12) < ↑(p ^ 2 * q + 12) / (↑q + 2 * ↑p + 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_v`: `∀ {p q r : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r → r ^ 3 ∣ p ^ 2 * q + 12 → ↑r ^ 2 ∣ ↑p ^ 3 - ↑p ^ 2 - 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of theoremE_i, theoremE_iv_sqrt, theoremE_shapes, P2qJumps.theoremE_v_lt, P2qJumps.theoremE_i, P2qJumps.theoremE_ii, P2qJumps.theoremE_iii, P2qJumps.theoremE_iv, P2qJumps.theoremE_iv_dvd, P2qJumps.theoremE_iv_size, P2qJumps.theoremE_iv_sqrt, P2qJumps.theoremE_v is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: clause list as thm:A-E; r < p^(3/2) is theoremE_v_lt

### `lem:G` (lemma) at paper/p2q-jumps-v1.4.tex:2253
- title: Lemma~G
- paper statement: [Lemma~G] Under~\eqref{eq:jumps}, writing \(T(p)=p^4-13p-6\), \[ p(p-1)\sig(N)-(p^2+p+1)\ph(N)=2T(p). \] In particular \(\gcd(\ph(N),\sig(N))\mid 2T(p)\). Moreover \(T(p)>0\) for every prime \(p\ge 5\).
- Lean `P2qJumps.lemmaG`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ↑p * (↑p - 1) * ↑((ArithmeticFunction.sigma 1) (p ^ 2 * q + 12)) - (↑p ^ 2 + ↑p + 1) * ↑(p ^ 2 * q + 12).totient = 2 * P2qStructural.T ↑p ∧ ↑((p ^ 2 * q + 12).totient.gcd ((ArithmeticFunction.sigma 1) (p ^ 2 * q + 12))) ∣ 2 * P2qStructural.T ↑p ∧ 0 < P2qStructural.T ↑p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.lemmaG_gcd`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ↑((p ^ 2 * q + 12).totient.gcd ((ArithmeticFunction.sigma 1) (p ^ 2 * q + 12))) ∣ 2 * (↑p ^ 4 - 13 * ↑p - 6)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.T_pos`: `∀ {p : ℤ}, 5 ≤ p → 0 < p ^ 4 - 13 * p - 6` axioms ['propext', 'Classical.choice', 'Quot.sound']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.lemmaG, lemmaG_gcd, T_pos is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: T(p)=p^4-13p-6

### `thm:F` (theorem) at paper/p2q-jumps-v1.4.tex:2270
- title: Theorem~F
- paper statement: [Theorem~F] Assume~\eqref{eq:jumps}. Let \(o\) be the number of odd exponents in the prime factorization of \(N\). Then \(2^o\mid 2T(p)\), equivalently \(o\le 1+v_2(T(p))\). When \(o\ge 1\) one has \(2^{o-1}\mid T(p)\). For squarefree \(N\) one has \(o=\omega(N)=k\), so \(2^{k-1}\mid T(p)\).
- Lean `P2qJumps.theoremF`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → have N := p ^ 2 * q + 12; have o := P2qStructural.oddExpCount N; 2 ^ o ∣ 2 * P2qStructural.T ↑p ∧ (1 ≤ o → 2 ^ (o - 1) ∣ P2qStructural.T ↑p) ∧ (Squarefree N → o = N.primeFactors.card)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremF_v2`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → P2qStructural.oddExpCount (p ^ 2 * q + 12) ≤ 1 + padicValNat 2 (P2qStructural.T ↑p).toNat ∧ (2 ^ P2qStructural.oddExpCount (p ^ 2 * q + 12) ∣ 2 * P2qStructural.T ↑p ↔ P2qStructural.oddExpCount (p ^ 2 * q + 12) ≤ 1 + padicValNat 2 (P2qStructural.T ↑p).toNat)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of P2qJumps.theoremF, P2qJumps.theoremF_v2 is not pinned in the claim map (the report shows it; pin it after comparing)
- claim-map note: 'equivalently o <= 1 + v2(T(p))' is theoremF_v2

### `cor:F1` (corollary) at paper/p2q-jumps-v1.4.tex:2279
- title: Squarefree residual after D+F
- paper statement: [Squarefree residual after D+F] If~\eqref{eq:jumps} holds and \(N\) is squarefree with \(k=\omega(N)\ge 4\), then Theorems~\ref{thm:D} and~\ref{thm:F} force \(k\ge p\ge 5\) and \(k-1\le v_2(T(p))\). The only surviving possibility is \(p=7\) with \(v_2(T(7))=8\), hence \(7\le k\le 9\). Explicitly: \(T(5)=554\) (\(v_2=1\)); \(T(7)=2304\) (\(v_2=8\)); \(T(11)=14492\) (\(v_2=2\)); \(T(13)=28386\) (\(v_2=1\)); \(T(17)=83294\) (\(v_2=1\)); \(T(19)=130068\) (\(v_2=2\)); and for every integer \(m\ge 23\) one has \(2^{m-1}>m^4>T(m)\) by induction from \(2^{22}>23^4\).
- Lean `P2qJumps.corollaryF1`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Squarefree (p ^ 2 * q + 12) → 4 ≤ (p ^ 2 * q + 12).primeFactors.card → p = 7 ∧ 7 ≤ (p ^ 2 * q + 12).primeFactors.card ∧ (p ^ 2 * q + 12).primeFactors.card ≤ 9` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.T_explicit`: `P2qStructural.T 5 = 554 ∧ padicValNat 2 554 = 1 ∧ P2qStructural.T 7 = 2304 ∧ padicValNat 2 2304 = 8 ∧ P2qStructural.T 11 = 14492 ∧ padicValNat 2 14492 = 2 ∧ P2qStructural.T 13 = 28386 ∧ padicValNat 2 28386 = 1 ∧ P2qStructural.T 17 = 83294 ∧ padicValNat 2 83294 = 1 ∧ P2qStructural.T 19 = 130068 ∧ padicValNat 2 130068 = 2 ∧ 23 ^ 4 < 2 ^ 22` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `P2qJumps.T_values`: `5 ^ 4 - 13 * 5 - 6 = 554 ∧ 7 ^ 4 - 13 * 7 - 6 = 2304 ∧ 11 ^ 4 - 13 * 11 - 6 = 14492 ∧ 13 ^ 4 - 13 * 13 - 6 = 28386 ∧ 17 ^ 4 - 13 * 17 - 6 = 83294 ∧ 19 ^ 4 - 13 * 19 - 6 = 130068 ∧ padicValNat 2 554 = 1 ∧ padicValNat 2 2304 = 8 ∧ padicValNat 2 14492 = 2 ∧ padicValNat 2 28386 = 1 ∧ padicValNat 2 83294 = 1 ∧ padicValNat 2 130068 = 2` axioms ['propext', 'Classical.choice', 'Quot.sound']
- Lean `P2qJumps.F1_tail`: `∀ (m : ℕ), 23 ≤ m → ↑m ^ 4 - 13 * ↑m - 6 < ↑m ^ 4 ∧ m ^ 4 < 2 ^ (m - 1)` axioms ['propext', 'Classical.choice', 'Quot.sound']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of corollaryF1, T_explicit, T_values, F1_tail is not pinned in the claim map (the report shows it; pin it after comparing)

### `prop:implies-corrected` (proposition) at paper/p2q-jumps-v1.4.tex:2293
- title: Corrected residual equivalence
- paper statement: [Corrected residual equivalence] Conjecture~\ref{conj:vanish} holds if and only if H1, H2 and H3 all hold, where these quantify over distinct primes \(p,q\) with both jumps~\eqref{eq:jumps}: \begin{itemize} \item[\textbf{H1.}] There is no solution with \(N\) squarefree and \(\omega(N)\ge 4\). \item[\textbf{H2.}] There is no solution with \(R\neq\emptyset\), \(j\in\{1,2\}\), and \(N\) not of the form \(r^as\) (\(a\ge 2\)). By Proposition~\ref{prop:C}, the case \(p<10^6\) is empty \DATAHTWO. H2 for \(p\ge 10^6\) is not proved, in Lean or otherwise. \item[\textbf{H3.}] There is no solution with \(R\neq\emptyset\) and \(j\ge 3\). \end{itemize} H1 is established by Theorem~\ref{thm:H1-comp}, kern
- Lean `P2qJumps.prop_implies_corrected`: `P2qJumps.Conjecture3 ↔ P2qJumps.H1 ∧ P2qJumps.H2 ∧ P2qJumps.H3` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.implies_corrected_of_H1`: `P2qJumps.H1 → (P2qJumps.Conjecture3 ↔ P2qJumps.H2 ∧ P2qJumps.H3)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of prop_implies_corrected, implies_corrected_of_H1 is not pinned in the claim map (the report shows it; pin it after comparing)
- acknowledged status sentence at paper/p2q-jumps-v1.4.tex:2466 (reviewed, not hidden): ['remains open']: "The shape \(r^2s^2t\) lies in H2 of <SELF> and remains open" (reason: 'remains open' is said of the shape r^2s^2t (H2), not of this proposition, which is proved)

### `thm:H1-comp` (theorem) at paper/p2q-jumps-v1.4.tex:2308
- title: H1
- paper statement: [H1] Combining Theorems~\ref{thm:D} and~\ref{thm:F} (Corollary~\ref{cor:F1}) with the exact finite descent for \(p=7\) and \(k\in\{7,8,9\}\) yields: there is no solution of~\eqref{eq:jumps} with \(n=p^2q\) and \(N\) squarefree. Thus H1 holds. Since v1.4 this statement is kernel-checked in Lean (Theorem~\ref{thm:A-H1}, Section~\ref{sec:A-H1}); the written descent of Appendix~\ref{app:p7} is an external reproduction.
- Lean `P2qJumps.no_squarefree`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ¬Squarefree (p ^ 2 * q + 12)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.H1_holds`: `P2qJumps.H1` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of no_squarefree, H1_holds is not pinned in the claim map (the report shows it; pin it after comparing)
- acknowledged status sentence at paper/p2q-jumps-v1.4.tex:2030 (reviewed, not hidden): ['remain open']: "after <SELF> , only H2 and H3 remain open" (reason: the open status words refer to H2 and H3, not to H1 (prop:implies remark, line 2026); reviewed 2026-11-23 by Grok Bot)
- claim-map note: statement: no solution with N squarefree; thus H1

### `thm:main-p2q` (theorem) at paper/p2q-jumps-v1.4.tex:2459
- title: Classification ledger, v1.4
- paper statement: [Classification ledger, v1.4] Let \(p\ne q\) be primes, \(n=p^2q\), \(N=n+12\), and assume~\eqref{eq:jumps}. Then \(p,q\ge 5\), \(N\) is odd, not a square and coprime to \(6pq\), and \(N\) is not a prime, a prime power, a product of two distinct primes, \(r^2s\) or \(rs^2\) (Theorem~\ref{thm:closed}), a product of three distinct primes (Theorem~\ref{thm:R1}), or \(r^2st\) (Theorem~\ref{thm:L}(iii)). Moreover: \begin{enumerate} \item \textbf{\(N=r^3s\).} Excluded with no bound (Theorem~\ref{thm:A-r3s-empty}, kernel-checked, v1.4). The earlier bounded statements (Theorem~\ref{thm:L}(iv): \(p<r\), \(r^2\mid L(p)\), \(p>10^4\); the bound \(5\le r\le 10^6\), \DATAHENSEL) remain true and are now s
- Lean `P2qJumps.theorem_closed`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → 5 ≤ p ∧ 5 ≤ q ∧ Odd (p ^ 2 * q + 12) ∧ (p ^ 2 * q + 12).Coprime (6 * p * q) ∧ ¬IsSquare (p ^ 2 * q + 12) ∧ ¬Nat.Prime (p ^ 2 * q + 12) ∧ (∀ (r k : ℕ), Nat.Prime r → 2 ≤ k → p ^ 2 * q + 12 ≠ r ^ k) ∧ (∀ (r s : ℕ), Nat.Prime r → Nat.Prime s → r ≠ s → p ^ 2 * q + 12 ≠ r * s) ∧ (∀ (r s : ℕ), Nat.Prime r → Nat.Prime s → r ≠ s → p ^ 2 * q + 12 ≠ r ^ 2 * s ∧ p ^ 2 * q + 12 ≠ r * s ^ 2) ∧ (∀ (r s t : ℕ), Nat.Prime r → Nat.Prime s → Nat.Prime t → r ≠ s → r ≠ t → s ≠ t → 2 * p ≤ r → 2 * p ≤ s → 2 * p ≤ t → p ^ 2 * q + 12 ≠ r * s * t) ∧ (∀ (r s t : ℕ), Nat.Prime r → Nat.Prime s → Nat.Prime t → r ≠ s → r ≠ t → s ≠ t → p - 2 ∈ ` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theorem28_holds`: `P2qJumps.Theorem28` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.rst_false`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 = r * s * t → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.r2st_empty`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → 5 ≤ r → 5 ≤ s → 5 ≤ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r ^ 2 * s * t` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.r3s_empty`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → p ≠ q → r ≠ s → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r ^ 3 * s` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.omega4_constraints`: `∀ {p q a b c d : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime a → Nat.Prime b → Nat.Prime c → Nat.Prime d → a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → a ∣ p ^ 2 * q + 12 → b ∣ p ^ 2 * q + 12 → c ∣ p ^ 2 * q + 12 → d ∣ p ^ 2 * q + 12 → 3 * p ^ 2 ≤ q ∧ ∀ (r : ℕ), Nat.Prime r → r ∣ p ^ 2 * q + 12 → p < r` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.omega4_N_gt_p4`: `∀ {p q a b c d : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime a → Nat.Prime b → Nat.Prime c → Nat.Prime d → a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → a ∣ p ^ 2 * q + 12 → b ∣ p ^ 2 * q + 12 → c ∣ p ^ 2 * q + 12 → d ∣ p ^ 2 * q + 12 → p ^ 4 < p ^ 2 * q + 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.omega4_q_le_1e6`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → q ≤ 10 ^ 6 → (p ^ 2 * q + 12).primeFactors.card < 4` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.r3st_empty`: `∀ {p q r s t : ℕ}, Nat.Prime p → Nat.Prime q → Nat.Prime r → Nat.Prime s → Nat.Prime t → p ≠ q → r ≠ s → r ≠ t → s ≠ t → P2qJumps.Jumps (p ^ 2 * q) → p ^ 2 * q + 12 ≠ r ^ 3 * s * t` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.omega4_or_r2s2t`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → 4 ≤ (p ^ 2 * q + 12).primeFactors.card ∨ ∃ r s t, Nat.Prime r ∧ Nat.Prime s ∧ Nat.Prime t ∧ r ≠ s ∧ r ≠ t ∧ s ≠ t ∧ p ^ 2 * q + 12 = r ^ 2 * s ^ 2 * t` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.H1_holds`: `P2qJumps.H1` axioms ['propext', 'Quot.sound', 'Classical.choice']
- **fix route: RE-REVIEW**
- **mismatch:** Lean statement of theorem_closed, theorem28_holds, P2qJumps.rst_false, r2st_empty, r3s_empty, omega4_constraints, P2qJumps.omega4_N_gt_p4, P2qJumps.omega4_q_le_1e6, r3st_empty, omega4_or_r2s2t, H1_holds is not pinned in the claim map (the report shows it; pin it after comparing)
- status wording at paper/p2q-jumps-v1.4.tex:2459: ['not kernel-checked']: "[Classification ledger, v1.4] Let \(p\ne q\) be primes, \(n=p^2q\), \(N=n+12\), and assume~ <REF> . Then \(p,q\ge 5\), \(N\) is odd, not a square and coprime to \(6pq\), and \(N\) is not a prime, a prime power, a product of two distinct primes, \(r^2s\) or \(rs^2\) ( <REF> ), a product of three dist"
- claim-map note: 'hence N > p^4' is omega4_N_gt_p4; omega(N)>=4 with q<=10^6 is omega4_q_le_1e6; the PARI/Python runs are labeled external

## EXTERNAL (2)

### `nolabel:remark:3e0585123507` (remark) at paper/p2q-jumps-v1.4.tex:2384
- title: Root numbers of the twists; not kernel-checked
- paper statement: [Root numbers of the twists; not kernel-checked] For a fundamental discriminant \(D\ne 1\) with \(\gcd(D,3936)=1\), \[ w\bigl(E^{(D)}\bigr)=-\Bigl(\frac{-3936}{|D|}\Bigr) \] (Kronecker symbol); this is the standard twisting rule \(w(E^{(D)})=w(E)\,\chi_D(-N_E)\) with \(w(E)=-1\). PARI \texttt{ellrootno} confirms it for all \(1481\) such \(D\) with \(1<|D|\le 5000\), with no exception. The hypothesis \(\gcd(D,3936)=1\) is needed: for the \(1559\) fundamental \(D\) in that range sharing a factor with \(3936\) the right-hand side is \(0\) and the formula does not apply.
- status wording at paper/p2q-jumps-v1.4.tex:2384: ['not kernel-checked']: "[Root numbers of the twists; not kernel-checked] For a fundamental discriminant \(D\ne 1\) with \(\gcd(D,3936)=1\), \[ w\bigl(E^{(D)}\bigr)=-\Bigl(\frac{-3936}{|D|}\Bigr) \] (Kronecker symbol); this is the standard twisting rule \(w(E^{(D)})=w(E)\,\chi_D(-N_E)\) with \(w(E)=-1\). PARI <ID> confirms "
- claim-map note: remark on external/cited material, labeled as such

### `nolabel:remark:b1ce1bab6622` (remark) at paper/p2q-jumps-v1.4.tex:2392
- title: Finiteness per fibre; cited, not formalized
- paper statement: [Finiteness per fibre; cited, not formalized] For each fixed \(k\), Siegel's theorem makes the integral points of \(E^{(k)}\) finite, and lower bounds for linear forms in elliptic logarithms (David~\cite{David1995}) make them effectively computable. This gives no bound uniform in \(k\), so it does not close the \(r^3s\) residual. Neither statement is formalized in Lean. Uniform analytic bounds (David's theorem across all twist fibres, effective genus-one bounds) remain open.
- status wording at paper/p2q-jumps-v1.4.tex:2392: ['not formalized', 'remain open']: "[Finiteness per fibre; cited, not formalized] For each fixed \(k\), Siegel's theorem makes the integral points of \(E^{(k)}\) finite, and lower bounds for linear forms in elliptic logarithms (David~\cite{David1995}) make them effectively computable. This gives no bound uniform in \(k\), so it does n"
- claim-map note: remark on external/cited material, labeled as such

## NOT-CLAIMED (23)

### `nolabel:remark:fae4e01a37ca` (remark) at paper/p2q-jumps-v1.4.tex:396
- paper statement: Step~3 uses from Step~2 only that \(p+4>92\). The certificate of Step~2 is how the Lean proof excludes the primes \(5\le p\le 88\); no other argument for those primes is used.
- claim-map note: remark: commentary

### `nolabel:remark:21eb4d25d6a0` (remark) at paper/p2q-jumps-v1.4.tex:524
- paper statement: Theorem~\ref{thm:A-omega4} proves the two \(\omega(N)\ge 4\) constraints of the author's theorem block (``every prime factor of \(N\) exceeds \(p\)'' and ``\(q>p-6\)''; indeed \(q\ge 3p^2\)). It also implies that, when \(\omega(N)\ge 4\), no prime factor of \(N\) equals~\(5\) unless \(p<5\), which Proposition~\ref{prop:A-preamble} excludes; for \(p=7\) this removes the prime~\(5\) from the squarefree descent of Appendix~\ref{app:p7}.
- claim-map note: remark: commentary

### `nolabel:remark:689fe0dce7fd` (remark) at paper/p2q-jumps-v1.4.tex:559
- paper statement: Theorem~\ref{thm:A-r3s-empty} makes Theorem~\ref{thm:L}(iv) vacuous: its hypothesis \(N=r^3s\) never holds. It also replaces the \(a=3\) case of the written proof of Theorem~\ref{thm:A}, whose polynomial in \(p\) has degree~\(5\), not~\(6\) as stated in v1.3. The twist link between \(r^3s\) and the curves \(E^{(k)}\) (Part~\ref{part:B}) is no longer needed for any exclusion.
- claim-map note: remark: commentary

### `nolabel:remark:a96a1e132fe2` (remark) at paper/p2q-jumps-v1.4.tex:601
- paper statement: The written v1.3 proof of Theorem~\ref{thm:A} (Part~\ref{part:B}) is correct in its parametrization and its \(r<p\), \(a\ge 3\) case (the identity \(mQ_1=P_1\) and \(Q_1-P_1=(p+1)(R-r)\) were checked symbolically). Two changes follow the Lean proof: the case \(r>p\), \(a\ge 4\) uses the size bound \(R\mid L(p)<p^3<r^3\le R\) instead of the sign argument on \(E=k^2-k-r+1\); and the case \(a=3\), \(r>p\) uses Theorem~\ref{thm:A-r3s-empty} (degree~\(5\), not~\(6\)). The case \(a=2\) follows the parametrization rather than the \(U,V\) elimination of Proposition~\ref{prop:r2s}; both are correct.
- claim-map note: remark: commentary

### `nolabel:remark:768e45b1cc54` (remark) at paper/p2q-jumps-v1.4.tex:682
- paper statement: Theorem~\ref{thm:A-r3st-empty} is not part of the locked statements \path{theorem-L.tex} and \path{theorem-L2.tex}. Adding it to Theorem~\ref{thm:L2} would change that locked statement, so it would need a new lock.
- claim-map note: remark: commentary

### `nolabel:remark:d5e7c24675a7` (remark) at paper/p2q-jumps-v1.4.tex:774
- paper statement: Theorem~\ref{thm:A-E}(iii) needs no prime of exponent~\(1\), and (ii) and (iv) need only a third prime factor \(t\) of any exponent, which is weaker than the hypothesis \(j\ge 1\). Since v1.4.1, clauses (ii) and (iii) of Theorem~\ref{thm:E} in Part~\ref{part:B} are stated in exactly this form; clause (iv) there keeps \(j\ge 1\), a special case. Combining (iv) with Theorem~\ref{thm:A-B}: if \(r^3\mid N\), then no prime \(s\ne r\) has \(s^2\mid N\). Indeed, if \(N\) has a prime factor \(t\ne r,s\), (iv) applies; otherwise \(r\) and \(s\) are the only primes of \(N\), both with square dividing \(N\), so \(N\) is powerful with \(\omega(N)=2\), which Theorem~\ref{thm:A-B} excludes.
- Lean `P2qJumps.cube_excludes_second_square`: `∀ {p q r s : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r → Nat.Prime s → r ≠ s → r ^ 3 ∣ p ^ 2 * q + 12 → s ^ 2 ∣ p ^ 2 * q + 12 → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- claim-map note: remark asserting kernel-checked status; cites these declarations

### `nolabel:remark:80bda696b840` (remark) at paper/p2q-jumps-v1.4.tex:938
- paper statement: Theorem~\ref{thm:A-E-shapes} is the final sentence of Theorem~\ref{thm:E}. In (a), \(\omega(V)\) is the number \(j\) of primes of exponent~\(1\). In (b) it also proves that \(V\) is squarefree, prime to \(r_1r_2\), and has \(\omega(V)\ge 1\); the paper sentence leaves these implicit.
- claim-map note: remark: commentary

### `nolabel:remark:9e58b6b7b11b` (remark) at paper/p2q-jumps-v1.4.tex:1000
- paper statement: These are the structural clauses of Proposition~\ref{prop:C}. Propositions~\ref{prop:A-C-j1}--\ref{prop:A-C-j2} hold for every divisor \(M\) of \(N\) with the stated cofactor, in particular for \(M=K\cdot\mathrm{rad}(K)\); for each eligible \(K\) the candidate is therefore unique. The enumeration clause for \(5\le p<10^6\) is kernel-checked \DATAHTWO.
- Lean `P2qJumps.propC_K`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → (∃ r, Nat.Prime r ∧ r ^ 2 ∣ p ^ 2 * q + 12) → 1 < (p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12) ∧ ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ ((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)).Coprime (6 * p)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.propC_j1`: `∀ {p q M s : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime s → M.Coprime s → p ^ 2 * q + 12 = M * s → (↑M * ↑s - ↑p ^ 2 * ↑q = 12 ∧ ↑M.totient * ↑s - ↑p * (↑p - 1) * ↑q = ↑M.totient - ↑p * (↑p - 1) + 12 ∧ ↑((ArithmeticFunction.sigma 1) M) * ↑s - (↑p ^ 2 + ↑p + 1) * ↑q = ↑p ^ 2 + ↑p + 1 + 12 - ↑((ArithmeticFunction.sigma 1) M)) ∧ ↑p ^ 2 * ↑M.totient - ↑p * (↑p - 1) * ↑M ≠ 0 ∧ ∀ (x y : ℚ), ↑M * x - ↑p ^ 2 * y = 12 → ↑M.totient * x - ↑p * (↑p - 1) * y = ↑M.totient - ↑p * (↑p - 1) + 12 → x = ↑s ∧ y = ↑q` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.propC_j2`: `∀ {p q M s t : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime s → Nat.Prime t → s ≠ t → M.Coprime (s * t) → p ^ 2 * q + 12 = M * s * t → (↑M * (↑s * ↑t) - ↑p ^ 2 * ↑q = 12 ∧ ↑M.totient * (↑s * ↑t) - ↑M.totient * (↑s + ↑t) - ↑p * (↑p - 1) * ↑q = 12 - ↑p * (↑p - 1) - ↑M.totient ∧ ↑((ArithmeticFunction.sigma 1) M) * (↑s * ↑t) + ↑((ArithmeticFunction.sigma 1) M) * (↑s + ↑t) - (↑p ^ 2 + ↑p + 1) * ↑q = ↑p ^ 2 + ↑p + 1 + 12 - ↑((ArithmeticFunction.sigma 1) M)) ∧ ↑M * (↑p * (↑p - 1) * ↑((ArithmeticFunction.sigma 1) M) + (↑p ^ 2 + ↑p + 1) * ↑M.totient) - 2 * ↑p ^ 2 * ↑M.totient * ↑((ArithmeticFunction.sigma 1) M) ≠ 0 ∧ ∀ (x S P : ℚ), ↑M * P - ↑p ^ 2 * x = 12 → ↑M.totie` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.propC_p_lt_1e6`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → p < 10 ^ 6 → ¬((P2qJumps.repPrimes (p ^ 2 * q + 12)).Nonempty ∧ (P2qJumps.simpleCount (p ^ 2 * q + 12) = 1 ∨ P2qJumps.simpleCount (p ^ 2 * q + 12) = 2))` axioms ['propext', 'Quot.sound', 'Classical.choice']
- claim-map note: remark asserting kernel-checked status; cites these declarations

### `nolabel:remark:1a223bd52ee9` (remark) at paper/p2q-jumps-v1.4.tex:1033
- paper statement: Theorem~\ref{thm:A-implies} proves the equivalence only. H1 is proved in Lean in Section~\ref{sec:A-H1} (Theorem~\ref{thm:A-H1}, kernel-checked); H2 and H3 are not proved, and Conjecture~\ref{conj:vanish} remains open. H1 is the statement of Theorem~\ref{thm:H1-comp}; H2 for \(p<10^6\) (Proposition~\ref{prop:C}) is kernel-checked \DATAHTWO.
- Lean `P2qJumps.prop_implies_corrected`: `P2qJumps.Conjecture3 ↔ P2qJumps.H1 ∧ P2qJumps.H2 ∧ P2qJumps.H3` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.H1_holds`: `P2qJumps.H1` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.h2_p_lt_1e6`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → p < 10 ^ 6 → ¬((P2qJumps.repPrimes (p ^ 2 * q + 12)).Nonempty ∧ (P2qJumps.simpleCount (p ^ 2 * q + 12) = 1 ∨ P2qJumps.simpleCount (p ^ 2 * q + 12) = 2) ∧ ¬∃ r s a, Nat.Prime r ∧ Nat.Prime s ∧ r ≠ s ∧ 2 ≤ a ∧ p ^ 2 * q + 12 = r ^ a * s)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- claim-map note: remark asserting kernel-checked status; cites these declarations

### `nolabel:remark:6c8769e94602` (remark) at paper/p2q-jumps-v1.4.tex:1061
- title: why \(r^2s^2t\) is not closed by size alone
- paper statement: [why \(r^2s^2t\) is not closed by size alone] For \(N=r^2s^2t\), Lemma~\ref{lem:A-K} gives \(K=rs\mid L(p)\), and Propositions~\ref{prop:A-C-K}--\ref{prop:A-C-j1} (with \(M=r^2s^2\)) determine \((t,q)\) uniquely from \((p,r,s)\). The size inequalities used for \(r^2st\) and \(\omega(N)\ge 4\) do not exclude it: for \(p=101\), \(1009\), \(10007\) and \(r\approx 1.5p\), the real equations for \(N\), \(\ph(N)\), \(\sig(N)\) have real solutions with \(p<r<s\), \(rs<p^3\), \(t>1\), \(q>1\) (\path{NOTES/r2s2t_status.md}). Excluding the shape needs an arithmetic argument (integrality of \(t\) and \(q\), or a square discriminant), which is not available.
- claim-map note: remark: commentary

### `nolabel:remark:757aff6e801d` (remark) at paper/p2q-jumps-v1.4.tex:1187
- title: New content relative to v1.3
- paper statement: [New content relative to v1.3] Items (iii) and the \(p>r\) half of (iv) are new relative to v1.3. In particular (iii) closes the shape \(r^2st\) completely, whereas the v1.3 text and the author's v1.4 theorem block list \(r^2st\) as open beyond computational bounds. Every step is kernel-checked. The author decided on 16~November~2026 to include the \(r^2st\) closure in the paper.
- Lean `P2qJumps.Semantics.theorem_L`: `P2qJumps.Semantics.paper_claim` axioms ['propext', 'Quot.sound', 'Classical.choice']
- claim-map note: remark asserting kernel-checked status; cites these declarations

### `conj:vanish` (conjecture) at paper/p2q-jumps-v1.4.tex:1288
- title: Vanishing of \(p^2q\)
- paper statement: [Vanishing of \(p^2q\)] There do not exist distinct primes \(p\) and \(q\) such that \(n=p^2q\) satisfies both jump identities~\eqref{eq:jumps} simultaneously, where \(\ph\) denotes Euler's totient and \(\sig\) denotes the ordinary sum of positive divisors. Equivalently: both a \(\ph\)-jump of length~12 and a \(\sig\)-jump of length~12 are impossible for \(n=p^2q\) with distinct primes \(p,q\).
- status wording at paper/p2q-jumps-v1.4.tex:51: ['remains open']: "<SELF> remains open"
- status wording at paper/p2q-jumps-v1.4.tex:76: ['remains open']: "<REF> does not prove <SELF> , which remains open"
- status wording at paper/p2q-jumps-v1.4.tex:1034: ['not proved', 'remains open']: "H2 and H3 are not proved, and <SELF> remains open"
- status wording at paper/p2q-jumps-v1.4.tex:1143: ['remains open']: "<SELF> remains open"
- status wording at paper/p2q-jumps-v1.4.tex:1177: ['remains open']: "<SELF> remains open"
- status wording at paper/p2q-jumps-v1.4.tex:2318: ['remains open']: "Therefore <SELF> remains open"
- claim-map note: the open problem; Lean has only the definition Conjecture3 and Conjecture3 <-> H2 and H3

### `nolabel:remark:22f44f588b26` (remark) at paper/p2q-jumps-v1.4.tex:1314
- paper statement: The converse of the last implication is false: for \(n=63=3^2\cdot 7\) one has \(\delta(75)=\delta(63)=14\), but \(A(75)=35\ne 27=A(63)\), so~\eqref{eq:jumps} fails at \(n=63\).
- Lean `P2qJumps.delta_eq_not_jumps_63`: `↑((ArithmeticFunction.sigma 1) 75) + ↑(Nat.totient 75) - 2 * 75 = ↑((ArithmeticFunction.sigma 1) 63) + ↑(Nat.totient 63) - 2 * 63 ∧ ↑75 - ↑(Nat.totient 75) ≠ ↑63 - ↑(Nat.totient 63) ∧ ¬P2qJumps.Jumps 63` axioms ['propext', 'Quot.sound', 'Classical.choice']
- claim-map note: remark asserting kernel-checked status; cites these declarations

### `nolabel:remark:5957e57bde4f` (remark) at paper/p2q-jumps-v1.4.tex:1831
- title: Superseded in v1.4
- paper statement: [Superseded in v1.4] Theorem~\ref{thm:L}(iii) shows that no solution lies on the line \(r=p+4\) for any \(p\) (Section~\ref{sec:A-iii-3}); Theorem~\ref{thm:rp4} is kept as the v1.3 record.
- claim-map note: remark: commentary

### `hyp:R2` (hypothesis) at paper/p2q-jumps-v1.4.tex:2017
- title: R2
- paper statement: [R2] \itshape (Historical v0.10 label.) The rational number \(m\) defined by~\eqref{eq:r3s} is never a positive integer, for distinct primes \(p,r\ge 5\) in the strip \(p<r<p^{3/2}\) with \(r^2\mid(p^3-p^2-12)\).
- claim-map note: historical v0.10 hypothesis, stated as such

### `hyp:R3` (hypothesis) at paper/p2q-jumps-v1.4.tex:2022
- title: R3
- paper statement: [R3] \itshape (Historical v0.10 label.) There is no solution of~\eqref{eq:jumps} with \(n=p^2q\) and \(N\) of the form \(r^2st\) for which~\eqref{eq:r2st-sig}--\eqref{eq:r2st-q} produce two further new primes \(s,t\); and there is no solution with \(\omega(N)\ge 4\).
- claim-map note: historical v0.10 hypothesis, stated as such

### `prop:implies` (remark) at paper/p2q-jumps-v1.4.tex:2027
- title: Original Proposition~32 is superseded
- paper statement: [Original Proposition~32 is superseded] The v0.10 statement ``Theorem~\ref{thm:R1} and Hypotheses~\ref{hyp:R2}--\ref{hyp:R3} together imply Conjecture~\ref{conj:vanish}'' is \textbf{not a valid current theorem}. Its proof assumed an incomplete list of residual shapes and therefore does not justify the implication. The historical wording is quoted in Appendix~\ref{app:hist-prop32} and must not be cited as a live result. The corrected equivalence is Proposition~\ref{prop:implies-corrected}; after Theorem~\ref{thm:H1-comp}, only H2 and H3 remain open.
- claim-map note: remark: the superseded v0.10 Proposition 32, explicitly not a current theorem

### `nolabel:remark:91f2f8108574` (remark) at paper/p2q-jumps-v1.4.tex:2112
- paper statement: Lemma~\ref{lem:K} is kernel-checked in this repository (Lemma~\ref{lem:A-K}: \texttt{P2qJumps.lemmaK\_param}, which discharges the hypothesis \(p\ge 5\) of \texttt{P2qExclusions.setupK} by Proposition~\ref{prop:A-preamble}, and \texttt{P2qJumps.lemmaK}, with \(L(p)\) integer-valued and the exact natural quotient \(N/\mathrm{rad}(N)\)). The clause ``every repeated prime \(r\) of \(N\) satisfies \(r^{e_r-1}\mid L(p)\)'' is \texttt{P2qJumps.pow\_dvd\_K} combined with \(K\mid L(p)\).
- Lean `P2qJumps.lemmaK_param`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ∃ m, 1 ≤ m ∧ ↑(P2qStructural.rad (p ^ 2 * q + 12)) - ↑(P2qExclusions.Pm1 (p ^ 2 * q + 12)) = ↑p * m ∧ ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) * m = ↑p + ↑q - 1 ∧ ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) * (↑p ^ 2 * m - ↑(P2qStructural.rad (p ^ 2 * q + 12))) = P2qStructural.L ↑p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qExclusions.setupK`: `∀ {p q : ℕ}, P2qStructural.Jump p q → 5 ≤ p → ∃ m, 1 ≤ m ∧ ↑(P2qStructural.rad (p ^ 2 * q + 12)) - ↑(P2qExclusions.Pm1 (p ^ 2 * q + 12)) = ↑p * m ∧ ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) * m = ↑p + ↑q - 1 ∧ ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) * (↑p ^ 2 * m - ↑(P2qStructural.rad (p ^ 2 * q + 12))) = P2qStructural.L ↑p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.lemmaK`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → ↑((p ^ 2 * q + 12) / P2qStructural.rad (p ^ 2 * q + 12)) ∣ ↑p ^ 3 - ↑p ^ 2 - 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.pow_dvd_K`: `∀ {N r e : ℕ}, N ≠ 0 → Nat.Prime r → r ^ (e + 1) ∣ N → r ^ e ∣ N / P2qStructural.rad N` axioms ['propext', 'Quot.sound', 'Classical.choice']
- claim-map note: remark asserting kernel-checked status; cites these declarations

### `nolabel:remark:3af6a2935a61` (remark) at paper/p2q-jumps-v1.4.tex:2162
- paper statement: Theorem~\ref{thm:A} uses both jumps. It does not prove the \(\ph\)-only Hypothesis~\ref{hyp:R2}; that hypothesis remains open as a \(\ph\)-only statement. For the reduction of Conjecture~\ref{conj:vanish} under both jumps, Theorem~\ref{thm:A} replaces the use of Hypothesis~\ref{hyp:R2} on the shape \(r^as\).
- claim-map note: remark: commentary

### `nolabel:remark:d86477dfd370` (remark) at paper/p2q-jumps-v1.4.tex:2212
- paper statement: Theorem~\ref{thm:D} is kernel-checked in this repository as Theorem~\ref{thm:A-D} (\texttt{P2qJumps.theoremD}, with an elementary finite-product replacement for the fractional-power AM--GM step). Lemma~\ref{lem:Q} is kernel-checked as Lemma~\ref{lem:A-L1Q}(c) (\texttt{P2qJumps.lemmaQ\_formula}); its product formula is \texttt{P2qExtensions.sigma\_mul\_totient\_prod}, and the identity \(Q(m)/m^2=1-\prod(1-r_i^{-e_i-1})\) is \texttt{P2qJumps.lemmaQ\_ratio}.
- Lean `P2qJumps.theoremD`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Squarefree (p ^ 2 * q + 12) → 4 ≤ (p ^ 2 * q + 12).primeFactors.card → p ^ 2 * ((p ^ 2 * q + 12).primeFactors.card ^ 2 - (p ^ 2 * q + 12).primeFactors.card - 1) ^ 2 ≤ q ∧ 121 * p ^ 2 ≤ p ^ 2 * ((p ^ 2 * q + 12).primeFactors.card ^ 2 - (p ^ 2 * q + 12).primeFactors.card - 1) ^ 2 ∧ p ≤ (p ^ 2 * q + 12).primeFactors.card` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.lemmaQ_formula`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → P2qExtensions.Qinv (p ^ 2 * q + 12) = ↑p ^ 4 + ↑p * ↑q ^ 2 - ↑p - 12 * (2 * ↑p + ↑q + 1) ∧ 0 < P2qExtensions.Qinv (p ^ 2 * q + 12)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qExtensions.sigma_mul_totient_prod`: `∀ (N : ℕ), N ≠ 0 → ↑((ArithmeticFunction.sigma 1) N * N.totient) = ∏ ℓ ∈ N.primeFactors, ↑ℓ ^ (N.factorization ℓ - 1) * (↑ℓ ^ (N.factorization ℓ + 1) - 1)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.lemmaQ_ratio`: `∀ (m : ℕ), m ≠ 0 → (↑m ^ 2 - ↑m.totient * ↑((ArithmeticFunction.sigma 1) m)) / ↑m ^ 2 = 1 - ∏ ℓ ∈ m.primeFactors, (1 - (↑ℓ ^ (m.factorization ℓ + 1))⁻¹)` axioms ['propext', 'Classical.choice', 'Quot.sound']
- claim-map note: remark asserting kernel-checked status; cites these declarations

### `nolabel:remark:06948d12a0f6` (remark) at paper/p2q-jumps-v1.4.tex:2246
- paper statement: Theorem~\ref{thm:E} is kernel-checked as Theorem~\ref{thm:A-E}, clause by clause: (i) is \texttt{theoremE\_i}; (ii) and (iii), as stated here since v1.4.1, are exactly \texttt{theoremE\_ii} and \texttt{theoremE\_iii}; (iv) is \texttt{theoremE\_iv}, \texttt{theoremE\_iv\_dvd}, \texttt{theoremE\_iv\_size} and \texttt{theoremE\_iv\_sqrt}, which assume only a third prime factor of any exponent instead of \(j\ge 1\); (v) is \texttt{theoremE\_v}, with \(r<p^{3/2}\) from \texttt{twist\_r\_bound} and \texttt{theoremE\_v\_lt} and the last sentence from \texttt{cube\_excludes\_second\_square}. The final sentence (``Consequently every remaining repeated-prime solution has shape \ldots'') is kernel-chec
- Lean `P2qJumps.theoremE_shapes`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → (∃ r, Nat.Prime r ∧ r ^ 2 ∣ p ^ 2 * q + 12) → (∃ r V, Nat.Prime r ∧ Squarefree V ∧ r.Coprime V ∧ 2 ≤ V.primeFactors.card ∧ (p ^ 2 * q + 12 = r ^ 2 * V ∨ p ^ 2 * q + 12 = r ^ 3 * V)) ∨ ∃ r₁ r₂ V, Nat.Prime r₁ ∧ Nat.Prime r₂ ∧ r₁ ≠ r₂ ∧ Squarefree V ∧ (r₁ * r₂).Coprime V ∧ 1 ≤ V.primeFactors.card ∧ p ^ 2 * q + 12 = r₁ ^ 2 * r₂ ^ 2 * V ∧ ↑(r₁ * r₂) ∣ ↑p ^ 3 - ↑p ^ 2 - 12 ∧ 5 * ↑p ^ 2 - 4 * ↑p - 3 < ↑q` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_i`: `∀ {p q r : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r → ¬r ^ 4 ∣ p ^ 2 * q + 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_ii`: `∀ {p q r₁ r₂ t : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r₁ → Nat.Prime r₂ → Nat.Prime t → r₁ ≠ r₂ → t ≠ r₁ → t ≠ r₂ → r₁ ^ 2 ∣ p ^ 2 * q + 12 → r₂ ^ 2 ∣ p ^ 2 * q + 12 → t ∣ p ^ 2 * q + 12 → 5 * ↑p ^ 2 - 4 * ↑p - 3 < ↑q` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_iii`: `∀ {p q a b c : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime a → Nat.Prime b → Nat.Prime c → a ≠ b → a ≠ c → b ≠ c → a ^ 2 ∣ p ^ 2 * q + 12 → b ^ 2 ∣ p ^ 2 * q + 12 → c ^ 2 ∣ p ^ 2 * q + 12 → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_iv`: `∀ {p q r₁ r₂ t : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r₁ → Nat.Prime r₂ → Nat.Prime t → r₁ ≠ r₂ → t ≠ r₁ → t ≠ r₂ → r₁ ^ 3 ∣ p ^ 2 * q + 12 → r₂ ^ 2 ∣ p ^ 2 * q + 12 → t ∣ p ^ 2 * q + 12 → False` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_v`: `∀ {p q r : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r → r ^ 3 ∣ p ^ 2 * q + 12 → ↑r ^ 2 ∣ ↑p ^ 3 - ↑p ^ 2 - 12` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremE_v_lt`: `∀ {p q r : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Nat.Prime r → r ^ 3 ∣ p ^ 2 * q + 12 → r ^ 2 < p ^ 3` axioms ['propext', 'Quot.sound', 'Classical.choice']
- claim-map note: remark asserting kernel-checked status; cites these declarations

### `nolabel:remark:85c8da56cb93` (remark) at paper/p2q-jumps-v1.4.tex:2284
- paper statement: Lemmas~\ref{lem:G},~\ref{lem:K} and Theorem~\ref{thm:F} are kernel-checked in this repository (\texttt{P2qStructural.lemmaG}, Lemma~\ref{lem:A-K}, \texttt{P2qStructural.theoremF}, with the equivalent form \(o\le 1+v_2(T(p))\) as \texttt{P2qJumps.theoremF\_v2}; F counts odd primes via \texttt{Nat.primeFactors}, and for odd \(N\) these counts agree with the paper). Corollary~\ref{cor:F1} is kernel-checked as Corollary~\ref{cor:A-F1} (\texttt{P2qJumps.corollaryF1}). It does not formalize the local \(q\)-congruence refinements.
- Lean `P2qStructural.lemmaG`: `∀ {p q : ℕ}, P2qStructural.Jump p q → ↑p * (↑p - 1) * ↑((ArithmeticFunction.sigma 1) (p ^ 2 * q + 12)) - (↑p ^ 2 + ↑p + 1) * ↑(p ^ 2 * q + 12).totient = 2 * P2qStructural.T ↑p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qStructural.theoremF`: `∀ {p q : ℕ}, P2qStructural.Jump p q → 2 ^ Min.min (P2qStructural.omegaOdd (p ^ 2 * q + 12)) (P2qStructural.oddExpCount (p ^ 2 * q + 12)) ∣ 2 * P2qStructural.T ↑p` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.corollaryF1`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → Squarefree (p ^ 2 * q + 12) → 4 ≤ (p ^ 2 * q + 12).primeFactors.card → p = 7 ∧ 7 ≤ (p ^ 2 * q + 12).primeFactors.card ∧ (p ^ 2 * q + 12).primeFactors.card ≤ 9` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.theoremF_v2`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → P2qStructural.oddExpCount (p ^ 2 * q + 12) ≤ 1 + padicValNat 2 (P2qStructural.T ↑p).toNat ∧ (2 ^ P2qStructural.oddExpCount (p ^ 2 * q + 12) ∣ 2 * P2qStructural.T ↑p ↔ P2qStructural.oddExpCount (p ^ 2 * q + 12) ≤ 1 + padicValNat 2 (P2qStructural.T ↑p).toNat)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- claim-map note: remark asserting kernel-checked status; cites these declarations

### `nolabel:remark:cf31ea3c514a` (remark) at paper/p2q-jumps-v1.4.tex:2317
- title: Status of Conjecture~\ref{conj:vanish}
- paper statement: [Status of Conjecture~\ref{conj:vanish}] H1 is closed by Theorem~\ref{thm:H1-comp} (kernel-checked, Theorem~\ref{thm:A-H1}). H2 is kernel-checked for \(p<10^6\) (\texttt{h2\_p\_lt\_1e6}) and open for \(p\ge 10^6\). H3 is kernel-checked for \(p\equiv 1\pmod 4\) (Theorem~\ref{thm:A-H3}) and open for \(p\equiv 3\pmod 4\). Therefore Conjecture~\ref{conj:vanish} remains open. No novelty or priority claim is made for the broader prime-quadruplet classification beyond the attribution in~\cite{RCW2026} to McCranie via OEIS~A056777.
- Lean `P2qJumps.H1_holds`: `P2qJumps.H1` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.h2_p_lt_1e6`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → p < 10 ^ 6 → ¬((P2qJumps.repPrimes (p ^ 2 * q + 12)).Nonempty ∧ (P2qJumps.simpleCount (p ^ 2 * q + 12) = 1 ∨ P2qJumps.simpleCount (p ^ 2 * q + 12) = 2) ∧ ¬∃ r s a, Nat.Prime r ∧ Nat.Prime s ∧ r ≠ s ∧ 2 ≤ a ∧ p ^ 2 * q + 12 = r ^ a * s)` axioms ['propext', 'Quot.sound', 'Classical.choice']
- Lean `P2qJumps.H3_of_mod4`: `∀ {p q : ℕ}, Nat.Prime p → Nat.Prime q → p ≠ q → P2qJumps.Jumps (p ^ 2 * q) → p % 4 = 1 → ¬((P2qJumps.repPrimes (p ^ 2 * q + 12)).Nonempty ∧ 3 ≤ P2qJumps.simpleCount (p ^ 2 * q + 12))` axioms ['propext', 'Quot.sound', 'Classical.choice']
- claim-map note: remark asserting kernel-checked status; cites these declarations

## Scope

This check compares recorded paper-vs-Lean alignments, kernel status (sorryAx, non-standard axioms, def vs theorem) and status wording. Whether a Lean statement says what the English says is a human judgment, recorded in the claim map with pinned hashes of both sides; the tool detects any later change on either side and halts. It cannot recover unwritten intent.
