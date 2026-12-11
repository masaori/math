/-
具体版が必要十分版の特殊化として得られることの導出。

セルを格子セル、縦辺 `(true, (r, c+1))` の両側のセルを `(r, c+1)` と `(r, c)`、
交差数を右半直線の交差数に取り、交差数の分解を `claim_adjacent_cells_ray_crossing_difference` の
具体版 `rightRayCrossingCount_adjacent` で供給する。必要十分版の境界辺の述語は、
有限セル集合の境界辺 `planeCellBoundary` の縦辺の場合（`verticalEdge_mem_cellEdges_iff`）に読み替える。
-/
import Ising2DLambda.KacWard.WalkVerticalBoundaryParity
import Ising2DLambda.NecSuf.KacWard.WalkVerticalBoundaryParity

namespace Ising2DLambda.KacWard

/-- `claim_vertical_walk_edge_odd_boundary` を必要十分版から導く。 -/
theorem verticalEdge_oddRay_boundary_from_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (cells : Finset GridCell)
    (hcell : ∀ r c : ℤ, (r, c) ∈ cells ↔ Odd (rightRayCrossingCount n row col r c))
    (r c : ℤ)
    (hodd : Odd (verticalEdgeTraversalCount n row col r (c + 1))) :
    (true, (r, c + 1)) ∈ planeCellBoundary cells := by
  have hboundary := Ising2DLambda.NecSuf.KacWard.odd_traversal_edge_cell_boundary_necSuf
    (fun e : GridEdge => e.2) (fun e : GridEdge => (e.2.1, e.2.2 - 1)) (↑cells : Set GridCell)
    (fun x : GridCell => rightRayCrossingCount n row col x.1 x.2) (true, (r, c + 1))
    (verticalEdgeTraversalCount n row col r (c + 1))
    (fun x => by simpa using hcell x.1 x.2)
    (by simpa using rightRayCrossingCount_adjacent n row col r c) hodd
  simp only [Ising2DLambda.NecSuf.KacWard.cellSetBoundaryEdgeNecSuf, Finset.mem_coe] at hboundary
  simp only [planeCellBoundary, Finset.mem_filter, verticalEdge_mem_cellEdges_iff,
    ↓reduceIte]
  exact hboundary

end Ising2DLambda.KacWard
