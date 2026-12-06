# SageMath Check（退避）: 根 −1+s の表示と、根 −1+s は正であること

**対象ラベル**: なし（本文の主張「根 −1+s の表示」「根 −1+s は正である」を参照用ノート `notes/fisher-zero-unused-claims.ts` へ移したので、行別検算をここへ退避した。前提の `_plus_mem_prelude.sage` は `sagemath/check/self-dual-root-positive/` に残っている）

## 根 −1+s の表示の行別検算

表示の係数対は、根の `QQbar` の値を両埋込みの二次数体へ逆変換して抽出する。期待する `(-1,1)` は抽出に使わず、表示一意性の行の右辺との比較だけに使う。包含写像を `j`、二つの体の一を `one_q` と `one_k` と書く。

| ファイル | 本文の行 | 状態 | 件数 |
|---|---|---|---|
| `check_plus_rep_root_membership.sage` | 根の二次体への所属 | PASS | 2 |
| `check_plus_rep_coefficient_membership.sage` | 表示の有理数対への所属 | PASS | 2 |
| `check_plus_rep_reconstruction.sage` | 表示写像による値の復元 | PASS | 2 |
| `check_plus_rep_map_one.sage` | 包含の一保存 | PASS | 2 |
| `check_plus_rep_map_neg.sage` | 包含の負号保存 | PASS | 2 |
| `check_plus_rep_unit_product.sage` | 左単位元の挿入 | PASS | 2 |
| `check_plus_rep_map_one_product.sage` | 一の包含像への置換 | PASS | 2 |
| `check_plus_rep_unique.sage` | 表示一意性による係数対の一致 | PASS | 2 |

2026-10-24: 二所属・六等号を行別8本で両平方根について検算し、通過した。Lean の独立な具体版と必要十分版も、表示復元・包含保存・左単位元・係数一意性の同じ鎖に対応する。対応する具体版・必要十分版・導出版の Lean ビルドと、既存 `check.sage` の両根・一意性98組の回帰検算も通過した。

```sh
for f in sagemath/check/self-dual-root-positive/check_plus_rep_*.sage; do
  sage "$f" || exit
done
```


## 根 −1+s は正であることの行別検算

根の値を各平方根の埋込みを持つ二次数体へ逆変換し、表示対を独立に取り出す。本文の三所属、符号の二鎖、平方の比較鎖、正錐の第三条件を一行一ファイルで検査する。順序の比較はすべて有理数上で行い、代数的数の実数順序へ置き換えない。

| ファイル | 本文の行 | 状態 | 件数 |
|---|---|---|---|
| `check_plus_positive_root_membership.sage` | 根の二次体への所属 | PASS | 2 |
| `check_plus_positive_representation_membership.sage` | 表示対の有理数対への所属 | PASS | 2 |
| `check_plus_positive_coefficient_membership.sage` | 各係数の有理数への所属 | PASS | 2 |
| `check_plus_positive_negative_coefficient.sage` | 第一係数の表示 | PASS | 2 |
| `check_plus_positive_negative_comparison.sage` | 負の一と零の比較 | PASS | 2 |
| `check_plus_positive_positive_comparison.sage` | 零と一の比較 | PASS | 2 |
| `check_plus_positive_positive_coefficient.sage` | 第二係数の表示 | PASS | 2 |
| `check_plus_positive_square_substitution.sage` | 第一係数の平方への代入 | PASS | 2 |
| `check_plus_positive_square_sign.sage` | 二つの負号の積 | PASS | 2 |
| `check_plus_positive_square_unit.sage` | 一の平方の整理 | PASS | 2 |
| `check_plus_positive_square_comparison.sage` | 一と二の比較 | PASS | 2 |
| `check_plus_positive_double_unit.sage` | 二に右単位元を挿入 | PASS | 2 |
| `check_plus_positive_double_square_unit.sage` | 一の平方を挿入 | PASS | 2 |
| `check_plus_positive_double_substitution.sage` | 第二係数の平方への置換 | PASS | 2 |
| `check_plus_positive_double_associativity.sage` | 積の結合律 | PASS | 2 |
| `check_plus_positive_cone_membership.sage` | 正錐の第三条件による所属 | PASS | 2 |

2026-10-24: 新規16本を両平方根で検算して通過した。既存41本の行別検算と統合検算（表示一意性98組）を含む計58本も通過した。

実行方法は上記の `check*.sage` 一括実行と同じ。有限検算は一般証明の代わりではない。

