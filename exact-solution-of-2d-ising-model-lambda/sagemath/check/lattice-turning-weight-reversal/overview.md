# SageMath Check: 逆順の組の回転の重みの符号反転

**対象ラベル**: `claim_lattice_turning_weight_reversal`

$a,b\in\{-3,\ldots,3\}^2$ の 2,401 組で、本文の式変形 $\vartheta(b,a)=b_2a_1-b_1a_2=a_1b_2-a_2b_1=-(a_2b_1-a_1b_2)=-\vartheta(a,b)$ を一等号一ファイルで確かめる。値は全て `ZZ` にある。この有限検算は一般の整数ベクトルについての証明ではない。構成は `sagemath/_shared/parallel-staircase-construction.sage` を使う。

## 行別の対応

| ファイル | 本文の式ペア・確認対象 | 状態 | 検査件数 |
|---|---|---|---:|
| `check_swapped_expansion.sage` | $\vartheta(b,a)=b_2a_1-b_1a_2$ | PASS | 2,401 |
| `check_swapped_commutation.sage` | $b_2a_1-b_1a_2=a_1b_2-a_2b_1$ | PASS | 2,401 |
| `check_swapped_negation.sage` | $a_1b_2-a_2b_1=-(a_2b_1-a_1b_2)$ | PASS | 2,401 |
| `check_swapped_fold.sage` | $-(a_2b_1-a_1b_2)=-\vartheta(a,b)$ | PASS | 2,401 |

SageMath（`micromamba run -n sage sage`）で全 4 ファイルを実行し、すべて通過した。

## 実行方法

```sh
sage sagemath/check/lattice-turning-weight-reversal/check.sage
```
