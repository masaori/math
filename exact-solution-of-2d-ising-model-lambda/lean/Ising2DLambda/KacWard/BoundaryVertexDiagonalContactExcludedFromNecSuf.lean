/-
具体版が必要十分版の特殊化として得られることの導出。

四セルの交差数の偶奇が二つの巡回弧を作るか全て等しいことを、具体版と同じく
格子点が一周期の持ち上げ点かどうかで場合を分けて具体版の補題から得て、必要十分版へ渡す。
-/
import Ising2DLambda.KacWard.BoundaryVertexDiagonalContactExcluded
import Ising2DLambda.NecSuf.KacWard.BoundaryVertexDiagonalContactExcluded
import Mathlib.Tactic

namespace Ising2DLambda.KacWard

/-- 具体版の対角二セルの除外の条件は、必要十分版の同名の条件と一致する。 -/
theorem diagonalCellPairsExcluded_eq_necSuf :
    DiagonalCellPairsExcluded = Ising2DLambda.NecSuf.KacWard.DiagonalCellPairsExcluded := rfl

set_option maxHeartbeats 1000000 in
/-- `claim_boundary_vertex_diagonal_contact_excluded` を必要十分版から導く。 -/
theorem boundaryVertex_diagonalContactExcluded_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (hdistinct : Function.Injective
      (fun i : Fin (m + 1) => planeLift γ i.castSucc))
    (a b : ℤ) :
    let row : ℕ → ℤ := fun k => (planeLift γ (Fin.ofNat (m + 2) k)).1
    let col : ℕ → ℤ := fun k => (planeLift γ (Fin.ofNat (m + 2) k)).2
    Ising2DLambda.NecSuf.KacWard.DiagonalCellPairsExcluded
      (rightRayCrossingCount (m + 1) row col (a - 1) (b - 1) % 2)
      (rightRayCrossingCount (m + 1) row col (a - 1) b % 2)
      (rightRayCrossingCount (m + 1) row col a b % 2)
      (rightRayCrossingCount (m + 1) row col a (b - 1) % 2) := by
  intro row col
  -- 持ち上げの終点の主張から P_{m+1} = P_0、持ち上げの各歩は単位格子歩。
  have hclosed := liftedWalkCoordinates_closed γ hγ hh hv
  have hunit := liftedWalkCoordinates_unit γ
  let c0 := rightRayCrossingCount (m + 1) row col (a - 1) (b - 1) % 2
  let c1 := rightRayCrossingCount (m + 1) row col (a - 1) b % 2
  let c2 := rightRayCrossingCount (m + 1) row col a b % 2
  let c3 := rightRayCrossingCount (m + 1) row col a (b - 1) % 2
  have hc0 : c0 ≤ 1 := Nat.le_of_lt_succ (Nat.mod_lt _ (by omega))
  have hc1 : c1 ≤ 1 := Nat.le_of_lt_succ (Nat.mod_lt _ (by omega))
  have hc2 : c2 ≤ 1 := Nat.le_of_lt_succ (Nat.mod_lt _ (by omega))
  have hc3 : c3 ≤ 1 := Nat.le_of_lt_succ (Nat.mod_lt _ (by omega))
  have hshape : FourCellsFormParityArcs c0 c1 c2 c3 ∨
      (c0 = c1 ∧ c1 = c2 ∧ c2 = c3) := by
    by_cases hvisited : ∃ j, j < m + 1 ∧ row j = a ∧ col j = b
    · -- (a,b) = P_j の場合: 四セルの偶奇弧の主張。
      left
      rcases hvisited with ⟨j, hj, hrow, hcol⟩
      have harcs : FourCellsFormParityArcs
          (rightRayCrossingCount (m + 1) row col (row j - 1) (col j - 1) % 2)
          (rightRayCrossingCount (m + 1) row col (row j - 1) (col j) % 2)
          (rightRayCrossingCount (m + 1) row col (row j) (col j) % 2)
          (rightRayCrossingCount (m + 1) row col (row j) (col j - 1) % 2) :=
        vertexSurroundingCells_formParityArcs γ hγ hh hv hdistinct j hj
      rw [hrow, hcol] at harcs
      exact harcs
    · -- どの P_k も (a,b) でない場合: 四辺の通過回数の和は 2·0。
      right
      have hvisit0 : vertexVisitCount (m + 1) row col a b = 0 := by
        unfold vertexVisitCount
        apply Finset.sum_eq_zero
        intro k hk
        have hklt : k < m + 1 := Finset.mem_range.mp hk
        simp only [ite_eq_right_iff]
        intro hpoint
        exact False.elim (hvisited ⟨k, hklt, hpoint⟩)
      have hsum : verticalEdgeTraversalCount (m + 1) row col (a - 1) b +
          verticalEdgeTraversalCount (m + 1) row col a b +
          horizontalEdgeTraversalCount (m + 1) row col a (b - 1) +
          horizontalEdgeTraversalCount (m + 1) row col a b =
          2 * vertexVisitCount (m + 1) row col a b :=
        vertexIncidentEdgeTraversal_even_ofWalk γ hγ hh hv a b
      have hleft0 : verticalEdgeTraversalCount (m + 1) row col (a - 1) b = 0 := by omega
      have hright0 : verticalEdgeTraversalCount (m + 1) row col a b = 0 := by omega
      have hdown0 : horizontalEdgeTraversalCount (m + 1) row col a (b - 1) = 0 := by omega
      have hup0 : horizontalEdgeTraversalCount (m + 1) row col a b = 0 := by omega
      have h01 := rightRayCrossingCount_adjacent (m + 1) row col (a - 1) (b - 1)
      have h12 := verticallyAdjacentCells_boundaryParity
        (m + 1) row col (a - 1) b hclosed.1 hclosed.2 hunit
      have h23 := rightRayCrossingCount_adjacent (m + 1) row col a (b - 1)
      have h30 := verticallyAdjacentCells_boundaryParity
        (m + 1) row col (a - 1) (b - 1) hclosed.1 hclosed.2 hunit
      simp only [Int.sub_add_cancel] at h01 h12 h23 h30
      change c0 = c1 ∧ c1 = c2 ∧ c2 = c3
      simp [hleft0, hright0, hdown0, hup0] at h01 h12 h23 h30
      omega
  exact Ising2DLambda.NecSuf.KacWard.diagonal_cell_pairs_excluded_necSuf
    c0 c1 c2 c3 hc0 hc1 hc2 hc3 hshape

end Ising2DLambda.KacWard
