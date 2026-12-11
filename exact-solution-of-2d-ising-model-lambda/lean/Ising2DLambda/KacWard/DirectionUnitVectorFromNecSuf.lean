/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.DirectionUnitVector
import Ising2DLambda.KacWard.PeriodicPlaneLiftPeriodTurning
import Ising2DLambda.NecSuf.KacWard.DirectionUnitVector

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial

theorem directionUnitVector_from_necSuf (d : ZMod 4) :
    directionUnitVector d =
      Ising2DLambda.NecSuf.KacWard.directionUnitVector
        (0, 1) (1, 0) (0, -1) (-1, 0) d := rfl

/-- `claim_displacement_is_direction_unit`: 辺の種類を「番号が `L²` 未満」で読む判定に取り、
必要十分版 `planeDisplacement_eq_directionUnitVector` を適用する。 -/
theorem orientedEdgeLatticeStep_eq_directionUnitVector_from_necSuf {L : ℕ}
    (e : OrientedEdge L) :
    orientedEdgeLatticeStep e = directionUnitVector (directionNumber e) := by
  let isHorizontal : Edge L → Bool := fun edge => decide (edge.val < L ^ 2)
  have hstep : orientedEdgeLatticeStep e =
      Ising2DLambda.NecSuf.KacWard.planeDisplacement isHorizontal e := by
    simp [orientedEdgeLatticeStep, Ising2DLambda.NecSuf.KacWard.planeDisplacement,
      isHorizontal]
  have hdirection : directionNumber e =
      Ising2DLambda.NecSuf.KacWard.directionNumberOf isHorizontal e := by
    simp [directionNumber, Ising2DLambda.NecSuf.KacWard.directionNumberOf, isHorizontal]
  rw [hstep, hdirection, directionUnitVector_from_necSuf]
  exact Ising2DLambda.NecSuf.KacWard.planeDisplacement_eq_directionUnitVector isHorizontal e

end Ising2DLambda.KacWard
