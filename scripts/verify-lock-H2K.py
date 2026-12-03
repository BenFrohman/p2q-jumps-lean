#!/usr/bin/env python3
"""Static Truth Gate checks for the H2K lock (truth-gate-H2K.lock.json, P2qJumps/SemanticsH2K.lean):
H2 for p < 10^6, Proposition C (enumeration) and omega(N) >= 4 with q <= 10^6.
Same rules as the Theorem L / L2 checks: independence of paper_claim_h2k, no rfl correspondence,
public theorem via .mp, paper sha256 present, every quote present verbatim in the paper file and
in the Semantics file, hashes match the lock."""
import hashlib, json, re, sys
LOCK, SEM = "truth-gate-H2K.lock.json", "P2qJumps/SemanticsH2K.lean"
def die(m): print("TRUTH GATE (H2K): REJECT " + m); sys.exit(1)
try:
    lock = json.load(open(LOCK)); sem = open(SEM, encoding="utf-8").read()
except FileNotFoundError as e:
    die("missing " + e.filename)
def block(kind, name):
    m = re.search(r"^(%s %s\b.*?)(?=^\S|\Z)" % (kind, re.escape(name)), sem, re.S | re.M)
    if not m: die("missing-%s" % name)
    return m.group(1).rstrip() + "\n"
sha = lambda s: hashlib.sha256(s.encode()).hexdigest()
pc, fc = block("def", "paper_claim_h2k"), block("def", "formal_claim_h2k")
ic, tl = block("theorem", "intended_correspondence_h2k"), block("theorem", "theorem_h2k")
for bad in ["formal_claim", "Jumps", "repPrimes", "simpleCount", "Theorem28", "Lpoly", "Cert.",
            "h2_", "propC", "omega4_", "N_ne_", "preamble", "Semantics", "_eq_card", "_iff"]:
    if bad in pc.split(":=", 1)[1]: die("alias: paper_claim_h2k mentions %s" % bad)
if not re.search(r"theorem intended_correspondence_h2k\s*:\s*formal_claim_h2k\s*↔\s*paper_claim_h2k", ic):
    die("correspondence-type")
body = ic.split(":=", 1)[1]
if re.search(r"\bIff\.rfl\b|^\s*rfl\s*$|by\s+rfl\b|by\s+exact\s+rfl\b|\bIff\.of_eq\b", body, re.M): die("rfl-correspondence")
if "intended_correspondence_h2k.mp" not in tl or not re.search(r"theorem theorem_h2k\s*:\s*paper_claim_h2k", tl):
    die("public-theorem-not-via-mp")
prov = lock["paperClaim"]["provenance"]
paper = open(prov["paper"], encoding="utf-8").read()
psha = hashlib.sha256(open(prov["paper"], "rb").read()).hexdigest()
if psha != prov["sha256"]: die("paper-sha256 %s != lock %s" % (psha, prov["sha256"]))
if prov["sha256"] not in sem: die("paper-sha256-not-in-SemanticsH2K")
if not prov["quote"]: die("missing-quote")
for line in prov["quote"]:
    if line not in paper: die("quote-not-in-paper: " + line)
    if line not in sem: die("quote-not-in-SemanticsH2K: " + line)
for key, src in [("paperClaim", pc), ("formalClaim", fc), ("correspondence", ic), ("publicTheorem", tl)]:
    if sha(src) != lock[key]["sourceSha256"]: die("hash-%s %s != lock %s" % (key, sha(src), lock[key]["sourceSha256"]))
print("static checks (H2K): PASS")
print("paper_claim_h2k (locked):"); print(pc)
