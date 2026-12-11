/-
具体版が必要十分版の特殊化として得られることの導出。

四方向の場合分けで、各辺の四辺通過回数への寄与を始点と終点の
指示値へ書き換えたあと、閉じた有限列の必要十分版を直接適用する。
-/
import Ising2DLambda.KacWard.VertexIncidentEdgeTraversalEven
import Ising2DLambda.NecSuf.KacWard.VertexIncidentEdgeTraversalEven

namespace Ising2DLambda.KacWard

/-- `claim_vertex_incident_edge_traversal_even` を必要十分版から導く。 -/
theorem vertexIncidentEdgeTraversal_even_from_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (a b : ℤ)
    (hunit : IsUnitGridWalk n row col)
    (hclosedRow : row n = row 0) (hclosedCol : col n = col 0) :
    verticalEdgeTraversalCount n row col (a - 1) b +
        verticalEdgeTraversalCount n row col a b +
        horizontalEdgeTraversalCount n row col a (b - 1) +
        horizontalEdgeTraversalCount n row col a b =
      2 * vertexVisitCount n row col a b :=
  by
  have hpoint : ∀ k < n,
      (if crossesRowLevel row (a - 1) k ∧ col k = b then 1 else 0) +
          (if crossesRowLevel row a k ∧ col k = b then 1 else 0) +
          (if crossesColLevel col (b - 1) k ∧ row k = a then 1 else 0) +
          (if crossesColLevel col b k ∧ row k = a then 1 else 0) =
        (if row k = a ∧ col k = b then 1 else 0) +
          (if row (k + 1) = a ∧ col (k + 1) = b then 1 else 0) := by
    intro k hk
    rcases hunit k hk with h | h | h | h <;>
      simp only [crossesRowLevel, crossesColLevel] <;>
      split_ifs <;> omega
  unfold verticalEdgeTraversalCount horizontalEdgeTraversalCount vertexVisitCount
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib,
    ← Finset.sum_add_distrib]
  calc
    _ = ∑ k ∈ Finset.range n,
        ((if row k = a ∧ col k = b then 1 else 0) +
          (if row (k + 1) = a ∧ col (k + 1) = b then 1 else 0)) := by
      apply Finset.sum_congr rfl
      intro k hk
      exact hpoint k (Finset.mem_range.mp hk)
    _ = 2 * ∑ k ∈ Finset.range n,
        (if row k = a ∧ col k = b then 1 else 0) :=
      NecSuf.KacWard.closed_endpoint_incidence_double_necSuf n
        (fun k => row k = a ∧ col k = b) (by simp [hclosedRow, hclosedCol])

end Ising2DLambda.KacWard
