/-
具体版が必要十分版の特殊化として得られることの導出。

辺の全体を高さ一のセル集合の辺 `cellEdges cells`、二値の高さを「高さが一か」、辺の両側のセルを
`(r, c)` と、横向きなら `(r - 1, c)`・縦向きなら `(r, c - 1)` に取る。選ばれた辺が `cellEdges cells`
に入ること、跳びの条件（辺が選ばれる ⇔ 両側の高さが異なる）は、横向き・縦向きの局所補題
`planeHeightOne_horizontal_edge`・`planeHeightOne_vertical_edge` が与え、必要十分版
`binaryHeight_boundary` を適用する。
-/
import Ising2DLambda.KacWard.PlaneHeightOneBoundary
import Ising2DLambda.NecSuf.KacWard.PlaneHeightOneBoundary

namespace Ising2DLambda.KacWard

/-- 辺の一方の側のセル。 -/
def gridEdgeFirstSide (e : GridEdge) : GridCell := (e.2.1, e.2.2)

/-- 辺のもう一方の側のセル（横向きは下、縦向きは左）。 -/
def gridEdgeSecondSide (e : GridEdge) : GridCell :=
  if e.1 then (e.2.1, e.2.2 - 1) else (e.2.1 - 1, e.2.2)

/-- `claim_plane_dual_ray_height_one_boundary` を必要十分版から導く。 -/
theorem planeHeightOne_boundary_from_necSuf (edges : Finset GridEdge)
    (heven : ∀ r c : ℤ,
      ((if (false, (r, c)) ∈ edges then (1 : ZMod 2) else 0) +
        (if (false, (r, c - 1)) ∈ edges then 1 else 0) +
        (if (true, (r, c)) ∈ edges then 1 else 0) +
        (if (true, (r - 1, c)) ∈ edges then 1 else 0)) = 0) :
    ∃ cells : Finset GridCell,
      (∀ r c : ℤ, (r, c) ∈ cells ↔ planeDualRayHeight edges r c = 1) ∧
        planeCellBoundary cells = edges := by
  obtain ⟨cells, hcell⟩ := planeDualRayHeight_one_cells_finite edges heven
  refine ⟨cells, hcell, ?_⟩
  let height : GridCell → Bool := fun x => decide (planeDualRayHeight edges x.1 x.2 = 1)
  have hheight : ∀ x, x ∈ cells ↔ height x = true := by
    rintro ⟨r, c⟩
    simp [height, hcell r c]
  -- 辺が選ばれることは、両側の高さが異なることと同値（横向き・縦向きの局所補題）。
  have hjumpAll : ∀ e : GridEdge,
      e ∈ edges ↔ height (gridEdgeFirstSide e) ≠ height (gridEdgeSecondSide e) := by
    rintro ⟨b, r, c⟩
    cases b
    · rw [← planeHeightOne_horizontal_edge edges heven r c]
      simp only [height, gridEdgeFirstSide, gridEdgeSecondSide, Bool.false_eq_true,
        ↓reduceIte, ne_eq, decide_eq_decide]
      tauto
    · rw [← planeHeightOne_vertical_edge edges r c]
      simp only [height, gridEdgeFirstSide, gridEdgeSecondSide, ↓reduceIte, ne_eq,
        decide_eq_decide]
      tauto
  have hselected : edges ⊆ cellEdges cells := by
    rintro ⟨b, r, c⟩ he
    have hj := (hjumpAll _).mp he
    cases b
    · apply (horizontalEdge_mem_cellEdges_iff cells r c).2
      rw [hheight, hheight]
      simp only [gridEdgeFirstSide, gridEdgeSecondSide, Bool.false_eq_true, ↓reduceIte] at hj
      cases h₁ : height (r, c) <;> cases h₂ : height (r - 1, c) <;> simp_all
    · apply (verticalEdge_mem_cellEdges_iff cells r c).2
      rw [hheight, hheight]
      simp only [gridEdgeFirstSide, gridEdgeSecondSide, ↓reduceIte] at hj
      cases h₁ : height (r, c) <;> cases h₂ : height (r, c - 1) <;> simp_all
  have hboundary : planeCellBoundary cells =
      (cellEdges cells).filter (fun e =>
        ((gridEdgeFirstSide e ∈ cells ∧ gridEdgeSecondSide e ∉ cells) ∨
          (gridEdgeFirstSide e ∉ cells ∧ gridEdgeSecondSide e ∈ cells))) := by
    unfold planeCellBoundary
    apply Finset.filter_congr
    rintro ⟨b, r, c⟩ _
    cases b <;> simp [gridEdgeFirstSide, gridEdgeSecondSide]
  rw [hboundary]
  exact Ising2DLambda.NecSuf.KacWard.binaryHeight_boundary (cellEdges cells) edges cells
    gridEdgeFirstSide gridEdgeSecondSide height hselected hheight
    (fun e _ => hjumpAll e)

end Ising2DLambda.KacWard
