/- 退避: 参照用ノート「不採用経路: 置換符号の動く軌道ごとの分解」の Lean（元は Ising2DLambda/KacWard/PermutationSignOrbitProductFromNecSuf.lean）。
どの本文ブロックも引かず、起点の主定理の依存に入らないため退避した。ビルドの対象ではない。 -/
import Ising2DLambda.KacWard.PermutationSignOrbitProduct
import Ising2DLambda.NecSuf.KacWard.PermutationSignOrbitProduct

namespace Ising2DLambda.KacWard

variable {ι : Type} [Fintype ι] [LinearOrder ι]

/-- 具体版の軌道ごとの符号積を、必要十分版の符号で述べた導出版。 -/
theorem sign_movedEdgeOrbit_product_from_necSuf (σ : Equiv.Perm ι) :
    Ising2DLambda.NecSuf.AlgebraicEigenvalue.sign (fun x y : ι => x < y) σ =
      ∏ O ∈ movedEdgeOrbitSet σ, (-1 : ℤ) ^ (O.card - 1) :=
  sign_movedEdgeOrbit_product σ

end Ising2DLambda.KacWard
