/-
具体版が必要十分版の特殊化として得られることの導出。

座標の環を `ZMod L`、辺を作る写像を `edgeOfRow L`、両端点を `boundary0 L`・`boundary1 L`、
横辺であることを辺の番号が `L^2` 未満であることにとって必要十分版を適用する。
-/
import Ising2DLambda.KacWard.ShortPairRotationPhaseNonzero
import Ising2DLambda.NecSuf.KacWard.SourceDirectionBijection

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial Ising2DLambda.TransferMatrix

/-- `claim_source_direction_bijection` を必要十分版から導く。 -/
theorem sourceDirection_bijective_from_necSuf {L : ℕ} [NeZero L] :
    Function.Bijective (fun e : OrientedEdge L =>
      (orientedSource e, directionNumber e)) := by
  exact Ising2DLambda.NecSuf.KacWard.sourceDirection_bijective_necSuf
    (edgeOfRow L) (boundary0 L) (boundary1 L) (fun e : Edge L => e.val < L ^ 2)
    (edgeOfRow_boundary0 L) (edgeOfRow_boundary1_horizontal L) (edgeOfRow_boundary1_vertical L)
    (fun i j => by simpa [edgeOfRow] using rowColumnIndex_lt L i j)
    (fun i j => by simp [edgeOfRow])
    (by rw [card_edge, ZMod.card])

end Ising2DLambda.KacWard
