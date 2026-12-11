# 変換後の端末行列の反対称性の検算

**対象ラベル**: `claim_gauged_terminal_matrix_skew`

**実行状態**: 全37行別ファイルと統合検算が PASS。

本文の表示式37行を1ファイルずつ検査し、計628,992等式が一致した。二つの係数の反対称性までの行（重み・符号・反転辺・方向位相・補助係数）と、方向表・条件の対称性・条件付き係数の補助検算は `gauged-terminal-coefficient-skew` へ移した。この検算の `construction.sage` はそちらからも読む。

辺長一・二・三、四つのねじれ、四つの原始八乗根の全48例を、円分体 `CyclotomicField(8)` とその一変数多項式環で計算する。行列は格子の端点から Kac–Ward 行列、反転行列、対角行列を作って直接掛け、全25,088成分の反対称性と零対角を確認する。辺長一で二条件が同時に真になる64成分でも、二つの寄与を独立に残す。有限例の検算であり、任意の辺長の証明は本文と Lean が担う。

```sh
sage sagemath/check/gauged-terminal-matrix-skew/check.sage
```

`check.sage` は全行別ファイルを読み、最後に行列全体を比較する。`construction.sage` は定義からの検算例と各計算鎖を用意する（下流の検算はこれだけを読む）。

| ファイル | 本文の計算 | 結果 |
|---|---|---|
| `check_long_true_condition.sage` | 反転辺である場合：条件の分岐を代入 | PASS・896等式 |
| `check_long_true_one_product.sage` | 反転辺である場合：一との積 | PASS・896等式 |
| `check_long_true_coefficient.sage` | 反転辺である場合：係数の定義へ戻す | PASS・896等式 |
| `check_long_false_condition.sage` | 反転辺でない場合：条件の分岐を代入 | PASS・24,192等式 |
| `check_long_false_zero_product.sage` | 反転辺でない場合：零との積 | PASS・24,192等式 |
| `check_long_false_zero_embedding.sage` | 反転辺でない場合：包含は零を保つ | PASS・24,192等式 |
| `check_long_false_coefficient.sage` | 反転辺でない場合：係数の定義へ戻す | PASS・24,192等式 |
| `check_short_true_condition.sage` | 始点一致・相異の条件が真の場合：条件の分岐を代入 | PASS・2,688等式 |
| `check_short_true_multiply_embedding.sage` | 始点一致・相異の条件が真の場合：包含は積を保つ | PASS・2,688等式 |
| `check_short_true_coefficient.sage` | 始点一致・相異の条件が真の場合：係数の定義へ戻す | PASS・2,688等式 |
| `check_short_false_condition.sage` | 始点一致・相異の条件が偽の場合：条件の分岐を代入 | PASS・22,400等式 |
| `check_short_false_zero_product.sage` | 始点一致・相異の条件が偽の場合：零との積 | PASS・22,400等式 |
| `check_short_false_zero_embedding.sage` | 始点一致・相異の条件が偽の場合：包含は零を保つ | PASS・22,400等式 |
| `check_short_false_coefficient.sage` | 始点一致・相異の条件が偽の場合：係数の定義へ戻す | PASS・22,400等式 |
| `check_entry_known_entry.sage` | 二つの寄与への成分分離：既知の成分式 | PASS・25,088等式 |
| `check_entry_distribute.sage` | 二つの寄与への成分分離：分配則 | PASS・25,088等式 |
| `check_entry_associate_left.sage` | 二つの寄与への成分分離：左へ結合 | PASS・25,088等式 |
| `check_entry_commute.sage` | 二つの寄与への成分分離：乗法の交換 | PASS・25,088等式 |
| `check_entry_associate_right.sage` | 二つの寄与への成分分離：右へ結合 | PASS・25,088等式 |
| `check_entry_long_coefficient.sage` | 二つの寄与への成分分離：反転辺の寄与を代入 | PASS・25,088等式 |
| `check_entry_short_coefficient.sage` | 二つの寄与への成分分離：始点一致の寄与を代入 | PASS・25,088等式 |
| `check_skew_separated_entry.sage` | 成分の反対称性：分離した成分式 | PASS・25,088等式 |
| `check_skew_long_sign.sage` | 成分の反対称性：反転辺の係数の負号 | PASS・25,088等式 |
| `check_skew_short_sign.sage` | 成分の反対称性：始点一致の係数の負号 | PASS・25,088等式 |
| `check_skew_long_negation_embedding.sage` | 成分の反対称性：左の負号を包含の外へ | PASS・25,088等式 |
| `check_skew_short_negation_embedding.sage` | 成分の反対称性：右の負号を包含の外へ | PASS・25,088等式 |
| `check_skew_negative_product.sage` | 成分の反対称性：負号と積 | PASS・25,088等式 |
| `check_skew_subtract_negative.sage` | 成分の反対称性：減法を加法へ | PASS・25,088等式 |
| `check_skew_negative_sum.sage` | 成分の反対称性：和の加法逆元 | PASS・25,088等式 |
| `check_skew_subtract_definition.sage` | 成分の反対称性：加法を減法へ | PASS・25,088等式 |
| `check_skew_reverse_entry.sage` | 成分の反対称性：二辺を交換した成分式 | PASS・25,088等式 |
| `check_diagonal_known_entry.sage` | 対角成分の零：既知の成分式 | PASS・896等式 |
| `check_diagonal_no_fixed_point.sage` | 対角成分の零：反転写像に不動点なし | PASS・896等式 |
| `check_diagonal_distinct_condition.sage` | 対角成分の零：同じ辺は相異ならない | PASS・896等式 |
| `check_diagonal_inner_zero_product.sage` | 対角成分の零：内側の零との積 | PASS・896等式 |
| `check_diagonal_subtract_zero.sage` | 対角成分の零：零の減法 | PASS・896等式 |
| `check_diagonal_outer_zero_product.sage` | 対角成分の零：外側の零との積 | PASS・896等式 |
