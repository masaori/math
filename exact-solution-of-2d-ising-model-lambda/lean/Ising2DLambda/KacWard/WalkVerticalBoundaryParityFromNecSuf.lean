/-
具体版が必要十分版の特殊化として得られることの導出。

縦辺を奇数回通ればその辺が内側セルの境界辺であること（`verticalEdge_oddRay_boundary`）を、
左右に隣り合う二セルの交差数の分解（`rightRayCrossingCount_adjacent`）を必要十分版
`odd_traversal_separates_cells` へ渡して得る。残りの段は具体版と同じ手順である。
-/
import Ising2DLambda.KacWard.WalkVerticalBoundaryParity
import Ising2DLambda.NecSuf.KacWard.WalkVerticalBoundaryParity

namespace Ising2DLambda.KacWard

theorem verticalEdge_oddRay_boundary_from_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (cells : Finset GridCell)
    (hcell : ∀ r c : ℤ, (r, c) ∈ cells ↔ Odd (rightRayCrossingCount n row col r c))
    (r c : ℤ)
    (hodd : Odd (verticalEdgeTraversalCount n row col r (c + 1))) :
    (true, (r, c + 1)) ∈ planeCellBoundary cells := by
  have hseparate := Ising2DLambda.NecSuf.KacWard.odd_traversal_separates_cells
    (rightRayCrossingCount n row col r c) (rightRayCrossingCount n row col r (c + 1))
    (verticalEdgeTraversalCount n row col r (c + 1))
    (rightRayCrossingCount_adjacent n row col r c) hodd
  have hdiff : ((r, c) ∈ cells ∧ (r, c + 1) ∉ cells) ∨
      ((r, c) ∉ cells ∧ (r, c + 1) ∈ cells) := by
    rw [hcell r c, hcell r (c + 1)]
    by_cases h₁ : Odd (rightRayCrossingCount n row col r c)
    · left
      exact ⟨h₁, fun h₂ => hseparate (propext ⟨fun _ => h₂, fun _ => h₁⟩)⟩
    · right
      refine ⟨h₁, ?_⟩
      by_contra h₂
      exact hseparate (propext ⟨fun h => (h₁ h).elim, fun h => (h₂ h).elim⟩)
  have hedge : (true, (r, c + 1)) ∈ cellEdges cells := by
    apply (verticalEdge_mem_cellEdges_iff cells r (c + 1)).2
    rcases hdiff with h | h
    · right
      simpa using h.1
    · exact Or.inl h.2
  simp only [planeCellBoundary, Finset.mem_filter, hedge, ↓reduceIte, true_and]
  rcases hdiff with h | h
  · right
    exact ⟨h.2, by simpa using h.1⟩
  · left
    exact ⟨h.2, by simpa using h.1⟩

end Ising2DLambda.KacWard
