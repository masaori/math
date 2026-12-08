# SageMath Check: 因数定理の商と冪の差の商の一致

**対象ラベル**: `claim_root_polynomial_factor_quotient`

$n=1,\dots,8$ と $w\in\mu_n$ について、$f=t^n-1$ から因数定理が構成する商
$g=\sum_{k=0}^{n}\widehat{\mathrm{ac}_k(f)}K_k(w)$ が $K_n(w)$ に等しく、
$f=(t-\widehat w)g$ であることを厳密計算で確かめる。
有限和の番号 $n$ の項について、最高次係数の代入、定数埋込みの単位元、乗法単位元の適用を各等号で確かめる。
そのほかの項は、番号零と $1\leq k<n$ を分ける。後者では和の係数、冪の係数、定数埋込みの係数、零元との和を各段で確かめ、積の各段も零であることを確かめる。
浮動小数点は使わない。

```sh
micromamba run -n sage sage sagemath/check/root-polynomial-factor-quotient/check.sage
```

**2026-12-09 実行: すべて通過。**
