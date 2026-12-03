# historical/

Files kept unchanged for the record. They are not Lean modules of this package and are not built.

## Curve3936b1/HeightBox.lean.orig

Byte-identical copy of `Curve3936b1/HeightBox.lean` as merged to main in #23 (sha256 in the commit
that moved it). It is stored with the `.orig` extension so that the repository's coverage check,
which requires every tracked `.lean` file to be built, does not need a skip list.

The file states `heightBoxCheck = true`: that a³ - a²d² - 12d⁶ is never a perfect square for
1 ≤ d ≤ 14 and d² < a ≤ 204. That is false. The squares are exactly

| d | a | a³ - a²d² - 12d⁶ |
|---|---|---|
| 1 | 4 | 36 = 6² |
| 2 | 16 | 2304 = 48² |
| 3 | 36 | 26244 = 162² |
| 3 | 37 | 29584 = 172² |
| 4 | 64 | 147456 = 384² |
| 5 | 100 | 562500 = 750² |
| 6 | 144 | 1679616 = 1296² |
| 6 | 148 | 1893376 = 1376² |
| 7 | 196 | 4235364 = 2058² |

(d, a) = (1, 4) is the integral point (4, 6); (3, 37) is x = 37/9 = x(2·(4, 6)). The file also did
not compile (`Int.ofNat` applied to an `Int`). The proved replacement is
`Curve3936b1/HeightBoxSquares.lean` (`Curve3936b1.HeightBoxSquares.heightBox_squares`).

Copyright (c) 2026 Benjamin Stanley Frohman. Apache License 2.0.
