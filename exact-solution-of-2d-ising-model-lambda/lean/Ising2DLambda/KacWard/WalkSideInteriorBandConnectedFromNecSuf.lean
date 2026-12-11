/-
具体版が必要十分版の特殊化として得られることの導出。

訪問頂点ごとの内側セル弧と、隣接する弧の共通セルを有限鎖の補題へ渡す。
-/
import Ising2DLambda.KacWard.WalkSideInteriorBandConnected
import Ising2DLambda.NecSuf.KacWard.WalkSideInteriorBandConnected

namespace Ising2DLambda.KacWard

open Ising2DLambda.NecSuf.KacWard

theorem cellEdgeAdjacent_from_necSuf (p q : ℤ × ℤ) :
    CellEdgeAdjacent p q ↔
      Ising2DLambda.NecSuf.KacWard.cellEdgeAdjacent
        (fun p q : ℤ × ℤ =>
          q.1 = p.1 ∧ (q.2 = p.2 - 1 ∨ q.2 = p.2 + 1))
        (fun p q : ℤ × ℤ =>
          q.2 = p.2 ∧ (q.1 = p.1 - 1 ∨ q.1 = p.1 + 1)) p q :=
  Iff.rfl

theorem edgeConnectedCellSet_from_necSuf (S : Set (ℤ × ℤ)) :
    EdgeConnectedCellSet S ↔
      Ising2DLambda.NecSuf.KacWard.ConnectedBy
        (Ising2DLambda.NecSuf.KacWard.cellEdgeAdjacent
          (fun p q : ℤ × ℤ =>
            q.1 = p.1 ∧ (q.2 = p.2 - 1 ∨ q.2 = p.2 + 1))
          (fun p q : ℤ × ℤ =>
            q.2 = p.2 ∧ (q.1 = p.1 - 1 ∨ q.1 = p.1 + 1))) S :=
  Iff.rfl

theorem walkSideInteriorBandFromWalk_from_necSuf {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0) :
    walkSideInteriorBandFromWalk γ hγ hh hv =
      Ising2DLambda.NecSuf.KacWard.walkSideBand Finset.univ
        (oddRayInteriorCellsOfWalk γ hγ hh hv)
        (fun (k : Fin (m + 1)) (p : ℤ × ℤ) =>
          let P := planeLift γ k.castSucc
          p = (P.1 - 1, P.2 - 1) ∨ p = (P.1 - 1, P.2) ∨
          p = P ∨ p = (P.1, P.2 - 1)) := by
  ext p
  simp only [walkSideInteriorBandFromWalk,
    Ising2DLambda.NecSuf.KacWard.walkSideBand, Finset.mem_univ,
    true_and, Set.mem_setOf_eq]

/-- 四つの接触セルに内側と外側がともに現れるなら、内側セル集合は空でない（具体版の同名の補助補題と同じ証明）。 -/
private theorem surroundingInteriorCells_nonempty_of_parityArcs_for_derivation
    (n : ℕ) (row col : ℕ → ℤ) (k : ℕ)
    (hshape : FourCellsFormParityArcs
      (rightRayCrossingCount n row col (row k - 1) (col k - 1) % 2)
      (rightRayCrossingCount n row col (row k - 1) (col k) % 2)
      (rightRayCrossingCount n row col (row k) (col k) % 2)
      (rightRayCrossingCount n row col (row k) (col k - 1) % 2)) :
    (surroundingInteriorCells n row col k).Nonempty := by
  let c0 := rightRayCrossingCount n row col (row k - 1) (col k - 1) % 2
  let c1 := rightRayCrossingCount n row col (row k - 1) (col k) % 2
  let c2 := rightRayCrossingCount n row col (row k) (col k) % 2
  let c3 := rightRayCrossingCount n row col (row k) (col k - 1) % 2
  have hc0 : c0 ≤ 1 := Nat.le_of_lt_succ (Nat.mod_lt _ (by omega))
  have hc1 : c1 ≤ 1 := Nat.le_of_lt_succ (Nat.mod_lt _ (by omega))
  have hc2 : c2 ≤ 1 := Nat.le_of_lt_succ (Nat.mod_lt _ (by omega))
  have hc3 : c3 ≤ 1 := Nat.le_of_lt_succ (Nat.mod_lt _ (by omega))
  change FourCellsFormParityArcs c0 c1 c2 c3 at hshape
  unfold FourCellsFormParityArcs at hshape
  by_cases h0 : c0 = 1
  · refine ⟨(row k - 1, col k - 1), ?_⟩
    simp [surroundingInteriorCells, oddRayInteriorCells, Nat.odd_iff, c0, h0]
  by_cases h1 : c1 = 1
  · refine ⟨(row k - 1, col k), ?_⟩
    simp [surroundingInteriorCells, oddRayInteriorCells, Nat.odd_iff, c1, h1]
  by_cases h2 : c2 = 1
  · refine ⟨(row k, col k), ?_⟩
    simp [surroundingInteriorCells, oddRayInteriorCells, Nat.odd_iff, c2, h2]
  have h3 : c3 = 1 := by omega
  refine ⟨(row k, col k - 1), ?_⟩
  simp [surroundingInteriorCells, oddRayInteriorCells, Nat.odd_iff, c3, h3]

