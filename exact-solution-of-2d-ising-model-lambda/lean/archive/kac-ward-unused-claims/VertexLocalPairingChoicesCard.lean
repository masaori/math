/-
参照用ノート `note_kac_ward_definition_vertex_local_pairing_choices_card_archived`
（元の `claim_vertex_local_pairing_product`）の具体版と必要十分版。
どの証明もこの個数の等式を引かないので、ビルドの対象から外した。
-/
import Ising2DLambda.KacWard.VertexLocalPairingProduct
import Ising2DLambda.NecSuf.KacWard.VertexLocalPairingProduct

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial Ising2DLambda.TransferMatrix

theorem vertexLocalPairingChoices_card {L : ℕ} [NeZero L]
    (P : Finset (Edge L)) :
    (vertexLocalPairingChoices P).card =
      ∏ v : Vertex L, (localPairingChoices (selectedPortNumbers P v)).card := by
  classical
  exact Fintype.card_piFinset _

end Ising2DLambda.KacWard

namespace Ising2DLambda.NecSuf.KacWard

theorem localChoiceFamilies_card {V : Type*} [Fintype V] [DecidableEq V]
    (S : V → Finset (Fin 4)) :
    (localChoiceFamilies S).card = ∏ v : V, (localPairingChoices (S v)).card := by
  classical
  exact Fintype.card_piFinset _

end Ising2DLambda.NecSuf.KacWard
