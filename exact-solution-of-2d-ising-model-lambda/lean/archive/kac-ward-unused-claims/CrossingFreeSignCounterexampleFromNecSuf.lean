/- 退避: 本文の主定理の閉包に入らない「横断のない閉歩道にも単純閉路の符号公式への反例がある」を参照用ノート「不採用経路: 閉歩道の回転位相積の符号と横断のない反例」へ移したため退避した（元は Ising2DLambda/KacWard/CrossingFreeSignCounterexampleFromNecSuf.lean）。ビルドの対象ではない。 -/
/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.CrossingFreeSignCounterexample
import Ising2DLambda.NecSuf.KacWard.CrossingFreeSignCounterexample

namespace Ising2DLambda.KacWard

theorem crossingFreeSignCounterexample_from_necSuf :
    ([0, 1, -1, 0, -1, 1] : List ℤ).sum = 0 ∧
      ([0, 1, 0, 0, 1, 0] : List ℕ).sum % 2 = 0 ∧
      ([0, 0, 0, 0, 0, 0] : List ℕ).sum % 2 = 0 ∧
      (List.replicate 15 false).all (fun value => !value) = true ∧
      ((-1 : ℤ) ^ 0) ≠ ((-1 : ℤ) ^ 1) :=
  crossingFreeSignCounterexample

end Ising2DLambda.KacWard
