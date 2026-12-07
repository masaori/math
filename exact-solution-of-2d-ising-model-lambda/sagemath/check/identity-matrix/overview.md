# SageMath Check: 整係数多項式を成分とする単位行列

## 対象

**対象ラベル**: `def_identity_matrix`（structured-latex 側の安定識別子）

- 本文: `structured-latex/content/main-text.ts` の章「固有値の代数性」の定義「整係数多項式を成分とする単位行列」
- 併せて使う定義: `def_constant_polynomial` / `def_matrix_over_row_configs`

### 何を確定させるための検証か

1. 成分が、添字が等しいとき $\kappa(1)$、異なるとき $\kappa(0)$ であること（二つの場合の排反と網羅）。
2. 同じ添字の並べ方で Sage の単位行列（`identity_matrix`）と一致すること。
   作り方の違う単位行列と突き合わせ、対角と非対角の取り違えを検出する。

### 走らせた範囲（打ち切りを隠さない）

$L=1,2,3,4$（行配位 2, 4, 8, 16 個）の全ての添字の対。

### 計算の厳密性

`ZZ[x]` の厳密計算だけで行う。浮動小数点は使わない。

## 実行

```sh
sage sagemath/check/identity-matrix/check.sage
```

## 結果

**実行日**: 2026-12-07 / **状態**: 成立

```text
L = 1 : 行配位 2 個。成分の二つの場合と Sage の単位行列との一致を確認
L = 2 : 行配位 4 個。成分の二つの場合と Sage の単位行列との一致を確認
L = 3 : 行配位 8 個。成分の二つの場合と Sage の単位行列との一致を確認
L = 4 : 行配位 16 個。成分の二つの場合と Sage の単位行列との一致を確認
すべて通過: def_identity_matrix
```
