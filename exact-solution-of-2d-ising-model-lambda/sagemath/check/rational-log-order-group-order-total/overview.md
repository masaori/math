# SageMath Check: 有理係数の対数順序群の順序の比較可能性

## 対象

**対象ラベル**: `claim_rational_log_order_group_order_total`

- 実行日: 2026-12-07
- 状態: PASS（216 ベクトル、二元の組 46656 件）
- 帰属: `ZZ`/`QQ` と素因数分解による厳密計算。浮動小数点は使わない。

## 検査内容

素数 $2,3,5$ の各係数を $-1,-\tfrac12,0,\tfrac13,\tfrac12,\tfrac54$ から選ぶ有限台の有理係数ベクトル
$\lambda,\mu\in\Lambda_{\mathbb Q}$（零写像を含む）の全ての組について、証明の手順どおりに次を検査する。

- $N:=N_\lambda N_\mu\ge1$ が $\lambda$ と $\mu$ の両方の共通分母で、証人が $N_\mu\lambda_{N_\lambda}$ と
  $N_\lambda\mu_{N_\mu}$ であること（`claim_common_common_denominator_exists`）。
- $N\ge N_\mu\ge1$ の各不等式と乗法単位元の等式。
- その証人について $\lambda_N\le_\Lambda\mu_N$ または $\mu_N\le_\Lambda\lambda_N$（`claim_log_order_group_linear_order` の比較可能性）。
- `def_rational_log_order_group_order` をこの $N$ で読んだ判定が両向きとも決定手続きと一致し、
  それぞれの場合に $\lambda\le_{\Lambda_{\mathbb Q}}\mu$ または $\mu\le_{\Lambda_{\mathbb Q}}\lambda$ であること。

$\le_\Lambda$ は $\operatorname{rat}_\Lambda$ の値（正の有理数）の比較で計算する。

## 実行方法

```sh
cd exact-solution-of-2d-ising-model-lambda
sage sagemath/check/rational-log-order-group-order-total/check.sage
```
