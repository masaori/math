/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.ShortPairRotationPhaseNonzero
import Ising2DLambda.NecSuf.KacWard.ShortPairRotationPhaseNonzero
import Ising2DLambda.KacWard.ReversalDirectionShift

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

open Ising2DLambda.PartitionPolynomial Ising2DLambda.TransferMatrix

/-- 必要十分版を、向き付き辺・始点・方向番号・反転・回転位相へ適用する。 -/
theorem shortPairRotationPhase_ne_zero_from_necSuf {L : ℕ} [NeZero L] (z : Qbar)
    (hz : z ^ (4 : ℕ) = -1) (e f : OrientedEdge L)
    (hsource : orientedSource e = orientedSource f) (hne : e ≠ f) :
    rotationPhase z (reversal e) f ≠ 0 := by
  exact (Ising2DLambda.NecSuf.KacWard.short_pair_rotation_phase_necSuf
    orientedSource directionNumber reversal (rotationPhase z) z
    (fun a b hsrc hdir => sourceDirection_bijective.1 (Prod.ext hsrc hdir))
    directionNumber_reversal (fun _ _ => rfl) hz e f hsource hne).2

end Ising2DLambda.KacWard
