/-
具体版が必要十分版の特殊化として得られることの導出。

頂点 `(r,c)` の四セルの所属を四つの真偽値に取る。境界頂点の判定（接するセルが 1・2・3 個であることと、
隣り合う二セルの所属が食い違うこと）と、境界頂点に接する境界辺がちょうど二本であることを、
必要十分版の四値の主張から得る。
-/
import Ising2DLambda.KacWard.CellBoundaryVertices
import Ising2DLambda.NecSuf.KacWard.BoundaryVertexIncidence

namespace Ising2DLambda.KacWard

/-- 頂点に接するセルの個数が 1・2・3 のいずれかであることと、隣り合う二セルの所属が
食い違うことの同値（`vertexCellIncidenceCount_boundary_criterion`）を、必要十分版
`boundary_vertex_incidence_necSuf` から導く。 -/
theorem vertexCellIncidenceCount_boundary_criterion_from_necSuf
    (cells : Finset GridCell) (r c : ℤ) :
    (vertexCellIncidenceCount cells (r, c) = 1 ∨
      vertexCellIncidenceCount cells (r, c) = 2 ∨
      vertexCellIncidenceCount cells (r, c) = 3) ↔
      ¬ ((r, c) ∈ cells ↔ (r - 1, c) ∈ cells) ∨
      ¬ ((r, c - 1) ∈ cells ↔ (r - 1, c - 1) ∈ cells) ∨
      ¬ ((r, c) ∈ cells ↔ (r, c - 1) ∈ cells) ∨
      ¬ ((r - 1, c) ∈ cells ↔ (r - 1, c - 1) ∈ cells) := by
  rw [vertexCellIncidenceCount_quadrants]
  simpa using Ising2DLambda.NecSuf.KacWard.boundary_vertex_incidence_necSuf
    (decide ((r, c) ∈ cells)) (decide ((r - 1, c) ∈ cells))
    (decide ((r, c - 1) ∈ cells)) (decide ((r - 1, c - 1) ∈ cells))

private theorem horizontal_boundary_iff' (cells : Finset GridCell) (r c : ℤ) :
    (false, (r, c)) ∈ planeCellBoundary cells ↔
      ¬ ((r, c) ∈ cells ↔ (r - 1, c) ∈ cells) := by
  simp only [planeCellBoundary, Finset.mem_filter, horizontalEdge_mem_cellEdges_iff,
    Bool.false_eq_true, ↓reduceIte]
  tauto

private theorem vertical_boundary_iff' (cells : Finset GridCell) (r c : ℤ) :
    (true, (r, c)) ∈ planeCellBoundary cells ↔
      ¬ ((r, c) ∈ cells ↔ (r, c - 1) ∈ cells) := by
  simp only [planeCellBoundary, Finset.mem_filter, verticalEdge_mem_cellEdges_iff,
    ↓reduceIte]
  tauto

/-- 境界頂点に接する境界辺がちょうど二本であること（`cellBoundaryVertices_two_incident_edges`）を、
必要十分版 `boundary_vertex_two_changes` から導く。四セルを北西・北東・南東・南西の巡回順に並べると、
四本の辺はそれぞれ巡回順で隣り合う二セルの間にあり、辺が境界であることは二セルの所属が食い違うことである。 -/
theorem cellBoundaryVertices_two_incident_edges_from_necSuf
    (cells : Finset GridCell) (r c : ℤ)
    (hv : (r, c) ∈ cellBoundaryVertices cells)
    (hdiag₁ : ¬ ((r - 1, c - 1) ∈ cells ∧ (r - 1, c) ∉ cells ∧
      (r, c) ∈ cells ∧ (r, c - 1) ∉ cells))
    (hdiag₂ : ¬ ((r - 1, c - 1) ∉ cells ∧ (r - 1, c) ∈ cells ∧
      (r, c) ∉ cells ∧ (r, c - 1) ∈ cells)) :
    (if (false, (r, c)) ∈ planeCellBoundary cells then 1 else 0) +
      (if (false, (r, c - 1)) ∈ planeCellBoundary cells then 1 else 0) +
      (if (true, (r, c)) ∈ planeCellBoundary cells then 1 else 0) +
      (if (true, (r - 1, c)) ∈ planeCellBoundary cells then 1 else 0) = 2 := by
  have hcriterion := (vertexCellIncidenceCount_boundary_criterion_from_necSuf cells r c).mp
    ((cellBoundaryVertices_iff_incidence_one_to_three cells r c).mp hv)
  have h := Ising2DLambda.NecSuf.KacWard.boundary_vertex_two_changes
    (decide ((r - 1, c - 1) ∈ cells)) (decide ((r - 1, c) ∈ cells))
    (decide ((r, c) ∈ cells)) (decide ((r, c - 1) ∈ cells))
    (by simp only [ne_eq, decide_eq_decide]; tauto)
    (by simpa using hdiag₁) (by simpa using hdiag₂)
  have e₁ : (if (false, (r, c)) ∈ planeCellBoundary cells then 1 else 0) =
      (if decide ((r - 1, c) ∈ cells) ≠ decide ((r, c) ∈ cells) then 1 else 0) := by
    simp only [horizontal_boundary_iff', ne_eq, decide_eq_decide, iff_comm]
  have e₂ : (if (false, (r, c - 1)) ∈ planeCellBoundary cells then 1 else 0) =
      (if decide ((r, c - 1) ∈ cells) ≠ decide ((r - 1, c - 1) ∈ cells) then 1 else 0) := by
    simp only [horizontal_boundary_iff', ne_eq, decide_eq_decide]
  have e₃ : (if (true, (r, c)) ∈ planeCellBoundary cells then 1 else 0) =
      (if decide ((r, c) ∈ cells) ≠ decide ((r, c - 1) ∈ cells) then 1 else 0) := by
    simp only [vertical_boundary_iff', ne_eq, decide_eq_decide]
  have e₄ : (if (true, (r - 1, c)) ∈ planeCellBoundary cells then 1 else 0) =
      (if decide ((r - 1, c - 1) ∈ cells) ≠ decide ((r - 1, c) ∈ cells) then 1 else 0) := by
    simp only [vertical_boundary_iff', ne_eq, decide_eq_decide, iff_comm]
  rw [e₁, e₂, e₃, e₄]
  omega

end Ising2DLambda.KacWard
