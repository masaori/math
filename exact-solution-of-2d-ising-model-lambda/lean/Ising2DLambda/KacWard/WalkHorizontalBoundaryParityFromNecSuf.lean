/-
具体版が必要十分版の特殊化として得られることの導出。

下側・上側のセルの右向き半直線の交差数と、共有する横辺の通過回数を必要十分版へ渡す。
-/
import Ising2DLambda.KacWard.WalkHorizontalBoundaryParity
import Ising2DLambda.NecSuf.KacWard.AdjacentCellsBoundaryParity
import Ising2DLambda.NecSuf.KacWard.WalkVerticalBoundaryParity

namespace Ising2DLambda.KacWard

/-- `claim_horizontal_walk_edge_odd_boundary` を必要十分版 `odd_shared_edge_cell_boundary_necSuf` から導く。
横辺 `(false, (r+1, c))` の両側のセルを `(r+1, c)` と `(r, c)`、交差数を右半直線の交差数に取り、
上下隣接の偶奇を具体版 `verticallyAdjacentCells_boundaryParity_ofWalk` で供給する。必要十分版の
境界辺の述語は、有限セル集合の境界辺 `planeCellBoundary` の横辺の場合に読み替える。 -/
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
  have hcell : ∀ x : GridCell,
      x ∈ (↑cells : Set GridCell) ↔ Odd (rightRayVerticalCrossingCount γ hγ x.1 x.2) := by
    intro x
    simp only [cells, Finset.mem_coe, Set.Finite.mem_toFinset, oddRayInteriorCellsOfWalk,
      Set.mem_setOf_eq]
  have hboundary := Ising2DLambda.NecSuf.KacWard.odd_shared_edge_cell_boundary_necSuf
    (fun e : GridEdge => e.2) (fun e : GridEdge => (e.2.1 - 1, e.2.2)) (↑cells : Set GridCell)
    (fun x : GridCell => rightRayVerticalCrossingCount γ hγ x.1 x.2) (false, (r + 1, c))
    _ hcell
    (by simpa using verticallyAdjacentCells_boundaryParity_ofWalk γ hγ hh hv r c) hodd
  simp only [Ising2DLambda.NecSuf.KacWard.cellSetBoundaryEdgeNecSuf, Finset.mem_coe]
    at hboundary
  change (false, (r + 1, c)) ∈ planeCellBoundary cells
  simp only [planeCellBoundary, Finset.mem_filter, horizontalEdge_mem_cellEdges_iff,
    Bool.false_eq_true, ↓reduceIte]
  exact hboundary

