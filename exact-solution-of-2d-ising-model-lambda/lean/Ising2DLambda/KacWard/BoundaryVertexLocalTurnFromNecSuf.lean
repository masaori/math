/-
具体版が必要十分版の特殊化として得られることの導出。

境界頂点 `(r,c)` の四セル（北西 `(r-1,c-1)`・北東 `(r-1,c)`・南東 `(r,c)`・南西 `(r,c-1)`）の
所属を四つの真偽値に取ると、具体版の向きの表・局所回転数・頂点に接するセルの個数は、
必要十分版の四値の表・局所回転数・個数にそのまま一致する。
-/
import Ising2DLambda.KacWard.BoundaryVertexLocalTurn
import Ising2DLambda.NecSuf.KacWard.BoundaryVertexLocalTurn

namespace Ising2DLambda.KacWard

open Ising2DLambda.NecSuf.KacWard (localCellCount localIncoming localOutgoing localTurn)

/-- 入る向きの表は、四セルの所属を真偽値にした必要十分版の表である。
北西・南西のセルの座標を `(r', c')` と書き、`r' = r - 1`・`c' = c - 1` を仮定で渡す。 -/
theorem cellBoundaryIncoming_eq_localIncoming (cells : Finset GridCell)
    (r c r' c' : ℤ) (hr : r' = r - 1) (hc : c' = c - 1) :
    cellBoundaryIncoming cells r c =
      localIncoming (decide ((r', c') ∈ cells)) (decide ((r', c) ∈ cells))
        (decide ((r, c) ∈ cells)) (decide ((r, c') ∈ cells)) := by
  subst hr hc
  by_cases ha : (r - 1, c - 1) ∈ cells <;>
    by_cases hb : (r - 1, c) ∈ cells <;>
    by_cases hc : (r, c) ∈ cells <;>
    by_cases hd : (r, c - 1) ∈ cells <;>
    simp [cellBoundaryIncoming, localIncoming, ha, hb, hc, hd]

/-- 出る向きの表も、同じ真偽値による必要十分版の表である。 -/
theorem cellBoundaryOutgoing_eq_localOutgoing (cells : Finset GridCell)
    (r c r' c' : ℤ) (hr : r' = r - 1) (hc : c' = c - 1) :
    cellBoundaryOutgoing cells r c =
      localOutgoing (decide ((r', c') ∈ cells)) (decide ((r', c) ∈ cells))
        (decide ((r, c) ∈ cells)) (decide ((r, c') ∈ cells)) := by
  subst hr hc
  by_cases ha : (r - 1, c - 1) ∈ cells <;>
    by_cases hb : (r - 1, c) ∈ cells <;>
    by_cases hc : (r, c) ∈ cells <;>
    by_cases hd : (r, c - 1) ∈ cells <;>
    simp [cellBoundaryOutgoing, localOutgoing, ha, hb, hc, hd]

/-- 頂点に接するセルの個数は、四つの真偽値の個数である。 -/
theorem vertexCellIncidenceCount_eq_localCellCount (cells : Finset GridCell)
    (r c r' c' : ℤ) (hr : r' = r - 1) (hc : c' = c - 1) :
    vertexCellIncidenceCount cells (r, c) =
      localCellCount (decide ((r', c') ∈ cells)) (decide ((r', c) ∈ cells))
        (decide ((r, c) ∈ cells)) (decide ((r, c') ∈ cells)) := by
  subst hr hc
  rw [vertexCellIncidenceCount_quadrants]
  by_cases ha : (r - 1, c - 1) ∈ cells <;>
    by_cases hb : (r - 1, c) ∈ cells <;>
    by_cases hc : (r, c) ∈ cells <;>
    by_cases hd : (r, c - 1) ∈ cells <;>
    simp [localCellCount, ha, hb, hc, hd]

/-- 境界頂点では、四つの真偽値の個数は 1・2・3 のいずれかである。 -/
theorem cellBoundaryVertices_localCellCount (cells : Finset GridCell)
    (r c r' c' : ℤ) (hr : r' = r - 1) (hc : c' = c - 1)
    (hv : (r, c) ∈ cellBoundaryVertices cells) :
    localCellCount (decide ((r', c') ∈ cells)) (decide ((r', c) ∈ cells))
        (decide ((r, c) ∈ cells)) (decide ((r, c') ∈ cells)) = 1 ∨
      localCellCount (decide ((r', c') ∈ cells)) (decide ((r', c) ∈ cells))
        (decide ((r, c) ∈ cells)) (decide ((r, c') ∈ cells)) = 2 ∨
      localCellCount (decide ((r', c') ∈ cells)) (decide ((r', c) ∈ cells))
        (decide ((r, c) ∈ cells)) (decide ((r, c') ∈ cells)) = 3 := by
  rw [← vertexCellIncidenceCount_eq_localCellCount cells r c r' c' hr hc]
  exact (cellBoundaryVertices_iff_incidence_one_to_three cells r c).mp hv

/-- 局所回転数が接するセルの個数で決まること（`cellBoundary_turn_by_incidence`）を、
必要十分版 `local_turn_by_cell_count` から導く。 -/
theorem cellBoundary_turn_by_incidence_from_necSuf (cells : Finset GridCell) (r c : ℤ)
    (hv : (r, c) ∈ cellBoundaryVertices cells)
    (hdiag₁ : ¬ ((r - 1, c - 1) ∈ cells ∧ (r - 1, c) ∉ cells ∧
      (r, c) ∈ cells ∧ (r, c - 1) ∉ cells))
    (hdiag₂ : ¬ ((r - 1, c - 1) ∉ cells ∧ (r - 1, c) ∈ cells ∧
      (r, c) ∉ cells ∧ (r, c - 1) ∈ cells)) :
    directionPairTurning (cellBoundaryIncoming cells r c)
      (cellBoundaryOutgoing cells r c) =
      if vertexCellIncidenceCount cells (r, c) = 1 then -1
      else if vertexCellIncidenceCount cells (r, c) = 3 then 1 else 0 := by
  rw [cellBoundaryIncoming_eq_localIncoming cells r c (r - 1) (c - 1) rfl rfl,
    cellBoundaryOutgoing_eq_localOutgoing cells r c (r - 1) (c - 1) rfl rfl,
    vertexCellIncidenceCount_eq_localCellCount cells r c (r - 1) (c - 1) rfl rfl]
  exact Ising2DLambda.NecSuf.KacWard.local_turn_by_cell_count _ _ _ _
    (by simpa using hdiag₁) (by simpa using hdiag₂)
    (cellBoundaryVertices_localCellCount cells r c (r - 1) (c - 1) rfl rfl hv)

/-- 出る向きの一意性（`cellBoundary_outgoing_unique`）を、必要十分版
`local_outgoing_unique` から導く。 -/
theorem cellBoundary_outgoing_unique_from_necSuf (cells : Finset GridCell) (r c : ℤ)
    (direction : Fin 4)
    (hv : (r, c) ∈ cellBoundaryVertices cells)
    (hdiag₁ : ¬ ((r - 1, c - 1) ∈ cells ∧ (r - 1, c) ∉ cells ∧
      (r, c) ∈ cells ∧ (r, c - 1) ∉ cells))
    (hdiag₂ : ¬ ((r - 1, c - 1) ∉ cells ∧ (r - 1, c) ∈ cells ∧
      (r, c) ∉ cells ∧ (r, c - 1) ∈ cells))
    (hleft : if direction.val = 0 then
        (r - 1, c) ∈ cells ∧ (r, c) ∉ cells
      else if direction.val = 1 then
        (r, c) ∈ cells ∧ (r, c - 1) ∉ cells
      else if direction.val = 2 then
        (r, c - 1) ∈ cells ∧ (r - 1, c - 1) ∉ cells
      else (r - 1, c - 1) ∈ cells ∧ (r - 1, c) ∉ cells) :
    (direction.val : ZMod 4) = cellBoundaryOutgoing cells r c := by
  rw [cellBoundaryOutgoing_eq_localOutgoing cells r c (r - 1) (c - 1) rfl rfl]
  exact Ising2DLambda.NecSuf.KacWard.local_outgoing_unique _ _ _ _ direction
    (by simpa using hdiag₁) (by simpa using hdiag₂)
    (cellBoundaryVertices_localCellCount cells r c (r - 1) (c - 1) rfl rfl hv)
    (by fin_cases direction <;> simpa using hleft)

/-- 東向きの境界辺の向きの受け渡し（`cellBoundary_east_outgoing_matches_next_incoming`）を、
必要十分版 `local_east_outgoing_matches_next_incoming` から導く。 -/
theorem cellBoundary_east_outgoing_matches_next_incoming_from_necSuf
    (cells : Finset GridCell) (r c : ℤ)
    (hsource : (r, c) ∈ cellBoundaryVertices cells)
    (htarget : (r, c + 1) ∈ cellBoundaryVertices cells)
    (hdiag₁ : ¬ ((r - 1, c) ∈ cells ∧ (r - 1, c + 1) ∉ cells ∧
      (r, c + 1) ∈ cells ∧ (r, c) ∉ cells))
    (hdiag₂ : ¬ ((r - 1, c) ∉ cells ∧ (r - 1, c + 1) ∈ cells ∧
      (r, c + 1) ∉ cells ∧ (r, c) ∈ cells))
    (hout : cellBoundaryOutgoing cells r c = 0) :
    cellBoundaryIncoming cells r (c + 1) = 0 := by
  have hc : c = c + 1 - 1 := by ring
  rw [cellBoundaryIncoming_eq_localIncoming cells r (c + 1) (r - 1) c rfl hc]
  rw [cellBoundaryOutgoing_eq_localOutgoing cells r c (r - 1) (c - 1) rfl rfl] at hout
  exact Ising2DLambda.NecSuf.KacWard.local_east_outgoing_matches_next_incoming
    _ _ _ _ _ _
    (cellBoundaryVertices_localCellCount cells r c (r - 1) (c - 1) rfl rfl hsource)
    (cellBoundaryVertices_localCellCount cells r (c + 1) (r - 1) c rfl hc htarget)
    (by simpa using hdiag₁) (by simpa using hdiag₂) hout

/-- 西向きの境界辺の向きの受け渡し（`cellBoundary_west_outgoing_matches_next_incoming`）を、
必要十分版 `local_west_outgoing_matches_next_incoming` から導く。 -/
theorem cellBoundary_west_outgoing_matches_next_incoming_from_necSuf
    (cells : Finset GridCell) (r c : ℤ)
    (hsource : (r, c) ∈ cellBoundaryVertices cells)
    (htarget : (r, c - 1) ∈ cellBoundaryVertices cells)
    (hdiag₁ : ¬ ((r - 1, c - 2) ∈ cells ∧ (r - 1, c - 1) ∉ cells ∧
      (r, c - 1) ∈ cells ∧ (r, c - 2) ∉ cells))
    (hdiag₂ : ¬ ((r - 1, c - 2) ∉ cells ∧ (r - 1, c - 1) ∈ cells ∧
      (r, c - 1) ∉ cells ∧ (r, c - 2) ∈ cells))
    (hout : cellBoundaryOutgoing cells r c = 2) :
    cellBoundaryIncoming cells r (c - 1) = 2 := by
  have hc : c - 2 = c - 1 - 1 := by ring
  rw [cellBoundaryIncoming_eq_localIncoming cells r (c - 1) (r - 1) (c - 2) rfl hc]
  rw [cellBoundaryOutgoing_eq_localOutgoing cells r c (r - 1) (c - 1) rfl rfl] at hout
  exact Ising2DLambda.NecSuf.KacWard.local_west_outgoing_matches_next_incoming
    _ _ _ _ _ _
    (cellBoundaryVertices_localCellCount cells r c (r - 1) (c - 1) rfl rfl hsource)
    (cellBoundaryVertices_localCellCount cells r (c - 1) (r - 1) (c - 2) rfl hc htarget)
    (by simpa using hdiag₁) (by simpa using hdiag₂) hout

/-- 南向きの境界辺の向きの受け渡し（`cellBoundary_south_outgoing_matches_next_incoming`）を、
必要十分版 `local_south_outgoing_matches_next_incoming` から導く。 -/
theorem cellBoundary_south_outgoing_matches_next_incoming_from_necSuf
    (cells : Finset GridCell) (r c : ℤ)
    (hsource : (r, c) ∈ cellBoundaryVertices cells)
    (htarget : (r + 1, c) ∈ cellBoundaryVertices cells)
    (hdiag₁ : ¬ ((r, c - 1) ∈ cells ∧ (r, c) ∉ cells ∧
      (r + 1, c) ∈ cells ∧ (r + 1, c - 1) ∉ cells))
    (hdiag₂ : ¬ ((r, c - 1) ∉ cells ∧ (r, c) ∈ cells ∧
      (r + 1, c) ∉ cells ∧ (r + 1, c - 1) ∈ cells))
    (hout : cellBoundaryOutgoing cells r c = 1) :
    cellBoundaryIncoming cells (r + 1) c = 1 := by
  have hr : r = r + 1 - 1 := by ring
  rw [cellBoundaryIncoming_eq_localIncoming cells (r + 1) c r (c - 1) hr rfl]
  rw [cellBoundaryOutgoing_eq_localOutgoing cells r c (r - 1) (c - 1) rfl rfl] at hout
  exact Ising2DLambda.NecSuf.KacWard.local_south_outgoing_matches_next_incoming
    _ _ _ _ _ _
    (cellBoundaryVertices_localCellCount cells r c (r - 1) (c - 1) rfl rfl hsource)
    (cellBoundaryVertices_localCellCount cells (r + 1) c r (c - 1) hr rfl htarget)
    (by simpa using hdiag₁) (by simpa using hdiag₂) hout

/-- 北向きの境界辺の向きの受け渡し（`cellBoundary_north_outgoing_matches_next_incoming`）を、
必要十分版 `local_north_outgoing_matches_next_incoming` から導く。 -/
theorem cellBoundary_north_outgoing_matches_next_incoming_from_necSuf
    (cells : Finset GridCell) (r c : ℤ)
    (hsource : (r, c) ∈ cellBoundaryVertices cells)
    (htarget : (r - 1, c) ∈ cellBoundaryVertices cells)
    (hdiag₁ : ¬ ((r - 2, c - 1) ∈ cells ∧ (r - 2, c) ∉ cells ∧
      (r - 1, c) ∈ cells ∧ (r - 1, c - 1) ∉ cells))
    (hdiag₂ : ¬ ((r - 2, c - 1) ∉ cells ∧ (r - 2, c) ∈ cells ∧
      (r - 1, c) ∉ cells ∧ (r - 1, c - 1) ∈ cells))
    (hout : cellBoundaryOutgoing cells r c = 3) :
    cellBoundaryIncoming cells (r - 1) c = 3 := by
  have hr : r - 2 = r - 1 - 1 := by ring
  rw [cellBoundaryIncoming_eq_localIncoming cells (r - 1) c (r - 2) (c - 1) hr rfl]
  rw [cellBoundaryOutgoing_eq_localOutgoing cells r c (r - 1) (c - 1) rfl rfl] at hout
  exact Ising2DLambda.NecSuf.KacWard.local_north_outgoing_matches_next_incoming
    _ _ _ _ _ _
    (cellBoundaryVertices_localCellCount cells r c (r - 1) (c - 1) rfl rfl hsource)
    (cellBoundaryVertices_localCellCount cells (r - 1) c (r - 2) (c - 1) hr rfl htarget)
    (by simpa using hdiag₁) (by simpa using hdiag₂) hout

end Ising2DLambda.KacWard
