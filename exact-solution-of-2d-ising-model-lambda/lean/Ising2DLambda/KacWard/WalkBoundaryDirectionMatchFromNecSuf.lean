/-
具体版が必要十分版の特殊化として得られることの導出。

内側が右にある場合の境界の方向と一歩の方向の一致（出る向き・入る向き）を、各添字での
四つの場合の表（`vertexSimpleWalk_incoming_direction_of_interior_right`・
`vertexSimpleWalk_outgoing_direction_of_interior_right` と一歩の変位から読む）を
必要十分版 `right_boundary_direction_match` へ渡して得る。
-/
import Ising2DLambda.KacWard.WalkBoundaryDirectionMatch
import Ising2DLambda.NecSuf.KacWard.WalkBoundaryDirectionMatch

namespace Ising2DLambda.KacWard

theorem vertexSimpleWalk_outgoing_direction_eq_boundary_right_from_necSuf
    {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (hdistinct : Function.Injective
      (fun i : Fin (m + 1) => planeLift γ i.castSucc))
    (hright : ∀ j : Fin (m + 1),
      Classical.choose
        (vertexSimpleWalk_step_interior_side γ hγ hh hv hdistinct j.val j.isLt) = false)
    (j : Fin (m + 1)) :
    directionNumber (γ j) + 2 =
      cellBoundaryOutgoing (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset
        (planeLift γ j.succ).1 (planeLift γ j.succ).2 := by
  classical
  let boundary : Fin (m + 1) → ZMod 4 := fun j =>
    cellBoundaryOutgoing (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset
      (planeLift γ j.succ).1 (planeLift γ j.succ).2
  have hcases : ∀ j : Fin (m + 1),
      (directionNumber (γ j) = 1 ∧ boundary j = 3) ∨
      (directionNumber (γ j) = 3 ∧ boundary j = 1) ∨
      (directionNumber (γ j) = 0 ∧ boundary j = 2) ∨
      (directionNumber (γ j) = 2 ∧ boundary j = 0) := by
    intro j
    let row : ℕ → ℤ := fun k => (planeLift γ (Fin.ofNat (m + 2) k)).1
    let col : ℕ → ℤ := fun k => (planeLift γ (Fin.ofNat (m + 2) k)).2
    have h0 : Fin.ofNat (m + 2) j.val = j.castSucc := by
      apply Fin.ext
      simp
    have h1 : Fin.ofNat (m + 2) (j.val + 1) = j.succ := by
      apply Fin.ext
      simp [Nat.mod_eq_of_lt (by omega : j.val + 1 < m + 2)]
    have hstep : orientedEdgeLatticeStep (γ j) =
        (row (j.val + 1) - row j.val, col (j.val + 1) - col j.val) := by
      have hs := planeLift_succ γ j
      rw [← h0, ← h1] at hs
      apply Prod.ext
      · have := congrArg Prod.fst hs
        dsimp [row] at *
        omega
      · have := congrArg Prod.snd hs
        dsimp [col] at *
        omega
    have hout := vertexSimpleWalk_incoming_direction_of_interior_right
      γ hγ hh hv hdistinct hright j
    change (row (j.val + 1) = row j.val + 1 ∧ col (j.val + 1) = col j.val ∧
        cellBoundaryOutgoing _ (row (j.val + 1)) (col (j.val + 1)) = 3) ∨
      (row (j.val + 1) = row j.val - 1 ∧ col (j.val + 1) = col j.val ∧
        cellBoundaryOutgoing _ (row (j.val + 1)) (col (j.val + 1)) = 1) ∨
      (row (j.val + 1) = row j.val ∧ col (j.val + 1) = col j.val + 1 ∧
        cellBoundaryOutgoing _ (row (j.val + 1)) (col (j.val + 1)) = 2) ∨
      (row (j.val + 1) = row j.val ∧ col (j.val + 1) = col j.val - 1 ∧
        cellBoundaryOutgoing _ (row (j.val + 1)) (col (j.val + 1)) = 0) at hout
    rcases hout with h | h | h | h
    · obtain ⟨hr, hc, hd⟩ := h
      have hs : orientedEdgeLatticeStep (γ j) = (1, 0) := by
        rw [hstep]
        simp [hr, hc]
      left
      refine ⟨?_, ?_⟩
      · rw [← orientedEdgeLatticeStep_direction, hs]
        simp [unitStepDirection]
      · dsimp only [boundary]
        rw [← h1]
        exact hd
    · obtain ⟨hr, hc, hd⟩ := h
      have hs : orientedEdgeLatticeStep (γ j) = (-1, 0) := by
        rw [hstep]
        simp [hr, hc]
      right; left
      refine ⟨?_, ?_⟩
      · rw [← orientedEdgeLatticeStep_direction, hs]
        simp [unitStepDirection]
      · dsimp only [boundary]
        rw [← h1]
        exact hd
    · obtain ⟨hr, hc, hd⟩ := h
      have hs : orientedEdgeLatticeStep (γ j) = (0, 1) := by
        rw [hstep]
        simp [hr, hc]
      right; right; left
      refine ⟨?_, ?_⟩
      · rw [← orientedEdgeLatticeStep_direction, hs]
        simp [unitStepDirection]
      · dsimp only [boundary]
        rw [← h1]
        exact hd
    · obtain ⟨hr, hc, hd⟩ := h
      have hs : orientedEdgeLatticeStep (γ j) = (0, -1) := by
        rw [hstep]
        simp [hr, hc]
      right; right; right
      refine ⟨?_, ?_⟩
      · rw [← orientedEdgeLatticeStep_direction, hs]
        simp [unitStepDirection]
      · dsimp only [boundary]
        rw [← h1]
        exact hd
  exact Ising2DLambda.NecSuf.KacWard.right_boundary_direction_match
    (fun j => directionNumber (γ j)) boundary hcases j

theorem vertexSimpleWalk_incoming_direction_eq_boundary_right_from_necSuf
    {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0)
    (hdistinct : Function.Injective
      (fun i : Fin (m + 1) => planeLift γ i.castSucc))
    (hright : ∀ j : Fin (m + 1),
      Classical.choose
        (vertexSimpleWalk_step_interior_side γ hγ hh hv hdistinct j.val j.isLt) = false)
    (j : Fin (m + 1)) :
    directionNumber (γ j) + 2 =
      cellBoundaryIncoming (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset
        (planeLift γ j.castSucc).1 (planeLift γ j.castSucc).2 := by
  classical
  let boundary : Fin (m + 1) → ZMod 4 := fun j =>
    cellBoundaryIncoming (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset
      (planeLift γ j.castSucc).1 (planeLift γ j.castSucc).2
  have hcases : ∀ j : Fin (m + 1),
      (directionNumber (γ j) = 1 ∧ boundary j = 3) ∨
      (directionNumber (γ j) = 3 ∧ boundary j = 1) ∨
      (directionNumber (γ j) = 0 ∧ boundary j = 2) ∨
      (directionNumber (γ j) = 2 ∧ boundary j = 0) := by
    intro j
    let row : ℕ → ℤ := fun k => (planeLift γ (Fin.ofNat (m + 2) k)).1
    let col : ℕ → ℤ := fun k => (planeLift γ (Fin.ofNat (m + 2) k)).2
    have h0 : Fin.ofNat (m + 2) j.val = j.castSucc := by
      apply Fin.ext
      simp
    have h1 : Fin.ofNat (m + 2) (j.val + 1) = j.succ := by
      apply Fin.ext
      simp [Nat.mod_eq_of_lt (by omega : j.val + 1 < m + 2)]
    have hstep : orientedEdgeLatticeStep (γ j) =
        (row (j.val + 1) - row j.val, col (j.val + 1) - col j.val) := by
      have hs := planeLift_succ γ j
      rw [← h0, ← h1] at hs
      apply Prod.ext
      · have := congrArg Prod.fst hs
        dsimp [row] at *
        omega
      · have := congrArg Prod.snd hs
        dsimp [col] at *
        omega
    have hout := vertexSimpleWalk_outgoing_direction_of_interior_right
      γ hγ hh hv hdistinct hright j
    change (row (j.val + 1) = row j.val + 1 ∧ col (j.val + 1) = col j.val ∧
        cellBoundaryIncoming _ (row j.val) (col j.val) = 3) ∨
      (row (j.val + 1) = row j.val - 1 ∧ col (j.val + 1) = col j.val ∧
        cellBoundaryIncoming _ (row j.val) (col j.val) = 1) ∨
      (row (j.val + 1) = row j.val ∧ col (j.val + 1) = col j.val + 1 ∧
        cellBoundaryIncoming _ (row j.val) (col j.val) = 2) ∨
      (row (j.val + 1) = row j.val ∧ col (j.val + 1) = col j.val - 1 ∧
        cellBoundaryIncoming _ (row j.val) (col j.val) = 0) at hout
    rcases hout with h | h | h | h
    · obtain ⟨hr, hc, hd⟩ := h
      have hs : orientedEdgeLatticeStep (γ j) = (1, 0) := by
        rw [hstep]
        simp [hr, hc]
      left
      refine ⟨?_, ?_⟩
      · rw [← orientedEdgeLatticeStep_direction, hs]
        simp [unitStepDirection]
      · dsimp only [boundary]
        rw [← h0]
        exact hd
    · obtain ⟨hr, hc, hd⟩ := h
      have hs : orientedEdgeLatticeStep (γ j) = (-1, 0) := by
        rw [hstep]
        simp [hr, hc]
      right; left
      refine ⟨?_, ?_⟩
      · rw [← orientedEdgeLatticeStep_direction, hs]
        simp [unitStepDirection]
      · dsimp only [boundary]
        rw [← h0]
        exact hd
    · obtain ⟨hr, hc, hd⟩ := h
      have hs : orientedEdgeLatticeStep (γ j) = (0, 1) := by
        rw [hstep]
        simp [hr, hc]
      right; right; left
      refine ⟨?_, ?_⟩
      · rw [← orientedEdgeLatticeStep_direction, hs]
        simp [unitStepDirection]
      · dsimp only [boundary]
        rw [← h0]
        exact hd
    · obtain ⟨hr, hc, hd⟩ := h
      have hs : orientedEdgeLatticeStep (γ j) = (0, -1) := by
        rw [hstep]
        simp [hr, hc]
      right; right; right
      refine ⟨?_, ?_⟩
      · rw [← orientedEdgeLatticeStep_direction, hs]
        simp [unitStepDirection]
      · dsimp only [boundary]
        rw [← h0]
        exact hd
  exact Ising2DLambda.NecSuf.KacWard.right_boundary_direction_match
    (fun j => directionNumber (γ j)) boundary hcases j

end Ising2DLambda.KacWard