/-- `claim_walk_step_edge_interior_boundary` を必要十分版 `walk_step_edge_boundary_necSuf` から導く。
点列を持ち上げ点の組、変位の族を四つの単位変位 `(1,0)`・`(-1,0)`・`(0,1)`・`(0,-1)` に取る。
`P j` と `P j + δ i` を結ぶ辺の通過回数は、単位格子歩なので縦辺・横辺の通過回数に読み替える。
通過回数が一以下であることは `liftedWalkCoordinates_incident_counts_le_one`、奇数回通る辺が境界辺で
あることは `verticalEdge_oddRay_boundary_ofWalk`・`horizontalEdge_oddRay_boundary_ofWalk` が与える。 -/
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
  have hunit : IsUnitGridWalk (m + 1) row col := liftedWalkCoordinates_unit γ
  let δ : Fin 4 → ℤ × ℤ := ![(1, 0), (-1, 0), (0, 1), (0, -1)]
  let P : ℕ → ℤ × ℤ := fun k => (row k, col k)
  let a : ℤ := row j
  let b : ℤ := col j
  let count : Fin 4 → ℕ := ![
    verticalEdgeTraversalCount (m + 1) row col a b,
    verticalEdgeTraversalCount (m + 1) row col (a - 1) b,
    horizontalEdgeTraversalCount (m + 1) row col a b,
    horizontalEdgeTraversalCount (m + 1) row col a (b - 1)]
  let B : Fin 4 → Prop := fun i => ![
    (true, (a, b)), (true, (a - 1, b)), (false, (a, b)), (false, (a, b - 1))] i ∈
      planeCellBoundary cells
  -- `P j` と `P j + δ i` を結ぶ辺の通過回数を、縦辺・横辺の通過回数へ読み替える
  have hread : ∀ i : Fin 4,
      (∑ k ∈ Finset.range (m + 1),
        if (P k = P j ∧ P (k + 1) = P j + δ i) ∨ (P k = P j + δ i ∧ P (k + 1) = P j)
        then 1 else 0) = count i := by
    intro i
    fin_cases i <;>
      simp only [count, verticalEdgeTraversalCount, horizontalEdgeTraversalCount] <;>
      (apply Finset.sum_congr rfl
       intro k hk
       rcases hunit k (Finset.mem_range.mp hk) with
         ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ <;>
         simp only [P, δ, a, b, crossesRowLevel, crossesColLevel, Prod.ext_iff, Prod.fst_add,
           Prod.snd_add, h₁, h₂] <;>
         simp <;> split_ifs <;> omega)
  have hstep : ∃ i, P (j + 1) = P j + δ i := by
    rcases hunit j hj with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
    · exact ⟨0, by simp [P, δ, h₁, h₂]⟩
    · exact ⟨1, by simp [P, δ, h₁, h₂, sub_eq_add_neg]⟩
    · exact ⟨2, by simp [P, δ, h₁, h₂]⟩
    · exact ⟨3, by simp [P, δ, h₁, h₂, sub_eq_add_neg]⟩
  have hle : ∀ i : Fin 4, count i ≤ 1 := by
    obtain ⟨h₁, h₂, h₃, h₄⟩ := liftedWalkCoordinates_incident_counts_le_one
      γ hγ hh hv hdistinct j hj
    intro i
    fin_cases i
    · exact h₂
    · exact h₁
    · exact h₄
    · exact h₃
  have hboundary : ∀ i : Fin 4, Odd (count i) → B i := by
    intro i ho
    fin_cases i
    · show (true, (a, b)) ∈ planeCellBoundary cells
      simpa only [sub_add_cancel] using
        verticalEdge_oddRay_boundary_ofWalk γ hγ hh hv a (b - 1)
          (by simpa [count, row, col] using ho)
    · show (true, (a - 1, b)) ∈ planeCellBoundary cells
      simpa only [sub_add_cancel] using
        verticalEdge_oddRay_boundary_ofWalk γ hγ hh hv (a - 1) (b - 1)
          (by simpa [count, row, col] using ho)
    · show (false, (a, b)) ∈ planeCellBoundary cells
      simpa only [sub_add_cancel] using
        horizontalEdge_oddRay_boundary_ofWalk γ hγ hh hv (a - 1) b
          (by simpa [count, row, col] using ho)
    · show (false, (a, b - 1)) ∈ planeCellBoundary cells
      simpa only [sub_add_cancel] using
        horizontalEdge_oddRay_boundary_ofWalk γ hγ hh hv (a - 1) (b - 1)
          (by simpa [count, row, col] using ho)
  obtain ⟨i, hi, hB⟩ := Ising2DLambda.NecSuf.KacWard.walk_step_edge_boundary_necSuf
    δ (m + 1) P j hj hstep B (fun i => (hread i).symm ▸ hle i)
    (fun i ho => hboundary i ((hread i) ▸ ho))
  fin_cases i
  · left
    simp only [P, δ, Prod.ext_iff] at hi
    exact ⟨by simpa using hi.1, by simpa using hi.2, hB⟩
  · right; left
    simp only [P, δ, Prod.ext_iff] at hi
    exact ⟨by simpa [sub_eq_add_neg] using hi.1, by simpa using hi.2, hB⟩
  · right; right; left
    simp only [P, δ, Prod.ext_iff] at hi
    exact ⟨by simpa using hi.1, by simpa using hi.2, hB⟩
  · right; right; right
    simp only [P, δ, Prod.ext_iff] at hi
    exact ⟨by simpa using hi.1, by simpa [sub_eq_add_neg] using hi.2, hB⟩

end Ising2DLambda.KacWard
