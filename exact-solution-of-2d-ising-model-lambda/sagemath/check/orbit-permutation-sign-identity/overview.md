# SageMath Check: 軌道の上の恒等写像の符号は +1 である

## 対象

**対象ラベル**: `claim_orbit_permutation_sign_identity`（structured-latex 側の安定識別子）

- 本文: `structured-latex/content/main-text.ts` の章「固有値の代数性」の主張「軌道の上の恒等写像の符号は +1 である」
- 併せて使う定義・主張: `def_row_config_order` / `def_row_config_orbit` /
  `def_row_config_orbit_set` / `def_orbit_bijection_set` / `def_cross_orbit_ordered_pairs` /
  `def_orbit_inversion_count` / `def_orbit_permutation_sign` / `claim_row_config_order_linear`
- 符号の計算は `sagemath/_shared/orbit-permutation-sign.sage` に置き、三つの検証が読む。

### 何を確定させるための検証か

$\mathrm{sgn}_{O}(\mathrm{id}_{O})=+1$ を確かめ、あわせて $\mathrm{inv}_{O}(\mathrm{id}_{O})=0$、すなわち転倒数の定義に現れる集合が**空である**ことを別に確かめる。符号だけを見ると、$\mathrm{inv}_{O}$ が $0$ でない偶数であっても $+1$ になって通ってしまい、三分律が効いている段を検証できない。

### 走らせた範囲（打ち切りを隠さない）

$L=1,\dots,6$。各軌道 $O$ について $\mathfrak{B}_{O}$（$\lvert O\rvert!$ 通り。$\lvert O\rvert$ は $L$ の約数）を全列挙した。
$R_L$ の上の置換の全体は列挙していない。この主張は軌道の上の全単射についてのものなので、それで足りる。

### 計算の厳密性

有限集合の元の比較と数え上げ、および整数 $-1$ の冪だけである。浮動小数点は使わない。

## 実行

```sh
sage sagemath/check/orbit-permutation-sign-identity/check.sage
```

## 結果

| 実行日 | 結果 |
|---|---|
| 2026-12-07 | すべて通過（$L=1,\dots,6$） |
