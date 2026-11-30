/-
# 実数の関数の導関数と 2 回微分可能（具体版）

正本: `structured-latex/content/020_critical_point.ts`
（`critical_definition_second_derivative_of_real_function`、ラベル **`def_second_derivative_of_real_function`**）

人手は、`f` が `x` のまわりの開区間 `U` の各点で微分可能なとき導関数 `f' : U → ℝ` を置き、`f'` が `x` で微分可能なとき
`f''(x) := (f')'(x)` と書く。Lean の対応先は、導関数が mathlib の `deriv f`、`f''(x)` が `deriv (deriv f) x` である。
`deriv f` は `U` の外でも値を持つが、`HasDerivAt (deriv f) c x` も `deriv (deriv f) x` も `x` の近くの値だけで決まり、
人手の `f'` が定まる `U` の上では `deriv f` は `f'` に等しい（`def_derivative_of_real_function` の `real_deriv_eq_of_hasDerivAt`）。
`deriv f` が `x` で微分係数 `c` を持つとき `deriv (deriv f) x = c` であることを補題一本 `real_second_deriv_eq_of_hasDerivAt` で述べる。

定義であり、主張に固有の構造は定義の条件だけなので、必要十分版は置かない。
-/
import Ising2D.MathematicalTools.TrigonometricEstimatesFiniteSumsAndIntegrals.DefinitionDerivativeOfRealFunction

namespace Ising2D

/-- **`def_second_derivative_of_real_function`**: 導関数 `f'` が `x` で微分可能で微分係数が `c` なら、`f''(x) = c`。 -/
theorem real_second_deriv_eq_of_hasDerivAt {f : ℝ → ℝ} {x c : ℝ} (h : HasDerivAt (deriv f) c x) :
    deriv (deriv f) x = c :=
  -- def_derivative_of_real_function の (f')'(x) の定め方を f' に当てはめる
  real_deriv_eq_of_hasDerivAt h

end Ising2D
