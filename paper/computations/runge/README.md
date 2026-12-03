# Runge squeeze for the narrow Hensel strip (computational verification)

Computational verification (Python 3 / SymPy, exact integer arithmetic), not a Lean proof.
The Lean proof is `P2qJumps/HenselStripRunge.lean`, which needs no finite search.

- `verify2.py` → `verify2_out.txt`: expansion identity of `L(r-d)`; `disc(P_{4,m}) ≠ 0` for `m = 1..45`;
  per-m squeeze cutoffs for Ben's `b_m` (floor = Lean `Int` division, and nearest); integer zeros of `9Δ_m - Q_m^2`;
  all integer solutions with `1 ≤ m ≤ 45`, `1 ≤ d ≤ 4492`.
- `gen2.py`: generates `P2qJumps/HenselStripRunge.lean` (per-m windows `a = Q_m` or `Q_m - 1`).
