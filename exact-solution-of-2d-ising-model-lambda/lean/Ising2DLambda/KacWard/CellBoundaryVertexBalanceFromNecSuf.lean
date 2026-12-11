/-
具体版が必要十分版の特殊化として得られることの導出。

一つのセルの四辺は `cellBoundaryEdges` の四つの向き付き辺で、端点の巡回的な一致は
`cellBoundaryEdges_connected` が与える。基底辺の符号付き係数の版では、辺の集合を `Edge L`、
始点・終点を `boundary0`・`boundary1` に取り、各セルの釣り合いを必要十分版へ渡す。
-/
import Ising2DLambda.KacWard.CellBoundaryVertexBalance
import Ising2DLambda.NecSuf.KacWard.CellBoundaryVertexBalance
import Ising2DLambda.NecSuf.KacWard.CoefficientVertexBalance

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial

/-- 一つのセルの四辺の釣り合いを、必要十分版の四辺の巡回的な端点の一致から得る。 -/
theorem cellBoundary_vertex_balance_from_necSuf (L : ℕ) [NeZero L]
    (i j : ZMod L) (v : Vertex L) :
    ((cellBoundaryEdges L i j).map fun e =>
      (if orientedSource e = v then (1 : ℤ) else 0) -
      (if orientedTarget e = v then (1 : ℤ) else 0)).sum = 0 := by
  obtain ⟨h₁, h₂, h₃, h₄⟩ := cellBoundaryEdges_connected L i j
  exact Ising2DLambda.NecSuf.KacWard.closedFourEdgeBoundary_vertex_balance
    _ _ _ _ orientedSource orientedTarget h₁ h₂ h₃ h₄ v

/-- `claim_cell_boundary_vertex_balance`: 有限セル集合の境界鎖の釣り合いを、
各セルに必要十分版を適用して得る。 -/
theorem cellSetBoundary_vertex_balance_from_necSuf (L : ℕ) [NeZero L]
    (S : Finset (ZMod L × ZMod L)) (v : Vertex L) :
    (∑ p ∈ S, ((cellBoundaryEdges L p.1 p.2).map fun e =>
      (if orientedSource e = v then (1 : ℤ) else 0) -
      (if orientedTarget e = v then (1 : ℤ) else 0)).sum) = 0 := by
  apply Finset.sum_eq_zero
  intro p _
  exact cellBoundary_vertex_balance_from_necSuf L p.1 p.2 v

/-- `claim_cell_boundary_coefficient_vertex_balance`: 各セルの四辺の釣り合いを
必要十分版で基底辺の符号付き係数の和へ書き換え、セルについて足し上げる。 -/
theorem cellSetBoundary_coefficient_vertex_balance_from_necSuf (L : ℕ) [NeZero L]
    (S : Finset (ZMod L × ZMod L)) (v : Vertex L) :
    (∑ edge : Edge L, cellSetEdgeCoefficient L S edge *
      ((if orientedSource (edge, false) = v then (1 : ℤ) else 0) -
        (if orientedTarget (edge, false) = v then (1 : ℤ) else 0))) = 0 := by
  classical
  calc
    _ = ∑ p ∈ S, ∑ edge : Edge L,
        ((cellBoundaryEdges L p.1 p.2).map
          (orientedEdgeCoefficient edge)).sum *
          ((if orientedSource (edge, false) = v then (1 : ℤ) else 0) -
            (if orientedTarget (edge, false) = v then (1 : ℤ) else 0)) := by
          simp only [cellSetEdgeCoefficient, Finset.sum_mul]
          exact Finset.sum_comm
    _ = 0 := by
          apply Finset.sum_eq_zero
          intro p _
          exact Ising2DLambda.NecSuf.KacWard.coefficient_vertex_balance
            (cellBoundaryEdges L p.1 p.2) (boundary0 L) (boundary1 L) v
            (cellBoundary_vertex_balance_from_necSuf L p.1 p.2 v)

end Ising2DLambda.KacWard
