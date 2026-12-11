import Ising2DLambda.KacWard.PlaneCellBoundary
import Ising2DLambda.NecSuf.KacWard.PlaneCellBoundary
import Ising2DLambda.NecSuf.KacWard.PlaneCellBoundarySymmDiff
import Ising2DLambda.NecSuf.KacWard.PlaneCellBoundaryVertexEven

namespace Ising2DLambda.KacWard

open scoped symmDiff

/-- The concrete boundary statement follows from the order-only exposed-side proof. -/
theorem planeCellBoundary_nonempty_from_necSuf (cells : Finset GridCell)
    (hcells : cells.Nonempty) : (planeCellBoundary cells).Nonempty := by
  obtain ⟨r, c, hcell, habove⟩ :=
    Ising2DLambda.NecSuf.KacWard.finite_cells_have_exposed_upper_side cells hcells
  exact ⟨(false, (r + 1, c)), planeCellBoundary_upper_edge cells r c hcell habove⟩


/-- 横向きの辺は、上下の二セルの一方だけが選ばれているときに限り境界に入る。 -/
theorem horizontalEdge_mem_planeCellBoundary_iff (cells : Finset GridCell) (r c : ℤ) :
    (false, (r, c)) ∈ planeCellBoundary cells ↔
      Ising2DLambda.NecSuf.KacWard.boundaryParity ((r, c) ∈ cells) ((r - 1, c) ∈ cells) := by
  simp only [planeCellBoundary, Finset.mem_filter, horizontalEdge_mem_cellEdges_iff,
    Bool.false_eq_true, ↓reduceIte, Ising2DLambda.NecSuf.KacWard.boundaryParity]
  tauto

/-- 縦向きの辺は、左右の二セルの一方だけが選ばれているときに限り境界に入る。 -/
theorem verticalEdge_mem_planeCellBoundary_iff (cells : Finset GridCell) (r c : ℤ) :
    (true, (r, c)) ∈ planeCellBoundary cells ↔
      Ising2DLambda.NecSuf.KacWard.boundaryParity ((r, c) ∈ cells) ((r, c - 1) ∈ cells) := by
  simp only [planeCellBoundary, Finset.mem_filter, verticalEdge_mem_cellEdges_iff,
    ↓reduceIte, Ising2DLambda.NecSuf.KacWard.boundaryParity]
  tauto

/-- 対称差への所属は、二つの集合への所属の排他的論理和である。 -/
theorem mem_symmDiff_iff_boundaryParity {α : Type*} [DecidableEq α] (s t : Finset α) (x : α) :
    x ∈ s ∆ t ↔ Ising2DLambda.NecSuf.KacWard.boundaryParity (x ∈ s) (x ∈ t) := by
  simp only [Finset.mem_symmDiff, Ising2DLambda.NecSuf.KacWard.boundaryParity]
  tauto

/-- `claim_plane_cell_boundary_preserves_symmetric_difference`: 各辺で、境界への所属を
二セルの所属の排他的論理和に書き、必要十分版 `boundaryParity_symmDiff` で入れ替える。 -/
theorem planeCellBoundary_symmDiff_from_necSuf (cells₁ cells₂ : Finset GridCell) :
    planeCellBoundary (cells₁ ∆ cells₂) =
      planeCellBoundary cells₁ ∆ planeCellBoundary cells₂ := by
  ext ⟨b, ⟨r, c⟩⟩
  cases b
  · rw [horizontalEdge_mem_planeCellBoundary_iff,
      mem_symmDiff_iff_boundaryParity (planeCellBoundary cells₁) (planeCellBoundary cells₂),
      horizontalEdge_mem_planeCellBoundary_iff, horizontalEdge_mem_planeCellBoundary_iff,
      mem_symmDiff_iff_boundaryParity, mem_symmDiff_iff_boundaryParity]
    exact Ising2DLambda.NecSuf.KacWard.boundaryParity_symmDiff _ _ _ _
  · rw [verticalEdge_mem_planeCellBoundary_iff,
      mem_symmDiff_iff_boundaryParity (planeCellBoundary cells₁) (planeCellBoundary cells₂),
      verticalEdge_mem_planeCellBoundary_iff, verticalEdge_mem_planeCellBoundary_iff,
      mem_symmDiff_iff_boundaryParity, mem_symmDiff_iff_boundaryParity]
    exact Ising2DLambda.NecSuf.KacWard.boundaryParity_symmDiff _ _ _ _

/-- 境界への所属の指示値は、二セルの所属の真偽値が異なるかの指示値に等しい。 -/
private theorem boundary_indicator_eq (P Q R : Prop) [Decidable P] [Decidable Q] [Decidable R]
    (h : R ↔ Ising2DLambda.NecSuf.KacWard.boundaryParity P Q) :
    (if R then (1 : ℕ) else 0) = if decide P != decide Q then 1 else 0 := by
  by_cases hP : P <;> by_cases hQ : Q <;>
    simp [hP, hQ, h, Ising2DLambda.NecSuf.KacWard.boundaryParity]

/-- `claim_plane_cell_boundary_even_at_vertex`: 頂点 `(r, c)` を囲む四セルの所属を真偽値に取り、
四辺の境界への所属を二セルの真偽値の差に書き換えて、必要十分版
`boundaryVertex_even_of_binary_cells` を適用する。 -/
theorem planeCellBoundary_vertex_even_from_necSuf (cells : Finset GridCell) (r c : ℤ) :
    ((if (false, (r, c)) ∈ planeCellBoundary cells then 1 else 0) +
      (if (false, (r, c - 1)) ∈ planeCellBoundary cells then 1 else 0) +
      (if (true, (r, c)) ∈ planeCellBoundary cells then 1 else 0) +
      (if (true, (r - 1, c)) ∈ planeCellBoundary cells then 1 else 0)) % 2 = 0 := by
  rw [boundary_indicator_eq _ _ _ (horizontalEdge_mem_planeCellBoundary_iff cells r c),
    boundary_indicator_eq _ _ _ (horizontalEdge_mem_planeCellBoundary_iff cells r (c - 1)),
    boundary_indicator_eq _ _ _ (verticalEdge_mem_planeCellBoundary_iff cells r c),
    boundary_indicator_eq _ _ _ (verticalEdge_mem_planeCellBoundary_iff cells (r - 1) c)]
  exact Ising2DLambda.NecSuf.KacWard.boundaryVertex_even_of_binary_cells
    (decide ((r, c) ∈ cells)) (decide ((r - 1, c) ∈ cells))
    (decide ((r, c - 1) ∈ cells)) (decide ((r - 1, c - 1) ∈ cells))

end Ising2DLambda.KacWard
