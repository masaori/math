# SageMath Check: 同じ破れた辺の集合の二つの原像

## 対象

**対象ラベル**: `claim_same_broken_edges_equal_or_global_reversal`

## チェック一覧

| ファイル | 検証内容 | ステータス | 結果 |
|---|---|---|---|
| `check.sage` | $L=1,2,3$ の全配位を破れた辺の真偽値列で類別し、異なる二配位の各頂点で値が異なり、反転後の値と等しいこと | PASS | 2、16、512 配位を全数検査 |

## 備考

各 $L$ では配位を全数検査した。$L$ 全体については標本である。スピン値は `ZZ`、格子・辺・配位は有限集合だけで表し、浮動小数点と $\mathbb{R}/\mathbb{C}$ は使わない。

## 実行方法

```sh
micromamba run -n sage sage sagemath/check/same-broken-edges-two-preimages/check.sage
```
