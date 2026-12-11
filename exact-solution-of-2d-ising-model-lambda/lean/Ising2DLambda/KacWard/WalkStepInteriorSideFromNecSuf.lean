/-
具体版が必要十分版の特殊化として得られることの導出。

歩の辺が内部セルの境界辺であること（`vertexSimpleWalk_step_mem_interiorBoundary`）を境界辺集合の定義で
「左右の二セルのちょうど一方が内部」へ読み替え、四つの場合の左右のセルを本文の向きどおりに置いて必要十分版を適用する。
-/
import Ising2DLambda.KacWard.WalkStepInteriorSide
import Ising2DLambda.NecSuf.KacWard.WalkStepInteriorSide

namespace Ising2DLambda.KacWard

/-- `vertexSimpleWalk_step_interior_side` を必要十分版から導く。 -/
theorem vertexSimpleWalk_step_interior_side_from_necSuf
    {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (hdistinct : Function.Injective
      (fun i : Fin (m + 1) => planeLift γ i.castSucc))
    (j : ℕ) (hj : j < m + 1) :
    let row : ℕ → ℤ := fun k => (planeLift γ (Fin.ofNat (m + 2) k)).1
    let col : ℕ → ℤ := fun k => (planeLift γ (Fin.ofNat (m + 2) k)).2
    let cells := (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset
    ∃ left : Bool,
      (row (j + 1) = row j + 1 ∧ col (j + 1) = col j ∧
        ((row j, col j) ∈ cells ↔ left = true) ∧
        ((row j, col j - 1) ∈ cells ↔ left = false)) ∨
      (row (j + 1) = row j - 1 ∧ col (j + 1) = col j ∧
        ((row j - 1, col j - 1) ∈ cells ↔ left = true) ∧
        ((row j - 1, col j) ∈ cells ↔ left = false)) ∨
      (row (j + 1) = row j ∧ col (j + 1) = col j + 1 ∧
        ((row j - 1, col j) ∈ cells ↔ left = true) ∧
        ((row j, col j) ∈ cells ↔ left = false)) ∨
      (row (j + 1) = row j ∧ col (j + 1) = col j - 1 ∧
        ((row j, col j - 1) ∈ cells ↔ left = true) ∧
        ((row j - 1, col j - 1) ∈ cells ↔ left = false)) := by
  intro row col cells
  have hstep := vertexSimpleWalk_step_mem_interiorBoundary γ hγ hh hv hdistinct j hj
  change (row (j + 1) = row j + 1 ∧ col (j + 1) = col j ∧
      (true, (row j, col j)) ∈ planeCellBoundary cells) ∨
    (row (j + 1) = row j - 1 ∧ col (j + 1) = col j ∧
      (true, (row j - 1, col j)) ∈ planeCellBoundary cells) ∨
    (row (j + 1) = row j ∧ col (j + 1) = col j + 1 ∧
      (false, (row j, col j)) ∈ planeCellBoundary cells) ∨
    (row (j + 1) = row j ∧ col (j + 1) = col j - 1 ∧
      (false, (row j, col j - 1)) ∈ planeCellBoundary cells) at hstep
  apply Ising2DLambda.NecSuf.KacWard.boundary_step_interior_side_cases_necSuf
  rcases hstep with h | h | h | h
  · have hs := (Finset.mem_filter.mp h.2.2).2
    dsimp at hs
    exact Or.inl ⟨h.1, h.2.1, by simpa [row, col, cells] using hs⟩
  · have hs := (Finset.mem_filter.mp h.2.2).2
    dsimp at hs
    refine Or.inr (Or.inl ⟨h.1, h.2.1, ?_⟩)
    rcases hs with hs | hs
    · exact Or.inr ⟨by simpa [row, col, cells] using hs.2, by simpa [row, col, cells] using hs.1⟩
    · exact Or.inl ⟨by simpa [row, col, cells] using hs.2, by simpa [row, col, cells] using hs.1⟩
  · have hs := (Finset.mem_filter.mp h.2.2).2
    dsimp at hs
    refine Or.inr (Or.inr (Or.inl ⟨h.1, h.2.1, ?_⟩))
    rcases hs with hs | hs
    · exact Or.inr ⟨by simpa [row, col, cells] using hs.2, by simpa [row, col, cells] using hs.1⟩
    · exact Or.inl ⟨by simpa [row, col, cells] using hs.2, by simpa [row, col, cells] using hs.1⟩
  · have hs := (Finset.mem_filter.mp h.2.2).2
    dsimp at hs
    exact Or.inr (Or.inr (Or.inr ⟨h.1, h.2.1, by simpa [row, col, cells] using hs⟩))

end Ising2DLambda.KacWard
