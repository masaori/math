/- 具体版 `localPairingChoices_card` が必要十分版 `localPairingChoices_card` の適用として得られることの導出。
二つの選び方の集合は同じ条件で切り出した `Fin 4 → Fin 4` の部分集合なので一致し、
必要十分版の結論がそのまま具体版の結論になる。 -/
import Ising2DLambda.KacWard.LocalPairingChoiceCount
import Ising2DLambda.NecSuf.KacWard.LocalPairingChoiceCount

namespace Ising2DLambda.KacWard

/-- `claim_local_pairing_four_ports_count` を必要十分版から導く。 -/
theorem localPairingChoices_card_from_necSuf (S : Finset (Fin 4))
    (hcard : S.card = 0 ∨ S.card = 2 ∨ S.card = 4) :
    (S.card = 4 → (localPairingChoices S).card = 3) ∧
    (S.card ≠ 4 → (localPairingChoices S).card = 1) :=
  -- 二つの選び方の集合は定義が同じなので、必要十分版の結論がそのまま具体版の結論である
  Ising2DLambda.NecSuf.KacWard.localPairingChoices_card S hcard

end Ising2DLambda.KacWard
