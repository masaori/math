import Ising2DLambda.KacWard.PlaneDualRayHeightVertical
import Ising2DLambda.NecSuf.KacWard.PlaneHeightOneHorizontalEdge

namespace Ising2DLambda.KacWard

theorem planeHeightOne_horizontal_edge_from_necSuf (edges : Finset GridEdge)
    (heven : ∀ r c : ℤ,
      ((if (false, (r, c)) ∈ edges then (1 : ZMod 2) else 0) +
        (if (false, (r, c - 1)) ∈ edges then 1 else 0) +
        (if (true, (r, c)) ∈ edges then 1 else 0) +
        (if (true, (r - 1, c)) ∈ edges then 1 else 0)) = 0)
    (r c : ℤ) :
    ((planeDualRayHeight edges r c = 1 ∧
        planeDualRayHeight edges (r - 1) c ≠ 1) ∨
      (planeDualRayHeight edges r c ≠ 1 ∧
        planeDualRayHeight edges (r - 1) c = 1)) ↔
      (false, (r, c)) ∈ edges := by
  have h := Ising2DLambda.NecSuf.KacWard.binaryHeight_horizontal_edge
    (planeDualRayHeight edges r c) (planeDualRayHeight edges (r - 1) c)
    (if (false, (r, c)) ∈ edges then 1 else 0)
    (planeDualRayHeight_vertical edges heven r c)
  simpa using h

/-- `claim_plane_height_one_horizontal_edge` の後半を必要十分版から導く。 -/
theorem planeHeightOne_horizontal_boundary_from_necSuf (edges : Finset GridEdge)
    (heven : ∀ r c : ℤ,
      ((if (false, (r, c)) ∈ edges then (1 : ZMod 2) else 0) +
        (if (false, (r, c - 1)) ∈ edges then 1 else 0) +
        (if (true, (r, c)) ∈ edges then 1 else 0) +
        (if (true, (r - 1, c)) ∈ edges then 1 else 0)) = 0)
    (cells : Finset GridCell)
    (hcell : ∀ r c : ℤ, (r, c) ∈ cells ↔ planeDualRayHeight edges r c = 1)
    (r c : ℤ) :
    (false, (r, c)) ∈ planeCellBoundary cells ↔ (false, (r, c)) ∈ edges := by
  have hb : (false, (r, c)) ∈ planeCellBoundary cells ↔
      (((r, c) ∈ cells ∧ (r - 1, c) ∉ cells) ∨
        ((r, c) ∉ cells ∧ (r - 1, c) ∈ cells)) := by
    simp only [planeCellBoundary, Finset.mem_filter, horizontalEdge_mem_cellEdges_iff,
      Bool.false_eq_true, ↓reduceIte]
    tauto
  exact Ising2DLambda.NecSuf.KacWard.binaryHeight_horizontal_boundary_necSuf
    (planeDualRayHeight edges r c) (planeDualRayHeight edges (r - 1) c)
    (if (false, (r, c)) ∈ edges then 1 else 0)
    (planeDualRayHeight_vertical edges heven r c)
    _ _ _ _ (hcell r c) (hcell (r - 1) c) hb (by by_cases h : (false, (r, c)) ∈ edges <;> simp [h])

end Ising2DLambda.KacWard
