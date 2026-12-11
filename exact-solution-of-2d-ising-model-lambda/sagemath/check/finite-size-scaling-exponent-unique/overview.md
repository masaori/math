# SageMath Check: 同じ実現データの下で読める指数は一つしかない

**対象ラベル**: `claim_finite_size_scaling_exponent_unique`

分子・分母が 1〜8 の正の有理数の組 $(\mu,\mu')$ のうち $1/\mu<1/\mu'$ を満たす全ての組で、
$\varepsilon=(1/\mu'-1/\mu)/2$ が正の有理数であること、本文の式変形
$(1/\mu+\varepsilon)-(1/\mu'-\varepsilon)=1/\mu-1/\mu'+2\varepsilon=1/\mu-1/\mu'+(1/\mu'-1/\mu)=0$ の各行、
したがって $1/\mu'-\varepsilon<1/\mu+\varepsilon$ が成り立たないことを `QQ` で確かめる。
$L=N+N'+2$ が $2\le L$、$N\le L$、$N'\le L$ を満たすこと、結びの鎖 $\nu=1/(1/\nu)$ も確かめる。
最後に、有理数の標本列 $a(L)=c+1/L$ が十分大きな $L$ で目標 $c$ の $\varepsilon$ 近傍に入り、
$c$ と異なる目標 $c'$ の近傍には入らないことを確かめる（実数体の列の代わりに有理数の列で比べる。
浮動小数点は使わない）。

```sh
sage sagemath/check/finite-size-scaling-exponent-unique/check.sage
```

**2026-12-11 実行: 903 組の $(\mu,\mu')$ で鎖と矛盾が通過。**
