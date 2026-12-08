# 多項式の有限和の積の添字写像展開の行別検算

**対象ラベル**: `claim_polynomial_product_of_sums`

本文の等号を各1ファイルへ対応させる（最後の、選択集合が全て同じ場合の二等号は `check_conclusion_functions.sage` にまとめる）。円分体 $\mathbb Q(\zeta_8)[x]$ で多項式として比較し、値の代入や浮動小数点を使わない。添字集合 $\mathcal A$ の大きさは0〜3、選択集合 $\mathcal B_i$ の大きさの決め方は全て同じ大きさ0〜3の4通りと、添字ごとに違う3通り（$(i+1)\bmod4$、$(3-i)\bmod4$、$(2i+2)\bmod4$。途中の空集合を含む）、係数族は零を含む定数・非有理係数の二次式・符号と非有理根を含む積の3種類（計84入力）。帰納段では全ての部分集合と追加点を取り、両逆写像と重みは全写像を列挙する。空集合・空の値域・途中の位置への挿入も含む。

この有限検算は一般の主張の証明ではない。一般の有限集合に対する証明は本文と Lean の帰納法にある。

| ファイル | 本文の等号 | 状態 | 結果 |
|---|---|---|---|
| `check_empty_product.sage` | 空積の値 | PASS | 84 等式 |
| `check_empty_function_unique.sage` | 空写像の一意性 | PASS | 84 等式 |
| `check_empty_weight.sage` | 空写像の重み | PASS | 84 等式 |
| `check_split_insert_definition.sage` | 値と制限への分解 | PASS | 1176 等式 |
| `check_split_insert_new_value.sage` | 追加点の値 | PASS | 1176 等式 |
| `check_split_insert_restriction.sage` | 元の写像への制限 | PASS | 1176 等式 |
| `check_insert_split_new_definition.sage` | 逆向きの追加点での分解 | PASS | 1176 等式 |
| `check_insert_split_new_value.sage` | 逆向きの追加点での値 | PASS | 1176 等式 |
| `check_insert_split_old_definition.sage` | 逆向きの旧点での分解 | PASS | 1404 等式 |
| `check_insert_split_old_value.sage` | 逆向きの旧点での値 | PASS | 1404 等式 |
| `check_insert_split_old_restriction.sage` | 制限写像の評価 | PASS | 1404 等式 |
| `check_weight_definition.sage` | 拡張した写像の重みの定義 | PASS | 1176 等式 |
| `check_weight_factor.sage` | 追加点の因子の分離 | PASS | 1176 等式 |
| `check_weight_insert_values.sage` | 挿入写像の追加点での値 | PASS | 1176 等式 |
| `check_weight_insert_old_values.sage` | 挿入写像の元の点での値 | PASS | 1176 等式 |
| `check_weight_original.sage` | 元の写像の重み | PASS | 1176 等式 |
| `check_induction_product_insert.sage` | 帰納段の有限積の分離 | PASS | 357 等式 |
| `check_induction_hypothesis.sage` | 帰納法の仮定の代入 | PASS | 357 等式 |
| `check_induction_sum_mul.sage` | 左因子の和の分配 | PASS | 357 等式 |
| `check_induction_mul_sum.sage` | 右因子の和の分配 | PASS | 357 等式 |
| `check_induction_product_index.sage` | 直積による添字付け | PASS | 357 等式 |
| `check_induction_weight.sage` | 拡張写像の重みへの置換 | PASS | 357 等式 |
| `check_induction_reindex.sage` | 全単射による再添字付け | PASS | 357 等式 |
| `check_conclusion_induction.sage` | 全体集合への帰納法の適用 | PASS | 84 等式 |
| `check_conclusion_weight.sage` | 結論の重みの定義 | PASS | 84 等式 |
| `check_conclusion_functions.sage` | 選択集合が全て同じ場合の和の書換えと写像集合への書換え | PASS | 96 等式 |

各ファイルは `sage <ファイル>` で個別に実行できる。一括実行はこのディレクトリで次を使う。

```sh
sage -c 'from pathlib import Path
for check_path in sorted(Path(".").glob("check_*.sage")):
    __file__ = str(check_path.resolve())
    load(__file__)'
```

2026-10-10 実行: 全25本、計11580等式が PASS。初回の一括実行と個別実行は、Sage CLI の `__file__` が入力ファイルを指さず、共通定義の読込前に ERROR となった。一括ランナーでパスを明示し、個別実行では `sys.argv[0]` から入力の所在を得るようにした。検算の式・入力・判定は変えていない。

現在の本文の全26本は、追加点と元の点への代入を別々に検算する。
