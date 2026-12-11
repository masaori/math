# 辺の重複がない閉歩道の位相と二次符号

**対象ラベル**: `claim_edge_distinct_walk_quadratic_sign`

| 検証 | 内容 | 状態 |
|---|---|---|
| `check.sage` | 辺長二・長さ八以下の閉歩道1040本を横断消去と接触点分割で還元し、四つのスピン構造について二次符号の各合成式と最終式を円分体で照合 | PASS（2026-10-28） |

一般の辺長は本文の二つの帰納法と二次符号の加法則が担う。Lean 二版（具体版 `edgeDistinctWalk_quadraticSign`、必要十分版、導出版）は済んでいる。 二次符号の加法則は `walk-family-quadratic-sign-product` が照合する。
