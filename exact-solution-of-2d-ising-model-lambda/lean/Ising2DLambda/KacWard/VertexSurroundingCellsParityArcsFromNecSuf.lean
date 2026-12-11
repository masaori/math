/-
具体版が必要十分版の特殊化として得られることの導出。

四つのセルの交差数の偶奇と、接する四辺の通過回数を必要十分版
`four_cells_form_parity_arcs_necSuf` へ渡す。
-/
import Ising2DLambda.KacWard.VertexSurroundingCellsParityArcs
import Ising2DLambda.NecSuf.KacWard.VertexSurroundingCellsParityArcs

namespace Ising2DLambda.KacWard

/-- 具体版の四セルの偶奇弧の条件は、必要十分版の同名の条件と一致する。 -/
theorem fourCellsFormParityArcs_eq_necSuf :
    FourCellsFormParityArcs = Ising2DLambda.NecSuf.KacWard.FourCellsFormParityArcs := rfl

/-- 訪問回数が一回である頂点についての局所計算を、必要十分版 `four_cells_form_parity_arcs_necSuf` から得る。 -/
theorem vertexSurroundingCells_formParityArcs_local_from_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (a b : ℤ)
    (hclosedRow : row n = row 0) (hclosedCol : col n = col 0)
    (hunit : IsUnitGridWalk n row col)
    (hvisit : vertexVisitCount n row col a b = 1)
    (hleft : verticalEdgeTraversalCount n row col (a - 1) b ≤ 1)
    (hright : verticalEdgeTraversalCount n row col a b ≤ 1)
    (hdown : horizontalEdgeTraversalCount n row col a (b - 1) ≤ 1)
    (hup : horizontalEdgeTraversalCount n row col a b ≤ 1) :
    Ising2DLambda.NecSuf.KacWard.FourCellsFormParityArcs
      (rightRayCrossingCount n row col (a - 1) (b - 1) % 2)
      (rightRayCrossingCount n row col (a - 1) b % 2)
      (rightRayCrossingCount n row col a b % 2)
      (rightRayCrossingCount n row col a (b - 1) % 2) := by
  let c0 := rightRayCrossingCount n row col (a - 1) (b - 1) % 2
  let c1 := rightRayCrossingCount n row col (a - 1) b % 2
  let c2 := rightRayCrossingCount n row col a b % 2
  let c3 := rightRayCrossingCount n row col a (b - 1) % 2
  let e0 := verticalEdgeTraversalCount n row col (a - 1) b
  let e1 := horizontalEdgeTraversalCount n row col a b
  let e2 := verticalEdgeTraversalCount n row col a b
  let e3 := horizontalEdgeTraversalCount n row col a (b - 1)
  have hc0 : c0 ≤ 1 := by
    exact Nat.le_of_lt_succ (Nat.mod_lt _ (by omega))
  have hc1 : c1 ≤ 1 := by
    exact Nat.le_of_lt_succ (Nat.mod_lt _ (by omega))
  have hc2 : c2 ≤ 1 := by
    exact Nat.le_of_lt_succ (Nat.mod_lt _ (by omega))
  have hc3 : c3 ≤ 1 := by
    exact Nat.le_of_lt_succ (Nat.mod_lt _ (by omega))
  have hedges : e0 + e1 + e2 + e3 = 2 := by
    have hsum := vertexIncidentEdgeTraversal_even
      n row col a b hunit hclosedRow hclosedCol
    simp [e0, e1, e2, e3, hvisit] at hsum ⊢
    omega
  have h01 : (c0 + c1) % 2 = e0 := by
    have hsplit := rightRayCrossingCount_adjacent n row col (a - 1) (b - 1)
    simp only [Int.sub_add_cancel] at hsplit
    simp [c0, c1, e0]
    omega
  have h12 : (c1 + c2) % 2 = e1 := by
    have hparity := verticallyAdjacentCells_boundaryParity
      n row col (a - 1) b hclosedRow hclosedCol hunit
    simp only [Int.sub_add_cancel] at hparity
    simp [c1, c2, e1]
    omega
  have h23 : (c2 + c3) % 2 = e2 := by
    have hsplit := rightRayCrossingCount_adjacent n row col a (b - 1)
    simp only [Int.sub_add_cancel] at hsplit
    simp [c2, c3, e2]
    omega
  have h30 : (c3 + c0) % 2 = e3 := by
    have hparity := verticallyAdjacentCells_boundaryParity
      n row col (a - 1) (b - 1) hclosedRow hclosedCol hunit
    simp only [Int.sub_add_cancel] at hparity
    simp [c3, c0, e3]
    omega
  -- 本文の最後の段を、四セルの偶奇と四辺の通過回数へ必要十分版を適用して得る。
  exact Ising2DLambda.NecSuf.KacWard.four_cells_form_parity_arcs_necSuf
    c0 c1 c2 c3 e0 e1 e2 e3 hc0 hc1 hc2 hc3 hedges h01 h12 h23 h30

/-- `claim_vertex_surrounding_cells_form_parity_arcs` を必要十分版から導く。 -/
theorem vertexSurroundingCells_formParityArcs_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (hdistinct : Function.Injective
      (fun i : Fin (m + 1) => planeLift γ i.castSucc))
    (j : ℕ) (hj : j < m + 1) :
    let row : ℕ → ℤ := fun k => (planeLift γ (Fin.ofNat (m + 2) k)).1
    let col : ℕ → ℤ := fun k => (planeLift γ (Fin.ofNat (m + 2) k)).2
    Ising2DLambda.NecSuf.KacWard.FourCellsFormParityArcs
      (rightRayCrossingCount (m + 1) row col (row j - 1) (col j - 1) % 2)
      (rightRayCrossingCount (m + 1) row col (row j - 1) (col j) % 2)
      (rightRayCrossingCount (m + 1) row col (row j) (col j) % 2)
      (rightRayCrossingCount (m + 1) row col (row j) (col j - 1) % 2) := by
  intro row col
  have hclosed := liftedWalkCoordinates_closed γ hγ hh hv
  have hunit := liftedWalkCoordinates_unit γ
  have hvisit := vertexVisitCount_eq_one_of_distinct (m + 1) row col j hj
    (liftedWalkCoordinates_distinct γ hdistinct)
  have hbounds := liftedWalkCoordinates_incident_counts_le_one
    γ hγ hh hv hdistinct j hj
  exact vertexSurroundingCells_formParityArcs_local_from_necSuf (m + 1) row col (row j) (col j)
    hclosed.1 hclosed.2 hunit hvisit hbounds.1 hbounds.2.1 hbounds.2.2.1 hbounds.2.2.2

end Ising2DLambda.KacWard