/-- 持ち上げ座標の一周期について、歩道沿いの内側帯は空でなく辺連結である。各訪問点に接する内側セルの
集合が空でなく辺連結で、隣り合う二つが交わることは具体版と同じ補題が与え、その有限鎖の合併が空でなく
連結であることを必要十分版 `finite_chain_union_connected_necSuf` から得る。 -/
theorem walkSideInteriorBand_coordinates_nonempty_edgeConnected_from_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (hn : 0 < n)
    (hclosedRow : row n = row 0) (hclosedCol : col n = col 0)
    (hunit : IsUnitGridWalk n row col)
    (hdistinct : ∀ k l, k < n → l < n →
      row k = row l → col k = col l → k = l)
    (hedgeSimple : ∀ k, k < n →
      verticalEdgeTraversalCount n row col (row k - 1) (col k) ≤ 1 ∧
      verticalEdgeTraversalCount n row col (row k) (col k) ≤ 1 ∧
      horizontalEdgeTraversalCount n row col (row k) (col k - 1) ≤ 1 ∧
      horizontalEdgeTraversalCount n row col (row k) (col k) ≤ 1) :
    (walkSideInteriorBand n row col).Nonempty ∧
      EdgeConnectedCellSet (walkSideInteriorBand n row col) := by
  have hnonempty : ∀ k, k < n →
      (surroundingInteriorCells n row col k).Nonempty := by
    intro k hk
    have hshape := vertexSurroundingCells_formParityArcs_local n row col (row k) (col k)
      hclosedRow hclosedCol hunit
      (vertexVisitCount_eq_one_of_distinct n row col k hk hdistinct)
      (hedgeSimple k hk).1 (hedgeSimple k hk).2.1
      (hedgeSimple k hk).2.2.1 (hedgeSimple k hk).2.2.2
    exact surroundingInteriorCells_nonempty_of_parityArcs_for_derivation n row col k hshape
  have hlocal : ∀ k < n,
      EdgeConnectedCellSet (surroundingInteriorCells n row col k) := by
    intro k hk
    have hshape := vertexSurroundingCells_formParityArcs_local n row col (row k) (col k)
      hclosedRow hclosedCol hunit
      (vertexVisitCount_eq_one_of_distinct n row col k hk hdistinct)
      (hedgeSimple k hk).1 (hedgeSimple k hk).2.1
      (hedgeSimple k hk).2.2.1 (hedgeSimple k hk).2.2.2
    exact surroundingInteriorCells_edgeConnected_of_parityArcs n row col k hshape
  have hbridge : ∀ k, k + 1 < n → ∃ p,
      p ∈ surroundingInteriorCells n row col k ∧
      p ∈ surroundingInteriorCells n row col (k + 1) := by
    intro k hk
    exact consecutive_surroundingInteriorCells_intersect n row col k (by omega)
      hclosedRow hclosedCol hunit (hedgeSimple k (by omega))
  exact Ising2DLambda.NecSuf.KacWard.finite_chain_union_connected_necSuf
    CellEdgeAdjacent (fun _ _ h => cellEdgeAdjacent_symmetric h) n
    (surroundingInteriorCells n row col) hn hnonempty hlocal hbridge

/-- `claim_walk_side_interior_band_edge_connected` を必要十分版から導く。 -/
theorem walkSideInteriorBand_nonempty_edgeConnected_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (hdistinct : Function.Injective
      (fun i : Fin (m + 1) => planeLift γ i.castSucc)) :
    (walkSideInteriorBandFromWalk γ hγ hh hv).Nonempty ∧
      Ising2DLambda.NecSuf.KacWard.ConnectedBy CellEdgeAdjacent
        (walkSideInteriorBandFromWalk γ hγ hh hv) := by
  let row : ℕ → ℤ := fun j => (planeLift γ (Fin.ofNat (m + 2) j)).1
  let col : ℕ → ℤ := fun j => (planeLift γ (Fin.ofNat (m + 2) j)).2
  have hclosed := liftedWalkCoordinates_closed_of_endpointWinding γ hγ hh hv
  have hband := walkSideInteriorBand_coordinates_nonempty_edgeConnected_from_necSuf (m + 1) row col
    (by omega) hclosed.1 hclosed.2
    (liftedWalkCoordinates_unit γ)
    (liftedWalkCoordinates_distinct γ hdistinct)
    (liftedWalkCoordinates_incident_counts_le_one γ hγ hh hv hdistinct)
  rw [walkSideInteriorBandFromWalk_eq_coordinateBand γ hγ hh hv]
  exact hband

end Ising2DLambda.KacWard
