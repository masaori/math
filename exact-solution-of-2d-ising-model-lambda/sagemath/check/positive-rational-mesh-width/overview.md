# SageMath Check: 正の有理数より平方が小さい有理網幅

**対象ラベル**: `claim_positive_rational_mesh_width`

正の有理数 $\delta$ の標本 6 個について、$\varepsilon:=\min(\delta,1)$、
$N:=\lfloor1/\varepsilon\rfloor+1$、$n:=N-1$、$h:=1/N$ を取る。
本文の $1\le n+1=N$、$0<h$、$h=1/N=1/(n+1)<\varepsilon\le1$ と
$h^2<h=1/N=1/(n+1)<\varepsilon\le\delta$ の各段を検査する。
すべて `QQ` の厳密計算であり、浮動小数点は使わない。

```sh
sage sagemath/check/positive-rational-mesh-width/check.sage
```

**2026-12-09 実行: 6 個すべて通過。**
