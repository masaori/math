/-
具体版 `cellBoundary_turn_sum`・`interiorCellsOfWalk_boundary_turn_sum` を、必要十分版
`boundary_turn_sum` を境界頂点・セルの頂点・接続数・局所回転数へ適用して導く。
局所回転数の表は `cellBoundary_turn_by_incidence`、境界頂点の類は
`cellBoundaryVertices_iff_incidence_one_to_three` から渡す。
-/
import Ising2DLambda.KacWard.BoundaryVertexTurnSum
import Ising2DLambda.NecSuf.KacWard.BoundaryVertexTurnSum

namespace Ising2DLambda.KacWard

theorem cellBoundary_turn_sum_from_necSuf (cells : Finset GridCell)
    (hdiag : ∀ r c : ℤ,
      ¬ ((r - 1, c - 1) ∈ cells ∧ (r - 1, c) ∉ cells ∧
        (r, c) ∈ cells ∧ (r, c - 1) ∉ cells) ∧
      ¬ ((r - 1, c - 1) ∉ cells ∧ (r - 1, c) ∈ cells ∧
        (r, c) ∉ cells ∧ (r, c - 1) ∈ cells)) :
    (∑ v ∈ cellBoundaryVertices cells,
      directionPairTurning (cellBoundaryIncoming cells v.1 v.2)
        (cellBoundaryOutgoing cells v.1 v.2)) =
      (verticesWithIncidence cells 3).card -
        (verticesWithIncidence cells 1).card := by
  classical
  have h := Ising2DLambda.NecSuf.KacWard.boundary_turn_sum
    (cellVertices cells) (cellBoundaryVertices cells) (vertexCellIncidenceCount cells)
    (fun v => directionPairTurning (cellBoundaryIncoming cells v.1 v.2)
      (cellBoundaryOutgoing cells v.1 v.2))
    (by
      intro v hv
      obtain ⟨h₁, h₂⟩ := hdiag v.1 v.2
      rw [cellBoundary_turn_by_incidence cells v.1 v.2 hv h₁ h₂]
      by_cases h : vertexCellIncidenceCount cells v = 1 <;>
        by_cases h' : vertexCellIncidenceCount cells v = 3 <;> simp_all)
    (fun v => by
      rcases v with ⟨r, c⟩
      exact cellBoundaryVertices_iff_incidence_one_to_three cells r c)
    (by
      intro v hpos
      obtain ⟨x, hx⟩ := Finset.card_pos.mp hpos
      exact Finset.mem_biUnion.mpr ⟨x, (Finset.mem_filter.mp hx).1,
        (Finset.mem_filter.mp hx).2⟩)
  simpa [verticesWithIncidence] using h

theorem interiorCellsOfWalk_boundary_turn_sum_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (hdistinct : Function.Injective
      (fun i : Fin (m + 1) => planeLift γ i.castSucc)) :
    let cells := (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset
    (∑ v ∈ cellBoundaryVertices cells,
      directionPairTurning (cellBoundaryIncoming cells v.1 v.2)
        (cellBoundaryOutgoing cells v.1 v.2)) =
      (verticesWithIncidence cells 3).card -
        (verticesWithIncidence cells 1).card := by
  classical
  dsimp only
  let cells := (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset
  change (∑ v ∈ cellBoundaryVertices cells,
      directionPairTurning (cellBoundaryIncoming cells v.1 v.2)
        (cellBoundaryOutgoing cells v.1 v.2)) =
      (verticesWithIncidence cells 3).card -
        (verticesWithIncidence cells 1).card
  apply cellBoundary_turn_sum_from_necSuf cells
  intro r c
  have hbit (n : ℕ) : (if Odd n then (1 : ℕ) else 0) = n % 2 := by
    by_cases h : Odd n
    · simp [h, Nat.odd_iff.mp h]
    · have hzero : n % 2 = 0 := by
        have hlt := Nat.mod_lt n (by omega : 0 < 2)
        have hone : n % 2 ≠ 1 := fun he => h (Nat.odd_iff.mpr he)
        omega
      simp [h, hzero]
  have hcell (a b : ℤ) :
      (if (a, b) ∈ cells then (1 : ℕ) else 0) =
        rightRayVerticalCrossingCount γ hγ a b % 2 := by
    simp only [cells, Set.Finite.mem_toFinset, oddRayInteriorCellsOfWalk, Set.mem_setOf_eq]
    exact hbit _
  have hdiag := boundaryVertex_diagonalContactExcluded_ofWalk
    γ hγ hh hv hdistinct r c
  rw [← hcell (r - 1) (c - 1), ← hcell (r - 1) c,
    ← hcell r c, ← hcell r (c - 1)] at hdiag
  constructor
  · intro h
    exact hdiag.1 (by simp [h.1, h.2.1, h.2.2.1, h.2.2.2])
  · intro h
    exact hdiag.2.1 (by simp [h.1, h.2.1, h.2.2.1, h.2.2.2])

end Ising2DLambda.KacWard
