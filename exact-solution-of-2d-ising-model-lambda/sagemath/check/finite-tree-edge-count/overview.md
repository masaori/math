# 有限木の辺の個数

**対象ラベル**: `claim_finite_tree_edge_count`

| ファイル | 検証内容 | 状態 |
|---|---|---|
| `check_root_edge_bijection.sage` | 根以外の頂点と最初の辺の全単射 | PASS（2026-12-12 再実行、14 個の有限木） |
| `check_edge_end_cases.sage` | 全射の段: 辺 $\{x,y\}$ で、$P_x$ が $y$ を通らなければ $y$ の路は $y$ の後に $P_x$ を続けた列、通れば $y$ の路は $P_x$ の $y$ から後の部分で $x$ を通らず、$x$ の路は $x$ の後に $y$ の路を続けた列 | PASS（2026-12-12 実行、25 個の有限木・向き付き辺 234 本） |
| `check_cardinality.sage` | 本文の二つの個数の等式 | PASS（2026-12-12 再実行、14 個の有限木） |

`check.sage` は三つを実行する。
