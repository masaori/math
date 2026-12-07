# SageMath Check: 整数から定数多項式を与える写像

## 対象

**対象ラベル**: `def_constant_polynomial`（structured-latex 側の安定識別子）

- 本文: `structured-latex/content/main-text.ts` の章「固有値の代数性」の定義「整数から定数多項式を与える写像」

### 何を確定させるための検証か

本文は $\kappa:\mathbb{Z}\to\mathbb{Z}[x]$ が和と積を保ち、$\kappa(0)$ が零元、$\kappa(1)$ が単位元であると述べる。
これらと、$\kappa$ が単射であること（本文が整数と定数多項式を同じ記号で書かないと約束しているので、
$\kappa$ を通す経路が情報を落としていないことの確認）を確かめる。

### 走らせた範囲（打ち切りを隠さない）

整数 $-4,\dots,4$ の全ての対。整数の全体は無限集合なので標本である。

### 計算の厳密性

`ZZ` / `ZZ[x]` の厳密計算だけで行う。浮動小数点は使わない。

## 実行

```sh
sage sagemath/check/constant-polynomial/check.sage
```

## 結果

**実行日**: 2026-12-07 / **状態**: 成立

```text
OK: kappa は和と積を保ち、kappa(0) は零元・kappa(1) は単位元であり、単射である（-4..4）
すべて通過: def_constant_polynomial
```
