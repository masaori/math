/- 退避: 本文から参照用ノートへ移した主張の必要十分版で、退避した（元は Ising2DLambda/NecSuf/KacWard/TransverseTranslatedFamily.lean の一部）。ビルドの対象ではない。 -/
import Ising2DLambda.NecSuf.KacWard.TransverseTranslatedFamily

namespace Ising2DLambda.NecSuf.KacWard

/-- 元の点族が整数区間に入り、二つの移動量の座標差が区間幅を超えれば、
    二つの平行移動像は交わらない。 -/
theorem translatedFamilies_disjoint_necSuf
    {I G : Type*} [AddCommGroup G]
    (base : I → G) (shift : G) (coordinate : G →+ ℤ)
    (lower upper u v : ℤ)
    (hlower : ∀ i, lower ≤ coordinate (base i))
    (hupper : ∀ i, coordinate (base i) ≤ upper)
    (hgap : (v - u) * coordinate shift > upper - lower) :
    ∀ i j, translatedFamily base shift u i ≠ translatedFamily base shift v j := by
  intro i j heq
  have hcoordinate := congrArg coordinate heq
  rw [translatedFamily_coordinate_necSuf, translatedFamily_coordinate_necSuf] at hcoordinate
  have hi := hupper i
  have hj := hlower j
  ring_nf at hgap hcoordinate
  omega

end Ising2DLambda.NecSuf.KacWard
