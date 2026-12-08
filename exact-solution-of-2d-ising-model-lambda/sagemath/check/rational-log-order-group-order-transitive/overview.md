# SageMath Check: 有理係数の対数順序群の順序の推移律

## 対象

**対象ラベル**: `claim_rational_log_order_group_order_transitive`

- 実行日: 2026-12-07
- 状態: PASS（216 ベクトル、三元の組 5062176 件（うち推移律の仮定を満たす 1703016 件）、代表 12 本の三つ組 1728 件）
- 帰属: `ZZ`/`QQ` と素因数分解による厳密計算。浮動小数点は使わない。

## 検査内容

素数 $2,3,5$ の各係数を $-1,-\tfrac12,0,\tfrac13,\tfrac12,\tfrac54$ から選ぶ有限台の有理係数ベクトル
$\lambda,\mu,\nu\in\Lambda_{\mathbb Q}$（零写像を含む）について、`def_rational_log_order_group_order` を
両方の共通分母 $N_\lambda N_\mu$ で読んだ判定 $N_\mu\lambda_{N_\lambda}\le_\Lambda N_\lambda\mu_{N_\mu}$ で
$\le_{\Lambda_{\mathbb Q}}$ を計算し、全ての三元の組で推移律を検査する。
さらに代表 12 本の全三つ組で、$N_\lambda N_\mu N_\nu$ が三元すべての共通分母であること
（`claim_rational_log_order_group_three_common_denominator`。証人は `claim_common_denominator_multiple` のとおり
$N_\mu N_\nu\lambda_{N_\lambda}$ 等）と、この $N$ における証人の比較が上の判定と一致すること
（`claim_rational_log_order_group_order_some_iff_all` の言い換え）を検査する。
三元の積が正である不等式列では、各積の順序保存と乗法単位元の等号を別々に検査する。
$\le_\Lambda$ は $\operatorname{rat}_\Lambda$ の値（正の有理数）の比較で計算する。
比較可能性は `rational-log-order-group-order-total` が検査する。

## 実行方法

```sh
cd exact-solution-of-2d-ising-model-lambda
sage sagemath/check/rational-log-order-group-order-transitive/check.sage
```
