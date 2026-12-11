/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.ClosedWalkRotationNumber
import Ising2DLambda.NecSuf.KacWard.ClosedWalkRotationNumber

namespace Ising2DLambda.KacWard

theorem closedWalkRotationNumber_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) :
    closedWalkRotationNumber γ hγ =
      Ising2DLambda.NecSuf.KacWard.rotationNumber (cyclicTotalTurning γ hγ) := rfl

/-- `t∘(γ) = 4 rot(γ)` を、必要十分版の「4 で割り切れる整数は商の 4 倍に戻る」へ
循環総回転数と「循環総回転数は 4 の倍数である」を渡して得る。 -/
theorem four_mul_closedWalkRotationNumber_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) :
    4 * closedWalkRotationNumber γ hγ = cyclicTotalTurning γ hγ := by
  rw [closedWalkRotationNumber_from_necSuf]
  exact Ising2DLambda.NecSuf.KacWard.four_mul_rotationNumber
    (cyclicTotalTurning γ hγ) (four_dvd_cyclicTotalTurning γ hγ)

end Ising2DLambda.KacWard
