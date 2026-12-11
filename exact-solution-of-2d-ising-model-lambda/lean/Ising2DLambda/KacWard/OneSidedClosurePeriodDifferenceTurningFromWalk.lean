import Ising2DLambda.KacWard.OneSidedClosurePeriodDifferenceTurning
import Ising2DLambda.KacWard.OneSidedClosureProjectedLiftFromWalk
import Ising2DLambda.KacWard.ClosedNonbacktrackingWalk
import Ising2DLambda.KacWard.OneSidedClosureNonbacktracking
import Ising2DLambda.KacWard.PeriodicPlaneLiftPeriodTurningOfWalk

namespace Ising2DLambda.KacWard

/-- `claim_one_sided_closure_period_difference_turning`。実際の閉歩道から作る一側閉包について、
基点 `k₀` が一側閉包の基点の条件（一周期の横断座標の最大を達成すること）を満たすとき、周期数 `c` と
`c + 1` の射影は閉じた非後退辺列で、その循環総回転数の差は元の閉歩道の循環総回転数である。 -/
theorem oneSidedClosureFromWalk_periodDifferenceTurning {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hwind : (horizontalDirectedWindingNumber γ,
      verticalDirectedWindingNumber γ) ≠ (0, 0))
    (k₀ : ℤ)
    (hmax : ∀ i : ℕ, i < m + 1 →
      windingTransverseCoordinateFromWalk γ (periodicPlaneLiftFromWalk γ i) ≤
        windingTransverseCoordinateFromWalk γ (periodicPlaneLiftFromWalk γ k₀))
    (t c : ℕ) (ht : 0 < t) (hc : 0 < c) :
    ∃ (hΓ' : closedNonbacktrackingWalk
        (planeUnitPathTorusProjection L
          (oneSidedClosureLength (m + 1) L (verticalDirectedWindingNumber γ)
            (horizontalDirectedWindingNumber γ) t (c + 1) - 1 + 1)
          (fun i : Fin (oneSidedClosureLength (m + 1) L (verticalDirectedWindingNumber γ)
              (horizontalDirectedWindingNumber γ) t (c + 1) - 1 + 1 + 1) =>
            oneSidedClosurePoint (m + 1) L (planeLiftIntegerBase γ)
              (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ)
              k₀ t (c + 1) i.val)))
      (hΓ : closedNonbacktrackingWalk
        (planeUnitPathTorusProjection L
          (oneSidedClosureLength (m + 1) L (verticalDirectedWindingNumber γ)
            (horizontalDirectedWindingNumber γ) t c - 1 + 1)
          (fun i : Fin (oneSidedClosureLength (m + 1) L (verticalDirectedWindingNumber γ)
              (horizontalDirectedWindingNumber γ) t c - 1 + 1 + 1) =>
            oneSidedClosurePoint (m + 1) L (planeLiftIntegerBase γ)
              (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ)
              k₀ t c i.val))),
      cyclicTotalTurning _ hΓ' - cyclicTotalTurning _ hΓ = cyclicTotalTurning γ hγ := by
  -- 各周期数の射影は閉じた非後退辺列（単位歩・閉性・隣接二歩の非逆向きから）
  have hclosedWalk (k : ℕ) (hk : 0 < k) : closedNonbacktrackingWalk
      (planeUnitPathTorusProjection L
        (oneSidedClosureLength (m + 1) L (verticalDirectedWindingNumber γ)
          (horizontalDirectedWindingNumber γ) t k - 1 + 1)
        (fun i : Fin (oneSidedClosureLength (m + 1) L (verticalDirectedWindingNumber γ)
            (horizontalDirectedWindingNumber γ) t k - 1 + 1 + 1) =>
          oneSidedClosurePoint (m + 1) L (planeLiftIntegerBase γ)
            (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ)
            k₀ t k i.val)) := by
    have hN : 0 < oneSidedClosureLength (m + 1) L (verticalDirectedWindingNumber γ)
        (horizontalDirectedWindingNumber γ) t k := by
      have := Nat.mul_pos hk (by omega : 0 < m + 1)
      unfold oneSidedClosureLength
      omega
    obtain ⟨hadj, hclose⟩ :=
      oneSidedClosurePointFromWalk_nonbacktracking γ hγ hwind k₀ hmax t k ht hk
    have hunit := oneSidedClosureFromWalk_unit_steps γ hγ hwind k₀ t k ht hk
    have hcl := oneSidedClosureFromWalk_closed γ k₀ t k hk
    apply planeUnitPathTorusProjection_closedNonbacktracking_of_nonreversing L _ _
      (fun j hj => hunit j (by omega))
    · intro s hs
      exact hadj s (by omega)
    · rw [Nat.sub_add_cancel hN]
      exact hclose
    · rw [Nat.sub_add_cancel hN]
      exact congrArg (planeVertexProjection L) hcl
  refine ⟨hclosedWalk (c + 1) (by omega), hclosedWalk c hc, ?_⟩
  have hsum : 0 < (horizontalDirectedWindingNumber γ).natAbs +
      (verticalDirectedWindingNumber γ).natAbs := by
    by_contra h
    have hh : horizontalDirectedWindingNumber γ = 0 :=
      Int.natAbs_eq_zero.mp (by omega)
    have hv : verticalDirectedWindingNumber γ = 0 :=
      Int.natAbs_eq_zero.mp (by omega)
    exact hwind (Prod.ext hh hv)
  have hn : 0 < L * (horizontalDirectedWindingNumber γ).natAbs +
      L * (verticalDirectedWindingNumber γ).natAbs := by
    rw [← Nat.mul_add]
    exact Nat.mul_pos (NeZero.pos L) hsum
  have hb : 0 < t * ((horizontalDirectedWindingNumber γ).natAbs +
      (verticalDirectedWindingNumber γ).natAbs) := Nat.mul_pos ht hsum
  -- 周期持ち上げの一周期の回転和は元の辺列の循環総回転数（`claim_periodic_plane_lift_period_turning`）、
  -- 各周期数の一側閉包の歩は単位格子歩（`claim_one_sided_periodic_lift_closure_closed_unit_steps`）
  exact oneSidedClosure_periodDifferenceTurning (m + 1) L (planeLiftIntegerBase γ)
    (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ)
    k₀ t c (fun k hk => oneSidedClosureFromWalk_unit_steps γ hγ hwind k₀ t k ht hk)
    hn hb hc _ (periodicPlaneLiftFromWalk_periodTurning γ hγ k₀) _ _

end Ising2DLambda.KacWard
