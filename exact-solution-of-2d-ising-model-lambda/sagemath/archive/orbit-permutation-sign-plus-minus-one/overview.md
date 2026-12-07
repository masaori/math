# SageMath Check: 軌道の上の全単射の符号は +1 か -1 である

## 対象

**退避した対象**: 主張「軌道の上の全単射の符号は +1 か -1 である」（参照用ノート `structured-latex/notes/algebraic-eigenvalue-unused-claims.ts` へ移した。どの証明もこの主張を引かない）

- 本文: `structured-latex/content/main-text.ts` の参照用ノート「参照用: 軌道の上の全単射の符号は +1 か -1 である」
- 併せて使う定義・主張: `def_row_config_order` / `def_row_config_orbit` /
  `def_row_config_orbit_set` / `def_orbit_bijection_set` / `def_cross_orbit_ordered_pairs` /
  `def_orbit_inversion_count` / `def_orbit_permutation_sign`
- 符号の計算は `sagemath/_shared/orbit-permutation-sign.sage` に置き、三つの検証が読む。

### 何を確定させるための検証か

$\mathrm{sgn}_{O}(\psi)$ が $+1$ か $-1$ であり、その値が $\mathrm{inv}_{O}(\psi)$ の偶奇と一致することを確かめる。

### 走らせた範囲（打ち切りを隠さない）

$L=1,\dots,6$。各軌道 $O$ について $\mathfrak{B}_{O}$（$\lvert O\rvert!$ 通り。$\lvert O\rvert$ は $L$ の約数）を全列挙した。
$R_L$ の上の置換の全体は列挙していない。この主張は軌道の上の全単射についてのものなので、それで足りる。

### 計算の厳密性

有限集合の元の比較と数え上げ、および整数 $-1$ の冪だけである。浮動小数点は使わない。

## 実行

```sh
sage sagemath/archive/orbit-permutation-sign-plus-minus-one/check.sage
```

## 結果

| 実行日 | 結果 |
|---|---|
| 2026-12-07 | すべて通過（$L=1,\dots,6$） |
