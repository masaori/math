/-
章「固有値の代数性」の、整数から定数多項式を与える写像と単位行列の具体版
（人手証明と 1 対 1 に対応させる）。

人手証明の正本は `structured-latex/content/main-text.ts`。このファイルは定義 2 件
（ラベル `def_constant_polynomial` / `def_identity_matrix`）に対応する。

  人手証明                                  このファイル
  κ : ℤ → ℤ[x]（定数多項式）                constPoly
  I（単位行列）                             identityRowMatrix

`constPoly` は mathlib の `Polynomial.C` そのものである（`x^0` の係数が `n` で他が `0` の
多項式を与える写像）。人手証明が整数と定数多項式を同じ記号で書かないと約束しているので、
ここでも `(n : Polynomial ℤ)` のような自動強制に任せず、この名前を通す。

住処: 人手証明のこれらのブロックは ℤ を宣言している。ここに ℝ / ℂ は現れない
（係数は ℤ、値は `Polynomial ℤ`）。
-/
import Ising2DLambda.AlgebraicEigenvalue.PermutationSign
import Ising2DLambda.TransferMatrix.WeightProduct
import Mathlib.Data.Fintype.Perm

namespace Ising2DLambda.AlgebraicEigenvalue

open Finset TransferMatrix

variable (L : ℕ) [NeZero L]

/-- 人手証明の `κ : ℤ → ℤ[x]`。`x^0` の係数が `n` で、他の係数はすべて `0`。 -/
noncomputable def constPoly (n : ℤ) : Polynomial ℤ := Polynomial.C n

@[simp] lemma constPoly_zero : constPoly 0 = 0 := map_zero _

@[simp] lemma constPoly_one : constPoly 1 = 1 := map_one _

/-- 人手証明の単位行列 `I`。 -/
noncomputable def identityRowMatrix : RowMatrix L :=
  fun τ τ' => if τ = τ' then constPoly 1 else constPoly 0


end Ising2DLambda.AlgebraicEigenvalue
