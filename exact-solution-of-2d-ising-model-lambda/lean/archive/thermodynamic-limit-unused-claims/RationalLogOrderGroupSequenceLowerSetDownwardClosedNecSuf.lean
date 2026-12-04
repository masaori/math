/- 退避: 本文から参照用ノート「列が定める下組の下閉性」へ移した主張の必要十分版
（元は Ising2DLambda/NecSuf/ThermodynamicLimit/RationalLogOrderGroupSequenceLowerSet.lean）。ビルドの対象ではない。 -/
import Ising2DLambda.NecSuf.ThermodynamicLimit.RationalLogOrderGroupSequenceLowerSet

namespace Ising2DLambda.NecSuf.ThermodynamicLimit

variable {X : Type*} [Add X] [Zero X]

/-- `μ ∈ A` かつ `μ' ≤ μ` なら `μ' ∈ A`。証人 `ε, N` を引き継ぎ、加法単調性と推移律だけで示す。 -/
theorem mem_lowerSetOfSequence_of_le_necSuf (le : X → X → Prop)
    (htrans : ∀ {x y z : X}, le x y → le y z → le x z)
    (hadd : ∀ {x y : X} (z : X), le x y → le (x + z) (y + z))
    (l : ℕ → X) {μ μ' : X} (hμ : μ ∈ lowerSetOfSequence le l) (hle : le μ' μ) :
    μ' ∈ lowerSetOfSequence le l := by
  obtain ⟨ε, hε0, hεne, N, hN1, hN⟩ := hμ
  refine ⟨ε, hε0, hεne, N, hN1, ?_⟩
  intro L hL
  exact htrans (hadd ε hle) (hN L hL)

end Ising2DLambda.NecSuf.ThermodynamicLimit
