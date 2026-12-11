import Ising2DLambda.KacWard.OneSidedClosureNonbacktracking
import Ising2DLambda.KacWard.PeriodicPlaneLiftPeriodTurning
import Ising2DLambda.KacWard.OneSidedClosurePointInjectiveFromWalk
import Ising2DLambda.KacWard.PlaneSimpleCycleTorusProjection
import Ising2DLambda.KacWard.PeriodicPlaneLiftStepDisplacement

namespace Ising2DLambda.KacWard


/-- 実際の閉歩道から作った一側閉包の各歩は単位格子歩である。 -/
theorem oneSidedClosureFromWalk_unit_steps {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hwind : (horizontalDirectedWindingNumber γ,
      verticalDirectedWindingNumber γ) ≠ (0, 0))
    (k₀ : ℤ) (t c : ℕ) (ht : 0 < t) (hc : 0 < c) :
    let W := oneSidedClosurePoint (m + 1) L (planeLiftIntegerBase γ)
      (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) k₀ t c
    let N := oneSidedClosureLength (m + 1) L
      (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) t c
    ∀ j < N, W (j + 1) - W j = (0, 1) ∨
      W (j + 1) - W j = (1, 0) ∨
      W (j + 1) - W j = (0, -1) ∨
      W (j + 1) - W j = (-1, 0) := by
  -- 周期持ち上げの任意の一歩は元の辺の変位であり（`claim_periodic_plane_lift_step_displacement`）、
  -- 変位は方向の単位ベクトルである（`claim_displacement_is_direction_unit`）
  have hlift (k : ℤ) :
      let u := periodicPlaneLiftFromWalk γ (k + 1) - periodicPlaneLiftFromWalk γ k
      u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0) := by
    simp only
    rw [periodicPlaneLiftFromWalk_step_edgeDisplacement γ hγ k,
      orientedEdgeLatticeStep_eq_directionUnitVector]
    exact directionUnitVector_unit _
  have hsum : 0 < (horizontalDirectedWindingNumber γ).natAbs +
      (verticalDirectedWindingNumber γ).natAbs := by
    by_contra h
    have hh : horizontalDirectedWindingNumber γ = 0 :=
      Int.natAbs_eq_zero.mp (by omega)
    have hv : verticalDirectedWindingNumber γ = 0 :=
      Int.natAbs_eq_zero.mp (by omega)
    exact hwind (Prod.ext hh hv)
  exact oneSidedClosurePoint_unit_steps (m + 1) L (planeLiftIntegerBase γ)
    (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) k₀ t c hlift
    (by rw [← Nat.mul_add]; exact Nat.mul_pos (NeZero.pos L) hsum)
    (Nat.mul_pos ht hsum) hc

