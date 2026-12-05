# 状態台帳

一般有限グラフの研究の状態は、この台帳だけで持つ（双曲曲面プロジェクト側で二重に持たない）。
回ごとの記録はリポジトリに置かない。この台帳には、いまの状態だけを書き換えて置く。

## 現在の研究対象

2026-09-05 に、README の分配多項式の識別能力を調べるため、
[固定入力と終了条件](next-research-target.md)の有限探索を研究対象に採用した。

| 作業 | 依存 | 状態 | 完了条件 |
| --- | --- | --- | --- |
| 頂点一から五の同型類と分配多項式の識別限界 | 全スピン和と全頂点置換 | done | 三十一同型類を全件計算。非同型一致八組と全置換証明書を保存 |

結果は[探索結果と有限証明書](../research/partition-collisions/README.md)にある。

- 四頂点の星と道は非同型で、同じ分配多項式 `2+6x+6x^2+2x^3` を持つ。
- 一致対は、頂点数一から三では無く、四では一組、五では七組ある。
- 同じ分配多項式からは同じ Fisher 零点と重複度が決まるので、零点の対称式や冪和を増やしてもこの二グラフは区別できない。
- 検証は、Python 整数による七百七十二入力の再計算、八百六十四置換の非同型証明書、五つの改変拒否試験までである。
- 数学本文への昇格はしていない。SageMath の行別検算、Lean 具体版・必要十分版は無い。

現在の研究対象に未達項目はない。

## 次の対象

次の対象は決まっていない。候補として二つが記録されているが、どちらも採用されていない。

- 四頂点の星と道の一致例を本文の主張へ昇格し、記述・SageMath・Lean 具体版・Lean 必要十分版の四層で検証する。
- 分配多項式に含まれない別の有限な識別情報を問う。分配多項式から決まる量を増やしても、星と道は区別できないためである。

次の対象は、README の目的から導ける有限な入力と完了条件を持つものに限る。
採用されるまで、新しい定義・主張・定理、既存証明の細分化、冪数や頂点数を増やした探索を足さない。
係数で決まる量の冪数だけを増やす作業へは戻さない。

## 研究上の決定

- 2026-08-29 の人の指示は、目標のないまま新規証明を増やしていた場合に、新規証明を止めて既存成果を二章へ整理する、という条件付きの指示である。これに従い、既存の 74 ラベルを二章へ整理した。
- 2026-09-05 の人の指示は、README の目的から導ける有限な次の対象と完了条件を具体化する、というものである。これに従い、上の「現在の研究対象」を採用した。
- 二つの人の指示の出どころは、リポジトリ直下の[研究停止の元指示と復旧条件](../../../docs/tasks/research-recovery-context.md)にある。
- 一般有限グラフの新しい定義・主張・定理と Fisher 零点の一般論は、このプロジェクトの正本へ書く。
- Fisher 零点そのものは `Qbar` の元とし、数値描画・距離・集積は `C` への脱出として別ブロックへ分ける。

## セクション台帳

本文の正本は `structured-latex/content/main-text.ts` で、二章十四節、74 ラベル（定義 16、主張 4、定理 54）を持つ。
各層の状態は次のとおりである。

- 記述: 全十四節で済んでいる。各節の入力・出力と中心の定義・定理は、本文の正規構造が指定している。
- SageMath: 56 の検算ディレクトリが対象ラベルを宣言し、`overview.md` の状態は全て PASS である。54 の定理すべてと、定義の一つ（代数的評価点における Fisher 零点差の逆数和）が対応を持つ。
- Lean 具体版・Lean 必要十分版: `lean/` が無く、全ラベルで未着手である。

| 章 | 節 | ラベル数 | 中心の定義・定理（ラベル） | SageMath の対応 |
| --- | --- | --- | --- | --- |
| 数学的道具立て | 有限グラフの入力 | 2 | `def_finite_graph_input` | 定義だけで、対応なし |
| 数学的道具立て | 辺部分集合の偶奇と多項式 | 3 | `def_even_edge_subset`、`def_even_subgraph_polynomial` | 定義だけで、対応なし |
| 有限グラフ上の Ising 模型・分配多項式と Fisher 零点 | スピンと配位 | 7 | `def_spin_configuration_set`、`claim_single_vertex_spin_flip_involution` | 主張 `claim_single_vertex_spin_flip_involution`・`claim_spin_reversal_integer_realization` に対応なし |
| 同上 | 破れ辺と Ising 分配多項式 | 6 | `def_ising_partition_polynomial`、`claim_partition_polynomial_coefficient_expansion`、`theorem_partition_polynomial_coefficient_evenness` | 定理は対応あり。主張 `claim_partition_polynomial_coefficient_expansion`・`claim_partition_polynomial_value_at_one` に対応なし |
| 同上 | 特別値 −1 と奇接続辺数 | 5 | `theorem_root_minus_one_characterizes_odd_incident_edge_count` | 全て対応あり |
| 同上 | 次数とカット | 2 | `theorem_partition_polynomial_degree_maximum_cut_size` | 全て対応あり |
| 同上 | Fisher 零点の対称式と係数 | 14 | `theorem_fisher_zero_elementary_symmetric_coefficient_ratio`、`theorem_fisher_zero_power_sum_newton_recurrence`、`theorem_reciprocal_fisher_zero_elementary_symmetric_coefficient_ratio`、`theorem_reciprocal_fisher_zero_power_sum_newton_recurrence` | 全て対応あり |
| 同上 | 全辺を横切る二分割の特徴付け | 4 | `theorem_coefficient_symmetry_characterizes_full_cut`、`theorem_partition_polynomial_reciprocity_characterizes_full_cut` | 全て対応あり |
| 同上 | 全辺二分割と Fisher 零点の逆数対称性 | 7 | `theorem_full_cut_fisher_zero_reciprocal_multiplicity` | 全て対応あり |
| 同上 | 評価点における Fisher 零点差積 | 6 | `theorem_fisher_zero_algebraic_shifted_product_coefficient_ratio`、`theorem_fisher_zero_algebraic_shifted_product_evaluation_quotient` | 全て対応あり |
| 同上 | 評価点における Fisher 零点差の逆数冪和 | 4 | `def_fisher_zero_algebraic_shifted_reciprocal_sum`、`theorem_fisher_zero_algebraic_shifted_reciprocal_sum_coefficient_ratio`、`theorem_fisher_zero_algebraic_shifted_reciprocal_square_sum_coefficient_ratio`、`theorem_fisher_zero_algebraic_shifted_reciprocal_cube_sum_coefficient_ratio` | 全て対応あり |
| 同上 | 正の有理評価の単調性と順序反映 | 5 | `theorem_partition_polynomial_positive_rational_evaluation_strict_monotonicity` | 全て対応あり |
| 同上 | 正の有理評価と全配位数の比較 | 6 | `theorem_partition_polynomial_positive_rational_evaluation_equal_configuration_count`、`theorem_partition_polynomial_positive_rational_evaluation_strictly_below_configuration_count`、`theorem_partition_polynomial_positive_rational_evaluation_strictly_above_configuration_count` | 全て対応あり |
| 同上 | 形式的高温展開 | 3 | `def_formal_edge_weight_sum`、`theorem_formal_high_temperature_expansion` | 定理は対応あり。定義は対応なし |

`docs/tasks/` の作業指示書（`fisher-zero-*.md`・`reciprocal-fisher-zero-*.md`）が指す定理は、
全て本文にあり、同じ名前の SageMath 検算ディレクトリを持つ。

## 実行待ち

具体的な実行待ちはない。
