/-
章「実数体への脱出と熱力学極限」の「閉じた正方形上の連続関数の一様連続性（実数体への脱出: 連続極限）」
（`def_real_square_uniform_continuity`）の具体版。

  人手証明                                                            このファイル
  連続関数 g : ℝ² → ℝ と実数 α ≤ β、ε > 0 に対し、ある η > 0 が在り、
  x, y ∈ [α,β]² が max_j |x_j − y_j| < η なら |g(x) − g(y)| < ε          `square_uniform_continuity`

本文はこの性質を一般論（閉じた有界な集合の上の連続関数は一様連続である）として定義せずに用いる。
Lean の対応先は mathlib の Heine–Cantor の定理 `IsCompact.uniformContinuousOn_of_continuous` で、
一様連続性 `UniformContinuousOn` を使うのはこの宣言だけである（`declared-general-theory.txt`）。
`ℝ × ℝ` の距離は座標ごとの差の絶対値の最大値である（`Prod.dist_eq`、`Real.dist_eq`）。
-/
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

namespace Ising2DLambda.RealEscape

/-- `def_real_square_uniform_continuity`: 閉じた正方形 `[α,β]²` の上で連続関数は一様連続である。 -/
theorem square_uniform_continuity (g : ℝ × ℝ → ℝ) (hg : Continuous g) (α β : ℝ)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ ∀ x ∈ Set.Icc α β ×ˢ Set.Icc α β, ∀ y ∈ Set.Icc α β ×ˢ Set.Icc α β,
      max |x.1 - y.1| |x.2 - y.2| < η → |g x - g y| < ε := by
  have hunif : UniformContinuousOn g (Set.Icc α β ×ˢ Set.Icc α β) :=
    (isCompact_Icc.prod isCompact_Icc).uniformContinuousOn_of_continuous hg.continuousOn
  obtain ⟨η, hη, hu⟩ := Metric.uniformContinuousOn_iff.1 hunif ε hε
  refine ⟨η, hη, fun x hx y hy hxy => ?_⟩
  rw [← Real.dist_eq]
  refine hu x hx y hy ?_
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  exact hxy

end Ising2DLambda.RealEscape
