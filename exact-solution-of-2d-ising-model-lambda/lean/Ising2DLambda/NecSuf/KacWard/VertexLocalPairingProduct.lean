import Ising2DLambda.NecSuf.KacWard.LocalPairingChoiceCount

namespace Ising2DLambda.NecSuf.KacWard

def localChoiceFamilies {V : Type*} [Fintype V] [DecidableEq V]
    (S : V → Finset (Fin 4)) : Finset (V → Fin 4 → Fin 4) :=
  Fintype.piFinset (fun v => localPairingChoices (S v))

end Ising2DLambda.NecSuf.KacWard