/-- 実際の閉歩道から作った一側閉包は閉じている（終点は始点に一致する）。 -/
theorem oneSidedClosureFromWalk_closed {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (k₀ : ℤ) (t c : ℕ) (hc : 0 < c) :
    let W := oneSidedClosurePoint (m + 1) L (planeLiftIntegerBase γ)
      (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) k₀ t c
    let N := oneSidedClosureLength (m + 1) L
      (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) t c
    W N = W 0 := by
  dsimp only
  let W := oneSidedClosurePoint (m + 1) L (planeLiftIntegerBase γ)
    (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) k₀ t c
  let N := oneSidedClosureLength (m + 1) L
    (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) t c
  change W N = W 0
  let wh := horizontalDirectedWindingNumber γ
  let wv := verticalDirectedWindingNumber γ
  let p := fun i : ℕ => periodicPlaneLift (m + 1) (planeLiftIntegerBase γ) L wv wh (k₀ + i)
  let S := p 0
  let b := t * (wh.natAbs + wv.natAbs)
  let n := L * wh.natAbs + L * wv.natAbs
  let q := iteratedTransverseStaircase wh wv (S + c • windingShift L wv wh)
  let r := oneSidedParallelReturn L wh wv (S + t • (wh, -wv)) c
  let s := iteratedTransverseStaircase wh wv S
  have hN : N = c * (m + 1) + 2 * b + c * n := by
    dsimp [N, oneSidedClosureLength, b, n, wh, wv]
    omega
  rw [hN]
  change oneSidedPeriodicLiftClosure p q r s (c * (m + 1)) b (c * n)
    (c * (m + 1) + 2 * b + c * n) =
      oneSidedPeriodicLiftClosure p q r s (c * (m + 1)) b (c * n) 0
  have ha : 0 < c * (m + 1) := Nat.mul_pos hc (by omega)
  have hna : ¬c * (m + 1) + 2 * b + c * n < c * (m + 1) := by omega
  have hnab : ¬c * (m + 1) + 2 * b + c * n < c * (m + 1) + b := by omega
  have hnabc : ¬c * (m + 1) + 2 * b + c * n < c * (m + 1) + b + c * n := by omega
  simp [oneSidedPeriodicLiftClosure, oneSidedFourSegmentPath,
    ha, hna, hnab, hnabc, s, S, iteratedTransverseStaircase,
    iteratedStaircase, windingTransverseStaircase, twoPhaseStaircase]

/-- A point-simple one-sided closure projects to a closed nonbacktracking walk. -/
theorem oneSidedClosureProjectionFromWalk_closedNonbacktracking_of_point_injective
    {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hwind : (horizontalDirectedWindingNumber γ,
      verticalDirectedWindingNumber γ) ≠ (0, 0))
    (k₀ : ℤ)
    (hsimple : ∀ t c : ℕ, 0 < t → 0 < c →
      let W := oneSidedClosurePoint (m + 1) L (planeLiftIntegerBase γ)
        (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) k₀ t c
      let N := oneSidedClosureLength (m + 1) L
        (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) t c
      ∀ i < N, ∀ j < N, W i = W j → i = j) :
    ∀ t c : ℕ, 0 < t → 0 < c →
      let W := oneSidedClosurePoint (m + 1) L (planeLiftIntegerBase γ)
        (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) k₀ t c
      let N := oneSidedClosureLength (m + 1) L
        (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) t c
      let edge := planeUnitPathTorusProjection L N (fun j : Fin (N + 1) => W j.val)
      (∀ j : Fin N,
        orientedSource (edge j) = planeVertexProjection L (W j.val) ∧
        orientedTarget (edge j) = planeVertexProjection L (W (j.val + 1))) ∧
      (∀ j k : Fin N, k.val = (j.val + 1) % N →
        orientedTarget (edge j) = orientedSource (edge k)) ∧
      (∀ j k : Fin N, k.val = (j.val + 1) % N →
        edge k ≠ reversal (edge j)) := by
  intro t c ht hc
  dsimp only
  let W := oneSidedClosurePoint (m + 1) L (planeLiftIntegerBase γ)
    (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) k₀ t c
  let N := oneSidedClosureLength (m + 1) L
    (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) t c
  have hsum : 0 < (horizontalDirectedWindingNumber γ).natAbs +
      (verticalDirectedWindingNumber γ).natAbs := by
    by_contra h
    have hh : horizontalDirectedWindingNumber γ = 0 :=
      Int.natAbs_eq_zero.mp (by omega)
    have hv : verticalDirectedWindingNumber γ = 0 :=
      Int.natAbs_eq_zero.mp (by omega)
    exact hwind (Prod.ext hh hv)
  have hN : 3 ≤ N := by
    dsimp [N, oneSidedClosureLength]
    have hb := Nat.mul_pos ht hsum
    have hm : 0 < c * (m + 1) := Nat.mul_pos hc (by omega)
    omega
  letI : NeZero N := ⟨by omega⟩
  have hunit (j : Fin N) :
      W (j.val + 1) - W j.val = (0, 1) ∨
      W (j.val + 1) - W j.val = (1, 0) ∨
      W (j.val + 1) - W j.val = (0, -1) ∨
      W (j.val + 1) - W j.val = (-1, 0) :=
    oneSidedClosureFromWalk_unit_steps γ hγ hwind k₀ t c ht hc j.val j.isLt
  have hclosed : W N = W 0 := oneSidedClosureFromWalk_closed γ k₀ t c hc
  have hsimple' (i j : Fin N) (hij : i ≠ j) : W i.val ≠ W j.val := by
    intro heq
    exact hij (Fin.ext (hsimple t c ht hc i.val i.isLt j.val j.isLt heq))
  have hprojection :=
    planeUnitPathTorusProjection_closedNonbacktracking L N hN
      (fun j : Fin (N + 1) => W j.val)
      (by intro j; exact hunit j)
      (by simpa using hclosed)
      (by intro i j hij; exact hsimple' i j hij)
  dsimp only at hprojection ⊢
  refine ⟨hprojection.1, ?_, ?_⟩
  · intro j k hk
    have hkj : k = j + 1 := Fin.ext (by simpa [Fin.val_add] using hk)
    subst k
    exact hprojection.2.1 j
  · intro j k hk
    have hkj : k = j + 1 := Fin.ext (by simpa [Fin.val_add] using hk)
    subst k
    exact hprojection.2.2 j

end Ising2DLambda.KacWard
