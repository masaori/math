# 変換後の端末行列の長い係数と短い係数の反対称性の検算

**対象ラベル**: `claim_gauged_terminal_coefficient_skew`

**実行状態**: 全51行別ファイルと統合検算が PASS。

本文の表示式41行を1ファイルずつ検査し、計560,224等式が一致した。方向表・条件の対称性・条件付き係数の10ファイルは計128,256比較が一致した。例と計算鎖は `gauged-terminal-matrix-skew/construction.sage`（辺長一・二・三、四つのねじれ、四つの原始八乗根の全48例）を読む。統合検算は全例で長い係数と短い係数の行列が反対称であることを確かめる。有限例の検算であり、任意の辺長の証明は本文と Lean が担う。

```sh
sage sagemath/check/gauged-terminal-coefficient-skew/check.sage
```

| ファイル | 本文の計算 | 結果 |
|---|---|---|
| `check_weight_definition.sage` | 重みの整数冪表示：重みの定義 | PASS・25,088等式 |
| `check_weight_diagonal_gauge.sage` | 重みの整数冪表示：対角変換の定義 | PASS・25,088等式 |
| `check_weight_inverse_powers.sage` | 重みの整数冪表示：逆重みの二冪を結合 | PASS・25,088等式 |
| `check_weight_direct_powers.sage` | 重みの整数冪表示：重みの二冪を結合 | PASS・25,088等式 |
| `check_weight_inner_product.sage` | 重みの整数冪表示：内側の冪を結合 | PASS・25,088等式 |
| `check_weight_outer_product.sage` | 重みの整数冪表示：外側の冪を結合 | PASS・25,088等式 |
| `check_weight_integer_arithmetic.sage` | 重みの整数冪表示：整数指数の整理 | PASS・25,088等式 |
| `check_sign_parity.sage` | 符号の整数冪表示：ねじれ偶奇へ置換 | PASS・896等式 |
| `check_sign_integer_embedding.sage` | 符号の整数冪表示：整数からの包含 | PASS・896等式 |
| `check_sign_fourth_power.sage` | 符号の整数冪表示：四乗が負の一 | PASS・896等式 |
| `check_sign_power_product.sage` | 符号の整数冪表示：冪の乗法則 | PASS・896等式 |
| `check_reversal_weight_formula.sage` | 反転辺との重み：重みの整数冪を代入 | PASS・896等式 |
| `check_reversal_parity_invariance.sage` | 反転辺との重み：反転で偶奇不変 | PASS・896等式 |
| `check_reversal_cancel_parity.sage` | 反転辺との重み：偶奇の項を取消 | PASS・896等式 |
| `check_reversal_direction_table.sage` | 反転辺との重み：反転方向の表 | PASS・896等式 |
| `check_reversal_root_values.sage` | 反転辺との重み：零乗と四乗 | PASS・896等式 |
| `check_phase_equal_table.sage` | 同方向の重み付き位相：方向位相の表 | PASS・16等式 |
| `check_phase_equal_zero_product.sage` | 同方向の重み付き位相：零との積 | PASS・16等式 |
| `check_phase_upper_table.sage` | 方向が増す場合の重み付き位相：方向位相の表 | PASS・24等式 |
| `check_phase_upper_power_addition.sage` | 方向が増す場合の重み付き位相：冪の加法則 | PASS・24等式 |
| `check_phase_upper_cancel_exponents.sage` | 方向が増す場合の重み付き位相：指数の取消 | PASS・24等式 |
| `check_phase_upper_zeroth_power.sage` | 方向が増す場合の重み付き位相：零乗 | PASS・24等式 |
| `check_phase_lower_table.sage` | 方向が減る場合の重み付き位相：方向位相の表 | PASS・24等式 |
| `check_phase_lower_power_addition.sage` | 方向が減る場合の重み付き位相：冪の加法則 | PASS・24等式 |
| `check_phase_lower_combine_exponents.sage` | 方向が減る場合の重み付き位相：指数を四へ整理 | PASS・24等式 |
| `check_phase_lower_fourth_power.sage` | 方向が減る場合の重み付き位相：四乗が負の一 | PASS・24等式 |
| `check_short_value_weight_formula.sage` | 短い対の補助係数：重みの整数冪を代入 | PASS・25,088等式 |
| `check_short_value_sign_formula.sage` | 短い対の補助係数：符号の整数冪を代入 | PASS・25,088等式 |
| `check_short_value_associate.sage` | 短い対の補助係数：乗法の結合 | PASS・25,088等式 |
| `check_short_value_power_addition.sage` | 短い対の補助係数：冪の加法則 | PASS・25,088等式 |
| `check_short_value_integer_arithmetic.sage` | 短い対の補助係数：整数指数の整理 | PASS・25,088等式 |
| `check_short_value_split_exponent.sage` | 短い対の補助係数：冪を二つへ分離 | PASS・25,088等式 |
| `check_short_value_associate_for_swap.sage` | 短い対の補助係数：交換前の結合 | PASS・25,088等式 |
| `check_short_value_commute.sage` | 短い対の補助係数：乗法の交換 | PASS・25,088等式 |
| `check_short_value_regroup.sage` | 短い対の補助係数：交換後の結合 | PASS・25,088等式 |
| `check_short_value_phase_value.sage` | 短い対の補助係数：方向位相の値を代入 | PASS・25,088等式 |
| `check_short_swap_value.sage` | 補助係数の交換：補助係数の値を代入 | PASS・25,088等式 |
| `check_short_swap_direction_sign.sage` | 補助係数の交換：方向交換の負号 | PASS・25,088等式 |
| `check_short_swap_negative_product.sage` | 補助係数の交換：負号と積 | PASS・25,088等式 |
| `check_short_swap_parity_sum.sage` | 補助係数の交換：偶奇の和を交換 | PASS・25,088等式 |
| `check_short_swap_reverse_value.sage` | 補助係数の交換：二辺を交換した係数へ戻す | PASS・25,088等式 |
| `check_aux_direction_sign_swap.sage` | 方向順序の符号は交換で反転する | PASS・64比較 |
| `check_aux_long_coefficient_skew.sage` | 反転辺の条件付き係数は反対称 | PASS・25,088比較 |
| `check_aux_long_condition.sage` | 反転辺という条件は交換で不変 | PASS・25,088比較 |
| `check_aux_phase_agreement.sage` | 反転辺からの位相と方向表が一致する | PASS・25,088比較 |
| `check_aux_phase_formula.sage` | 方向表と場合別の指数表示が一致する | PASS・64比較 |
| `check_aux_reversal_direction.sage` | 反転方向は二だけ進む | PASS・896比較 |
| `check_aux_reversal_exponent.sage` | 反転方向の代表から指数が零または四となる | PASS・896比較 |
| `check_aux_reversal_parity.sage` | 反転でねじれ偶奇は変わらない | PASS・896比較 |
| `check_aux_short_coefficient_skew.sage` | 始点一致の条件付き係数は反対称 | PASS・25,088比較 |
| `check_aux_short_condition.sage` | 同じ始点と相異の条件は交換で不変 | PASS・25,088比較 |
