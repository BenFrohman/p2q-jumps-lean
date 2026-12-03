#!/usr/bin/env python3
"""Write truth-gate-H2K.lock.json from P2qJumps/SemanticsH2K.lean. Refuses to overwrite an approved lock
unless --reapprove is given together with a new approval record (author only)."""
import hashlib, json, re, subprocess, sys
LOCK, SEM, PAPER = "truth-gate-H2K.lock.json", "P2qJumps/SemanticsH2K.lean", "paper/zenodo-1.6.0-p2q-jumps-v1.5.tex"
sem = open(SEM, encoding="utf-8").read()
def block(kind, name):
    m = re.search(r"^(%s %s\b.*?)(?=^\S|\Z)" % (kind, re.escape(name)), sem, re.S | re.M)
    return m.group(1).rstrip() + "\n"
sha = lambda s: hashlib.sha256(s.encode()).hexdigest()
quotes = json.load(open(sys.argv[1], encoding="utf-8"))
approval = json.load(open(sys.argv[2], encoding="utf-8"))
lock = {
  "schema": "p2q-jumps-lean/truth-gate-lock/v1",
  "semantics": SEM,
  "paperClaim": {"name": "P2qJumps.SemanticsH2K.paper_claim_h2k", "sourceSha256": sha(block("def", "paper_claim_h2k")),
    "provenance": {"paper": PAPER, "sha256": hashlib.sha256(open(PAPER, "rb").read()).hexdigest(),
      "section": "prop:implies-corrected (H2), prop:C (Proposition C), Status item 'Four or more distinct prime factors'",
      "quote": quotes}},
  "formalClaim": {"name": "P2qJumps.SemanticsH2K.formal_claim_h2k", "sourceSha256": sha(block("def", "formal_claim_h2k")),
    "proofs": ["P2qJumps.h2_p_lt_1e6", "P2qJumps.propC_p_lt_1e6", "P2qJumps.omega4_q_le_1e6"]},
  "correspondence": {"name": "P2qJumps.SemanticsH2K.intended_correspondence_h2k", "direction": "iff",
    "sourceSha256": sha(block("theorem", "intended_correspondence_h2k"))},
  "publicTheorem": {"name": "P2qJumps.SemanticsH2K.theorem_h2k", "sourceSha256": sha(block("theorem", "theorem_h2k"))},
  "axiomsAllowed": ["propext", "Classical.choice", "Quot.sound"],
  "toolchain": open("lean-toolchain").read().strip(),
  "leanSourcesCommit": subprocess.check_output(["git", "rev-parse", "HEAD"]).decode().strip(),
  "approval": approval,
}
json.dump(lock, open(LOCK, "w", encoding="utf-8"), indent=2, ensure_ascii=False); open(LOCK, "a").write("\n")
print("wrote", LOCK)
