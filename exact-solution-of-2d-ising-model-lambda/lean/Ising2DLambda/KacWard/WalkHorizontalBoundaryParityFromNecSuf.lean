/-
具体版が必要十分版の特殊化として得られることの導出。

下側・上側のセルの右向き半直線の交差数と、共有する横辺の通過回数を必要十分版へ渡す。
-/
import Ising2DLambda.KacWard.WalkHorizontalBoundaryParity
import Ising2DLambda.NecSuf.KacWard.AdjacentCellsBoundaryParity
import Ising2DLambda.NecSuf.KacWard.WalkVerticalBoundaryParity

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

/-- `claim_walk_step_edge_interior_boundary`: 一歩が四つの接する辺のどれを通るかの表
（`walkStep_edgeTraversal_one`）と各辺の通過回数が高々一であること
（`liftedWalkCoordinates_incident_counts_le_one`）を、その向きへ進むときだけ数えた通過回数として
必要十分版 `simple_step_boundary_of_four_cases` へ渡す。奇数回通る辺が境界辺であることは
`verticalEdge_oddRay_boundary_ofWalk`・`horizontalEdge_oddRay_boundary_ofWalk` が与える。 -/
theorem vertexSimpleWalk_step_mem_interiorBoundary_from_necSuf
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
    (row (j + 1) = row j + 1 ∧ col (j + 1) = col j ∧
      (true, (row j, col j)) ∈ planeCellBoundary cells) ∨
    (row (j + 1) = row j - 1 ∧ col (j + 1) = col j ∧
      (true, (row j - 1, col j)) ∈ planeCellBoundary cells) ∨
    (row (j + 1) = row j ∧ col (j + 1) = col j + 1 ∧
      (false, (row j, col j)) ∈ planeCellBoundary cells) ∨
    (row (j + 1) = row j ∧ col (j + 1) = col j - 1 ∧
      (false, (row j, col j - 1)) ∈ planeCellBoundary cells) := by
  classical
  intro row col cells
  have hle := liftedWalkCoordinates_incident_counts_le_one
    γ hγ hh hv hdistinct j hj
  have hstep := walkStep_edgeTraversal_one (m + 1) row col j hj
    (liftedWalkCoordinates_unit γ) hle
  -- 四つの向きの各々で、その向きへ進むときだけ数えた接する辺の通過回数。
  let north : ℕ := if row (j + 1) = row j + 1 ∧ col (j + 1) = col j then
    verticalEdgeTraversalCount (m + 1) row col (row j) (col j) else 0
  let south : ℕ := if row (j + 1) = row j - 1 ∧ col (j + 1) = col j then
    verticalEdgeTraversalCount (m + 1) row col (row j - 1) (col j) else 0
  let east : ℕ := if row (j + 1) = row j ∧ col (j + 1) = col j + 1 then
    horizontalEdgeTraversalCount (m + 1) row col (row j) (col j) else 0
  let west : ℕ := if row (j + 1) = row j ∧ col (j + 1) = col j - 1 then
    horizontalEdgeTraversalCount (m + 1) row col (row j) (col j - 1) else 0
  have hpos : 0 < north ∨ 0 < south ∨ 0 < east ∨ 0 < west := by
    rcases hstep with h | h | h | h
    · left
      have hone : north = 1 := by
        simp only [north, if_pos (And.intro h.1 h.2.1)]
        exact h.2.2
      omega
    · right; left
      have hone : south = 1 := by
        simp only [south, if_pos (And.intro h.1 h.2.1)]
        exact h.2.2
      omega
    · right; right; left
      have hone : east = 1 := by
        simp only [east, if_pos (And.intro h.1 h.2.1)]
        exact h.2.2
      omega
    · right; right; right
      have hone : west = 1 := by
        simp only [west, if_pos (And.intro h.1 h.2.1)]
        exact h.2.2
      omega
  have hbound : north ≤ 1 ∧ south ≤ 1 ∧ east ≤ 1 ∧ west ≤ 1 := by
    obtain ⟨h₁, h₂, h₃, h₄⟩ := hle
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [north]; split_ifs <;> omega
    · simp only [south]; split_ifs <;> omega
    · simp only [east]; split_ifs <;> omega
    · simp only [west]; split_ifs <;> omega
  refine Ising2DLambda.NecSuf.KacWard.simple_step_boundary_of_four_cases
    north south east west _ _ _ _ hpos hbound ?_ ?_ ?_ ?_
  · intro ho
    by_cases hd : row (j + 1) = row j + 1 ∧ col (j + 1) = col j
    · simp only [north, if_pos hd] at ho
      exact ⟨hd.1, hd.2, by
        simpa only [sub_add_cancel] using
          (verticalEdge_oddRay_boundary_ofWalk γ hγ hh hv (row j) (col j - 1)
            (by simpa [row, col] using ho))⟩
    · simp only [north, if_neg hd] at ho
      exact absurd ho (by decide)
  · intro ho
    by_cases hd : row (j + 1) = row j - 1 ∧ col (j + 1) = col j
    · simp only [south, if_pos hd] at ho
      exact ⟨hd.1, hd.2, by
        simpa only [sub_add_cancel] using
          (verticalEdge_oddRay_boundary_ofWalk γ hγ hh hv (row j - 1) (col j - 1)
            (by simpa [row, col] using ho))⟩
    · simp only [south, if_neg hd] at ho
      exact absurd ho (by decide)
  · intro ho
    by_cases hd : row (j + 1) = row j ∧ col (j + 1) = col j + 1
    · simp only [east, if_pos hd] at ho
      exact ⟨hd.1, hd.2, by
        simpa only [sub_add_cancel] using
          (horizontalEdge_oddRay_boundary_ofWalk γ hγ hh hv (row j - 1) (col j)
            (by simpa [row, col] using ho))⟩
    · simp only [east, if_neg hd] at ho
      exact absurd ho (by decide)
  · intro ho
    by_cases hd : row (j + 1) = row j ∧ col (j + 1) = col j - 1
    · simp only [west, if_pos hd] at ho
      exact ⟨hd.1, hd.2, by
        simpa only [sub_add_cancel] using
          (horizontalEdge_oddRay_boundary_ofWalk γ hγ hh hv (row j - 1) (col j - 1)
            (by simpa [row, col] using ho))⟩
    · simp only [west, if_neg hd] at ho
      exact absurd ho (by decide)

end Ising2DLambda.KacWard
