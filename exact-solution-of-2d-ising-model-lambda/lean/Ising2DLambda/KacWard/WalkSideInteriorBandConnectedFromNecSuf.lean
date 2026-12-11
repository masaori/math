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

/-- 持ち上げ座標の一周期について、歩道沿いの内側帯は空でなく辺連結である。必要十分版
`walkSideBand_nonempty_connected_necSuf` を、各頂点に接する四セルと交差数へ適用する。仮定は、四セルの奇偶の弧を
`vertexSurroundingCells_formParityArcs_local`、歩の辺の通過回数が 1 であることを `walkStep_edgeTraversal_one`、
辺を共有する二セルの交差数の奇偶を `rightRayCrossingCount_adjacent`・`verticallyAdjacentCells_boundaryParity` が与える。 -/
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
  let par : ℤ × ℤ → ℕ := fun p => rightRayCrossingCount n row col p.1 p.2
  let c0 : ℕ → ℤ × ℤ := fun k => (row k - 1, col k - 1)
  let c1 : ℕ → ℤ × ℤ := fun k => (row k - 1, col k)
  let c2 : ℕ → ℤ × ℤ := fun k => (row k, col k)
  let c3 : ℕ → ℤ × ℤ := fun k => (row k, col k - 1)
  have hadj : ∀ k < n, CellEdgeAdjacent (c0 k) (c1 k) ∧ CellEdgeAdjacent (c1 k) (c2 k) ∧
      CellEdgeAdjacent (c2 k) (c3 k) ∧ CellEdgeAdjacent (c3 k) (c0 k) := by
    intro k _
    refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [CellEdgeAdjacent, c0, c1, c2, c3]
  have harc : ∀ k < n,
      (par (c0 k) % 2 + par (c1 k) % 2) % 2 + (par (c1 k) % 2 + par (c2 k) % 2) % 2 +
        (par (c2 k) % 2 + par (c3 k) % 2) % 2 + (par (c3 k) % 2 + par (c0 k) % 2) % 2 = 2 ∧
      0 < par (c0 k) % 2 + par (c1 k) % 2 + par (c2 k) % 2 + par (c3 k) % 2 ∧
      par (c0 k) % 2 + par (c1 k) % 2 + par (c2 k) % 2 + par (c3 k) % 2 < 4 := by
    intro k hk
    have hshape := vertexSurroundingCells_formParityArcs_local n row col (row k) (col k)
      hclosedRow hclosedCol hunit
      (vertexVisitCount_eq_one_of_distinct n row col k hk hdistinct)
      (hedgeSimple k hk).1 (hedgeSimple k hk).2.1
      (hedgeSimple k hk).2.2.1 (hedgeSimple k hk).2.2.2
    exact hshape
  have hbridge : ∀ k, k + 1 < n → ∃ d e : ℤ × ℤ, ∃ t : ℕ,
      (d = c0 k ∨ d = c1 k ∨ d = c2 k ∨ d = c3 k) ∧
      (d = c0 (k + 1) ∨ d = c1 (k + 1) ∨ d = c2 (k + 1) ∨ d = c3 (k + 1)) ∧
      (e = c0 k ∨ e = c1 k ∨ e = c2 k ∨ e = c3 k) ∧
      (e = c0 (k + 1) ∨ e = c1 (k + 1) ∨ e = c2 (k + 1) ∨ e = c3 (k + 1)) ∧
      1 ≤ t ∧ t ≤ 1 ∧ (par d + par e) % 2 = t % 2 := by
    intro k hk
    rcases walkStep_edgeTraversal_one n row col k (by omega) hunit (hedgeSimple k (by omega)) with
      ⟨hr, hc, ht⟩ | ⟨hr, hc, ht⟩ | ⟨hr, hc, ht⟩ | ⟨hr, hc, ht⟩
    · have hp := rightRayCrossingCount_adjacent n row col (row k) (col k - 1)
      rw [show col k - 1 + 1 = col k by omega] at hp
      refine ⟨c3 k, c2 k, verticalEdgeTraversalCount n row col (row k) (col k),
        ?_, ?_, ?_, ?_, by omega, by omega, ?_⟩
      all_goals first
        | (simp only [c0, c1, c2, c3, hr, hc]; simp)
        | (simp only [par, c0, c1, c2, c3]; omega)
    · have hp := rightRayCrossingCount_adjacent n row col (row k - 1) (col k - 1)
      rw [show col k - 1 + 1 = col k by omega] at hp
      refine ⟨c0 k, c1 k, verticalEdgeTraversalCount n row col (row k - 1) (col k),
        ?_, ?_, ?_, ?_, by omega, by omega, ?_⟩
      all_goals first
        | (simp only [c0, c1, c2, c3, hr, hc]; simp)
        | (simp only [par, c0, c1, c2, c3]; omega)
    · have hp := verticallyAdjacentCells_boundaryParity n row col
        (row k - 1) (col k) hclosedRow hclosedCol hunit
      rw [show row k - 1 + 1 = row k by omega] at hp
      refine ⟨c1 k, c2 k, horizontalEdgeTraversalCount n row col (row k) (col k),
        ?_, ?_, ?_, ?_, by omega, by omega, ?_⟩
      all_goals first
        | (simp only [c0, c1, c2, c3, hr, hc]; simp)
        | (simp only [par, c0, c1, c2, c3]; omega)
    · have hp := verticallyAdjacentCells_boundaryParity n row col
        (row k - 1) (col k - 1) hclosedRow hclosedCol hunit
      rw [show row k - 1 + 1 = row k by omega] at hp
      refine ⟨c0 k, c3 k, horizontalEdgeTraversalCount n row col (row k) (col k - 1),
        ?_, ?_, ?_, ?_, by omega, by omega, ?_⟩
      all_goals first
        | (simp only [c0, c1, c2, c3, hr, hc]; simp)
        | (simp only [par, c0, c1, c2, c3]; omega)
  have hres := Ising2DLambda.NecSuf.KacWard.walkSideBand_nonempty_connected_necSuf
    CellEdgeAdjacent (fun _ _ h => cellEdgeAdjacent_symmetric h) par n hn
    c0 c1 c2 c3 hadj harc hbridge
  have hband : walkSideInteriorBand n row col =
      {x | ∃ k < n, (x = c0 k ∨ x = c1 k ∨ x = c2 k ∨ x = c3 k) ∧ par x % 2 = 1} := by
    ext p
    simp only [walkSideInteriorBand, surroundingInteriorCells, oddRayInteriorCells,
      Set.mem_setOf_eq, Set.mem_inter_iff, Nat.odd_iff, c0, c1, c2, c3, par]
  rw [hband]
  exact hres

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
