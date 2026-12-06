import Ising2DLambda.KacWard.OneSidedClosurePeriodDifferenceTurning
import Ising2DLambda.KacWard.PlaneLiftIntegerBaseEndpoint
import Ising2DLambda.KacWard.ClosedNonbacktrackingWalk
import Ising2DLambda.KacWard.OneSidedClosureNonbacktracking
import Ising2DLambda.KacWard.PeriodicPlaneLiftPeriodTurningOfWalk

namespace Ising2DLambda.KacWard

/-- 実際の閉歩道から作る一側閉包の周期数差は、元の辺列の循環回転和である。
人手証明と同じく、基点 `k₀` は一側閉包の基点の条件（一周期の横断座標の最大を達成すること）を満たすとし、
周期数 `c` と `c + 1` の一側閉包の歩が隣り合う二歩（閉じ目を含む）で逆向きにならないこと、
すなわち射影が閉じた非後退辺列になって循環総回転数が定まることも結論に含める。 -/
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
    (∀ c' : ℕ, c' = c ∨ c' = c + 1 →
      let W := oneSidedClosurePoint (m + 1) L (planeLiftIntegerBase γ)
        (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) k₀ t c'
      let N := oneSidedClosureLength (m + 1) L
        (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) t c'
      (∀ j, j + 1 < N → W (j + 2) - W (j + 1) ≠ -(W (j + 1) - W j)) ∧
        W 1 - W 0 ≠ -(W N - W (N - 1))) ∧
    oneSidedClosureProjectedTurning (m + 1) L (planeLiftIntegerBase γ)
        (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ)
        k₀ t (c + 1) -
      oneSidedClosureProjectedTurning (m + 1) L (planeLiftIntegerBase γ)
        (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ)
        k₀ t c =
      ∑ j : ZMod (m + 1),
        directionPairTurning
          (directionNumber (γ ⟨j.val, ZMod.val_lt j⟩))
          (directionNumber (γ ⟨(j + 1).val, ZMod.val_lt (j + 1)⟩)) := by
  -- 射影が閉じた非後退辺列になること（最大横断水準で切断した一側閉包の非後退性）
  refine ⟨fun c' hc' => oneSidedClosurePointFromWalk_nonbacktracking γ hγ hwind k₀ hmax t c' ht
    (by rcases hc' with rfl | rfl <;> omega), ?_⟩
  let γz : ZMod (m + 1) → OrientedEdge L :=
    fun j => γ ⟨j.val, ZMod.val_lt j⟩
  have hstep (j : ℕ) (hj : j < m + 1) :
      planeLiftIntegerBase γ ((j : ℤ) + 1) =
        planeLiftIntegerBase γ j + orientedEdgeLatticeStep (γz (j : ZMod (m + 1))) := by
    simpa [γz, ZMod.val_natCast, Nat.mod_eq_of_lt hj] using
      planeLiftIntegerBase_step γ j hj
  have hend := planeLiftIntegerBase_endpoint γ hγ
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
  -- 周期持ち上げの一周期の回転和は元の辺列の循環総回転数（`claim_periodic_plane_lift_period_turning`）
  have hperiodTurning := periodicPlaneLiftFromWalk_periodTurning γ hγ k₀
  rw [← sum_zmod_directionPairTurning_eq_cyclicTotalTurning γ hγ] at hperiodTurning
  exact oneSidedClosure_periodDifferenceTurning (m + 1) L (planeLiftIntegerBase γ)
    (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ)
    k₀ t c γz hstep hend hn hb hc _ hperiodTurning

end Ising2DLambda.KacWard
