# SageMath Check: 対数の加法性・冪の法則と Φ_L(1)

## 対象

**対象ラベル**: `claim_log_additive`, `claim_log_power`, `claim_free_entropy_at_one`
（structured-latex 側の安定識別子）

- 本文: `structured-latex/content/main-text.ts` の章「有限系の自由エントロピー」の主張
  「対数の加法性」「対数の冪の法則」「すべての配位を等しく数える点での自由エントロピー」
- 併せて使う定義: `def_prime_exponent` / `def_log_order_group` / `def_rational_log` /
  `def_finite_free_entropy` / `def_partition_polynomial` / `def_multiplicity`

### 何を確定させるための検証か

1. 正の有理点 10 個の全対（100 通り）について $\log(q_1q_2)=\log q_1+\log q_2$ を確かめる。
   $\Lambda$ の元は $\{p:w_p(q)\}$ の辞書として表し、加法は素数ごとの整数の加法として実装する
   （`def_log_order_group` どおり）。本文の第 7 の等号と結びにあたる「各素数で値が一致すること」も
   別途素数ごとに確かめる。
2. 同じ有理点と $k=0,\dots,7$ について $\log(q^k)=k\log q$ を確かめる。
   $k=0$ の場合（$\log1$ が $\Lambda$ の単位元であること）も単独で見る。
   $w_p(1)=w_p(1/1)=v_p(1)-v_p(1)$ の二つの等号を素数ごとに検算する。
3. $L=1,2,3$ について $Z_L(1)$ が多重度の総和かつ $2^{L^2}$ に等しいこと（本文の第 2–第 4 の等号）と、
   $\Phi_L(1)=L^2\ell_2$（本文の第 1・第 5–第 8 の等号）を確かめる。
   $\log2=\ell_2$（第 6–第 8 の等号）も単独で見る。

$Z_L(1)$ は分配多項式への代入から作り、比較相手の $2^{L^2}$ と多重度の総和は独立に作っている。

### 対数の加法性の整数式鎖

**対象ラベル**: `claim_log_additive`。
本文の指数の加法から有理数の指数の和への式鎖を、整数係数多項式の恒等式として各等号で検査する。

| 検査ファイル | 対応する等号 | 状態 | 結果 |
| --- | --- | --- | --- |
| `check_split_denominator.sage` | 分母の和の減法を分ける | PASS | 恒等式成立 |
| `check_negate_first_subtrahend.sage` | 最初の減法を負元の加法にする | PASS | 恒等式成立 |
| `check_associate_second_exponent.sage` | 後方の加法を結合する | PASS | 恒等式成立 |
| `check_commute_second_exponent.sage` | 中央の二項を交換する | PASS | 恒等式成立 |
| `check_associate_first_exponent.sage` | 前方の加法を結合する | PASS | 恒等式成立 |
| `check_restore_first_difference.sage` | 最初の負元の加法を減法に戻す | PASS | 恒等式成立 |
| `check_group_differences.sage` | 二つの差の和に結合する | PASS | 恒等式成立 |
| `check_log_coordinates.sage` | 指数和を対数の素数成分の和へ移す | PASS | 正の有理点 5 個の全対と関係する素数で厳密一致 |


### 計算の厳密性

すべて `ZZ` / `QQ` / `ZZ['x']` の厳密計算で行う。素因数分解は Sage の `factor` を使う。
**浮動小数点は使わない。** 本文がこの章で $\mathbb{R}$ へ脱出していないので、検証側にも脱出を
持ち込まない（$\log$ は素因数分解であって実対数ではなく、$\Lambda$ の元は整数の辞書である）。

## 実行

```sh
sage sagemath/check/free-entropy-additivity/check.sage
sage sagemath/check/free-entropy-additivity/check_zero_power_rational_representation.sage
sage sagemath/check/free-entropy-additivity/check_zero_power_exponent_definition.sage
sage sagemath/check/free-entropy-additivity/check_log_coordinates.sage
```

## 実行ステータスと結果

| 項目 | 状態 |
| --- | --- |
| 実行 | 2026-10-30 実行（SageMath、`__file__` を検証ファイルへ設定して実行） |
| 結果 | 全アサーション成立（有理点 10 個の全対、$k=0,\dots,7$、$L=1,2,3$） |
| 零乗の二等号 | PASS（$p<31$ の素数 10 個について厳密計算） |
| 対数の素数成分の等号 | PASS（正の有理点 5 個の全対、100 未満と因子の素数） |

$\Phi_L(1)$ の出力:

| $L$ | $Z_L(1)$ | $\Phi_L(1)$ |
| --- | --- | --- |
| 1 | $2$ | $\ell_2$ |
| 2 | $16$ | $4\ell_2$ |
| 3 | $512$ | $9\ell_2$ |

いずれも $L^2\ell_2$ と一致している。
