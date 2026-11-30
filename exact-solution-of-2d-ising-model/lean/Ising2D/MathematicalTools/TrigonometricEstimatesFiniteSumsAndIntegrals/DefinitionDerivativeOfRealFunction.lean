/-
# 実数の関数の微分係数と導関数（具体版）

正本: `structured-latex/content/020_critical_point.ts`
（`critical_definition_derivative_of_real_function`、ラベル **`def_derivative_of_real_function`**）

人手は、命題「`f` は `x` で微分可能で、`x` での微分係数は `c` である」を実数解析の定義として外から持ち込み、
微分係数の一意性を使って、`f` が `x` で微分可能なときの微分係数を `f'(x)` と書く。`f''(x) := (f')'(x)` である。
Lean の対応先は、命題が mathlib の `HasDerivAt f c x`、`f'(x)` が mathlib の `deriv f x` である。
`deriv f x` は「`HasDerivAt f c x` となる `c`」として条件から定めたものではない（微分可能でない点では `0` と定める）ので、
`HasDerivAt f c x` のとき `deriv f x = c` であることを補題一本 `real_deriv_eq_of_hasDerivAt` で述べる。
これが人手の `f'(x)` の定め方（微分係数の一意性によりただ一つの `c`）に当たり、人手が `f'(x)`・`f''(x)` を値で書く行は、
具体版ではこの補題を引く。`deriv f x` の微分可能でない点での値（`0`）は人手の `f'` に対応しない。
人手の `f` の定義域 `D` は `x` のまわりの開区間を含む集合で、Lean の `f : ℝ → ℝ` の `D` の外での値は
`HasDerivAt f c x` にも `deriv f x` にも効かない（どちらも `x` の近くの値だけで決まる）。

定義であり、主張に固有の構造は定義の条件だけなので、必要十分版は置かない。
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Topology.Algebra.Module.ModuleTopology

namespace Ising2D

/-- **`def_derivative_of_real_function`**: `f` が `x` で微分可能で微分係数が `c` なら、`f'(x) = c`。 -/
theorem real_deriv_eq_of_hasDerivAt {f : ℝ → ℝ} {x c : ℝ} (h : HasDerivAt f c x) :
    deriv f x = c :=
  h.deriv

end Ising2D
