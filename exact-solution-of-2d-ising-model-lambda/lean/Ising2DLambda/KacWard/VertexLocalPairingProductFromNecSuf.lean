/-
具体版が必要十分版の特殊化として得られることの導出。

頂点ごとの局所対の選び方の族 `vertexLocalPairingChoices` は、必要十分版の定義
`localChoiceFamilies` に、各頂点で選ばれた口の番号の集合 `selectedPortNumbers P` を
代入したものである。
-/
import Ising2DLambda.KacWard.VertexLocalPairingProduct
import Ising2DLambda.NecSuf.KacWard.VertexLocalPairingProduct

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial Ising2DLambda.TransferMatrix

theorem vertexLocalPairingChoices_from_necSuf {L : ℕ} [NeZero L] (P : Finset (Edge L)) :
    vertexLocalPairingChoices P =
      Ising2DLambda.NecSuf.KacWard.localChoiceFamilies (selectedPortNumbers P) := by
  have hchoices (S : Finset (Fin 4)) :
      localPairingChoices S = Ising2DLambda.NecSuf.KacWard.localPairingChoices S := rfl
  simp only [vertexLocalPairingChoices, Ising2DLambda.NecSuf.KacWard.localChoiceFamilies,
    hchoices]

end Ising2DLambda.KacWard
