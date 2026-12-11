/-
`claim_periodic_plane_lift_step_displacement` を、実際の閉じた非後退辺列 `γ` の周期持ち上げについて述べる具体版。
一周期内の点は周期持ち上げの定義、周期の継ぎ目は巻き付き終点公式（`planeLiftIntegerBase_endpoint`）、
一周期の外の一歩は周期の並進で一周期内へ戻し、平面持ち上げの有限漸化式で元の辺の変位を読む。
-/
import Ising2DLambda.KacWard.PeriodicPlaneLiftPeriodTurning
import Ising2DLambda.KacWard.PlaneLiftIntegerBaseEndpoint
import Ising2DLambda.KacWard.PlaneLiftIntegerBaseStep

namespace Ising2DLambda.KacWard

theorem directionUnitVector_unit (d : ZMod 4) :
    directionUnitVector d = (0, 1) ∨ directionUnitVector d = (1, 0) ∨
      directionUnitVector d = (0, -1) ∨ directionUnitVector d = (-1, 0) := by
  fin_cases d <;> decide

/-- `claim_periodic_plane_lift_step_displacement`。周期持ち上げの任意の一歩 `P̃_{h+1} - P̃_h` は、
余り `[h]_{m+1}` 番目の元の辺の変位である。 -/
theorem periodicPlaneLiftFromWalk_step_edgeDisplacement {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ) (h : ℤ) :
    periodicPlaneLiftFromWalk γ (h + 1) - periodicPlaneLiftFromWalk γ h =
      orientedEdgeLatticeStep (γ ⟨(h : ZMod (m + 1)).val, ZMod.val_lt _⟩) := by
  have hstep (j : ℕ) (hj : j < m + 1) :
      planeLiftIntegerBase γ ((j : ℤ) + 1) =
        planeLiftIntegerBase γ j + orientedEdgeLatticeStep
          ((fun i : ZMod (m + 1) => γ ⟨i.val, ZMod.val_lt i⟩) (j : ZMod (m + 1))) := by
    simpa [ZMod.val_natCast, Nat.mod_eq_of_lt hj] using planeLiftIntegerBase_step γ j hj
  exact periodicPlaneLift_step_edgeDisplacement (m + 1) L (planeLiftIntegerBase γ)
    (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ)
    (fun i => γ ⟨i.val, ZMod.val_lt i⟩) hstep (planeLiftIntegerBase_endpoint γ hγ) h

end Ising2DLambda.KacWard
