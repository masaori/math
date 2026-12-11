/-
具体版が必要十分版の特殊化として得られることの導出。

下側・上側のセルの右向き半直線の交差数と、共有する横辺の通過回数を必要十分版へ渡す。
-/
import Ising2DLambda.KacWard.WalkHorizontalBoundaryParity
import Ising2DLambda.NecSuf.KacWard.AdjacentCellsBoundaryParity

namespace Ising2DLambda.KacWard

/-- `claim_horizontal_walk_edge_odd_boundary` を、上下に隣り合う二セルの交差数の奇偶と共有横辺の
通過回数の奇偶の一致を必要十分版 `odd_shared_edge_separates_cells_necSuf` へ渡して得る。 -/
theorem horizontalEdge_oddRay_boundary_ofWalk_from_necSuf
    {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (r c : ℤ)
    (hodd : Odd (horizontalEdgeTraversalCount (m + 1)
      (fun j => (planeLift γ (Fin.ofNat (m + 2) j)).1)
      (fun j => (planeLift γ (Fin.ofNat (m + 2) j)).2) (r + 1) c)) :
    (false, (r + 1, c)) ∈ planeCellBoundary
      (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset := by
  let cells := (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset
  have hcell : ∀ a b : ℤ,
      (a, b) ∈ cells ↔ Odd (rightRayVerticalCrossingCount γ hγ a b) := by
    intro a b
    simp only [cells, Set.Finite.mem_toFinset, oddRayInteriorCellsOfWalk, Set.mem_setOf_eq]
  -- 本文: 上下隣接の偶奇の主張と、共有横辺の通過回数が奇数であること。
  have hparity := verticallyAdjacentCells_boundaryParity_ofWalk γ hγ hh hv r c
  have hdiff : ((r, c) ∈ cells ∧ (r + 1, c) ∉ cells) ∨
      ((r, c) ∉ cells ∧ (r + 1, c) ∈ cells) := by
    rw [hcell r c, hcell (r + 1) c]
    exact Ising2DLambda.NecSuf.KacWard.odd_shared_edge_separates_cells_necSuf
      _ _ _ hparity hodd
  -- 本文: 有限セル集合の境界辺の定義。
  have hedge : (false, (r + 1, c)) ∈ cellEdges cells := by
    apply (horizontalEdge_mem_cellEdges_iff cells (r + 1) c).2
    rcases hdiff with h | h
    · right
      simpa using h.1
    · exact Or.inl h.2
  change (false, (r + 1, c)) ∈ planeCellBoundary cells
  simp only [planeCellBoundary, Finset.mem_filter, hedge, Bool.false_eq_true,
    ↓reduceIte, true_and]
  rcases hdiff with h | h
  · right
    exact ⟨h.2, by simpa using h.1⟩
  · left
    exact ⟨h.2, by simpa using h.1⟩

end Ising2DLambda.KacWard
