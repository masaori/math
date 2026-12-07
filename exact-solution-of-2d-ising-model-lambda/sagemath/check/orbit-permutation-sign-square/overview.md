# SageMath Check: 軌道の上の全単射の符号を自身と掛けると 1 である

## 対象

**対象ラベル**: `claim_orbit_permutation_sign_square`（structured-latex 側の安定識別子）

- 本文: `structured-latex/content/main-text.ts` の章「固有値の代数性」の主張「軌道の上の全単射の符号を自身と掛けると 1 である」
- 併せて使う定義・主張: `def_row_config_order` / `def_row_config_orbit` /
  `def_row_config_orbit_set` / `def_orbit_bijection_set` / `def_cross_orbit_ordered_pairs` /
  `def_orbit_inversion_count` / `def_orbit_permutation_sign`
- 符号の計算は `sagemath/_shared/orbit-permutation-sign.sage` に置き、三つの検証が読む。

### 何を確定させるための検証か

$\mathrm{sgn}_{O}(\psi)\cdot\mathrm{sgn}_{O}(\psi)=1$ を、人手証明の式変形の各段 $(-1)^{n}(-1)^{n}=((-1)^2)^{n}=1^{n}=1$ ごとに**別々に**確かめる（最終の等式だけを見ると、複数の段が同時に誤っていて辻褄が合う場合を見逃す）。主張が空でないことを、$\mathrm{sgn}_{O}=-1$ となる $\psi$ があるかで記録する。$L=1$ では軌道がどちらも 1 元なので $+1$ の場合しか見ていない。$L=2,\dots,6$ では $-1$ の例がある。

### 走らせた範囲（打ち切りを隠さない）

$L=1,\dots,6$。各軌道 $O$ について $\mathfrak{B}_{O}$（$\lvert O\rvert!$ 通り。$\lvert O\rvert$ は $L$ の約数）を全列挙した。
$R_L$ の上の置換の全体は列挙していない。この主張は軌道の上の全単射についてのものなので、それで足りる。

### 計算の厳密性

有限集合の元の比較と数え上げ、および整数 $-1$ の冪だけである。浮動小数点は使わない。

## 実行

```sh
sage sagemath/check/orbit-permutation-sign-square/check.sage
```

## 結果

| 実行日 | 結果 |
|---|---|
| 2026-12-07 | すべて通過（$L=1,\dots,6$） |
