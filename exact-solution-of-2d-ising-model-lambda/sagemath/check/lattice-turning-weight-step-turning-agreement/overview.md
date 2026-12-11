# SageMath Check: 単位歩の閉じた非後退列での循環総回転数と回転の重みの循環隣接和

**対象ラベル**: `claim_lattice_turning_weight_step_turning_agreement`

回転の重み $\vartheta$ の三場合（直進・左回転・右回転）を四つの単位歩で照合し、方向番号の差で定めた一歩の回転数と全 12 組の非後退対で一致することを確かめる。続けて、長さ $n=1,\ldots,6$ の単位歩の列のうち隣接する歩（末歩と始歩の対を含む）が逆向きでないもの全てについて、方向番号で数えた循環総回転数が $\vartheta$ の内部和と末歩から始歩への項の和に等しいことを確かめる。値は全て `ZZ` にあり、実数と浮動小数点を使わない。この有限検算は一般の長さについての証明ではない。構成は `sagemath/_shared/parallel-staircase-construction.sage` を使う。

## 行別の対応

| ファイル | 本文の式ペア・確認対象 | 状態 | 検査件数 |
|---|---|---|---:|
| `check_turn_case_straight.sage` | $\vartheta(u,u)=0$ | PASS | 4 |
| `check_turn_case_positive.sage` | $\vartheta(u,(u_2,-u_1))=1$ | PASS | 4 |
| `check_turn_case_negative.sage` | $\vartheta(u,(-u_2,u_1))=-1$ | PASS | 4 |
| `check_turn_table.sage` | $\vartheta(u,v)=\tau(u,v)$ を方向番号の差と照合 | PASS | 12 |
| `check_reversal_direction_negation.sage` | $d(v)=d(u)+\bar2\Rightarrow v=-u$（射影が非後退であることの段） | PASS | 16 |
| `check_cyclic_agreement.sage` | $t_\circ(R)=\sum_{s=0}^{n-2}\vartheta(u_s,u_{s+1})+\vartheta(u_{n-1},u_0)$ | PASS | 1,104 |

SageMath（`micromamba run -n sage sage`）で全 6 ファイルを実行し、すべて通過した。

## 実行方法

```sh
sage sagemath/check/lattice-turning-weight-step-turning-agreement/check.sage
```
