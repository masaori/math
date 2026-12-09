# SageMath Check: 正の有理数の対数は単射である

## 対象

**対象ラベル**: `claim_rational_log_injective`

- 実行日: 2026-12-09
- 状態: PASS（6561 件）
- 帰属: `ZZ`/`QQ` と素因数分解による厳密計算。浮動小数点は使わない。

| 検算 | 対象ラベル | 状態 |
|---|---|---|
| `check_subtraction_definition.sage` | `claim_rational_log_injective` | PASS（整数多項式恒等式） |
| `check_associate_negative_and_middle.sage` | `claim_rational_log_injective` | PASS（整数多項式恒等式） |
| `check_commute_negative_and_middle.sage` | `claim_rational_log_injective` | PASS（整数多項式恒等式） |
| `check_associate_first_and_middle.sage` | `claim_rational_log_injective` | PASS（整数多項式恒等式） |
| `check_associate_inverse_pair.sage` | `claim_rational_log_injective` | PASS（整数多項式恒等式） |
| `check_additive_inverse.sage` | `claim_rational_log_injective` | PASS（整数多項式恒等式） |
| `check_additive_identity.sage` | `claim_rational_log_injective` | PASS（整数多項式恒等式） |

## 検査内容

1 以上の整数 9 個から作った表示 $a/b$ の 81 組どうし（6561 組）について、証明の一続きの計算の各行
（指数の加法性、$w_p$ の移項を一操作ずつ、仮定 $\log q=\log q'$ の素数ごとの読み替え、有限積表示、有理数の約分）を
素数ごとに確かめる。有理数の約分は、乗法単位元の挿入・分数の乗法・乗法単位元の除去を別々に検査する。
$\log q=\log q'\iff q=q'$ も全件検査する。

## 実行方法

```sh
cd exact-solution-of-2d-ising-model-lambda
sage sagemath/check/rational-log-injective/check.sage
```
