/-
具体版が必要十分版の特殊化として得られることの明示（`lean/README.md` の要件 4）。

必要十分版の符号の定義に
  α  := 行配位の集合 RowConfig L
  lt := 辞書式順序 rowConfigLess L
を代入すると、行配位の上の転倒数・符号の定義が出る。恒等置換の符号は、さらに
三分律 := rowConfigLess_trichotomy（主張「行配位の辞書式順序は線形順序である」の前半）
を代入して必要十分版 `sign_one` から出る。符号の乗法性の導出は、本文の主張が一般の
有限線型順序集合で述べられているので `PermutationSignFiniteOrderedSetFromNecSuf.lean` に置く。

住処: ℤ のみ。ℝ / ℂ は現れない。
-/
import Ising2DLambda.AlgebraicEigenvalue.PermutationSign
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.PermutationSign

namespace Ising2DLambda.AlgebraicEigenvalue

open Finset TransferMatrix

variable (L : ℕ) [NeZero L]

/-- 具体版の三分律を、必要十分版が要求する形（`NecSuf.Trichotomous`）で述べたもの。 -/
theorem rowConfigLess_trichotomous :
    NecSuf.AlgebraicEigenvalue.Trichotomous (rowConfigLess L) :=
  fun τ τ' => rowConfigLess_trichotomy τ τ'

/-- 転倒数の定義が両側で同じであること（定義を展開するだけ）。 -/
theorem inversionCount_eq_necSuf (φ : Equiv.Perm (RowConfig L)) :
    inversionCount L φ = NecSuf.AlgebraicEigenvalue.inversionCount (rowConfigLess L) φ := rfl

/-- 符号の定義が両側で同じであること（定義を展開するだけ）。 -/
theorem permSign_eq_necSuf (φ : Equiv.Perm (RowConfig L)) :
    permSign L φ = NecSuf.AlgebraicEigenvalue.sign (rowConfigLess L) φ := rfl

variable {L}

/-- 恒等置換の符号は必要十分版から出る。 -/
theorem permSign_id_from_necSuf :
    permSign L (1 : Equiv.Perm (RowConfig L)) = 1 := by
  rw [permSign_eq_necSuf]
  exact NecSuf.AlgebraicEigenvalue.sign_one (rowConfigLess L) (rowConfigLess_trichotomous L)

end Ising2DLambda.AlgebraicEigenvalue
