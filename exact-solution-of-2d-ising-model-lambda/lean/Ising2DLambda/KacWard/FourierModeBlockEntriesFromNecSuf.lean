/-
具体版が必要十分版の特殊化として得られることの導出。

モードの添字 `(ϖ, ς, δ)` を、方向番号 `δ ∈ ZMod 4` と、モードの対 `(ϖ, ς)`（添字集合に入るもの）の
組へ並べ替える全単射を `κ` に合成し、小行列を `(ϖ, ς) ↦ modeSmallMatrix z ϖ ς` の定数多項式の行列、
ブロック行列を `modeBlockMatrix` の定数多項式の行列に取って、必要十分版
`fourier_mode_block_entries_necSuf` を適用する。
-/
import Ising2DLambda.KacWard.FourierModeBlockEntries
import Ising2DLambda.NecSuf.KacWard.FourierModeBlockEntries

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/-- 添字集合に入るモードの対。 -/
def fourierModePair (L : ℕ) (s : SpinStructure) : Type :=
  {p : Qbar × Qbar // p.1 ∈ horizontalTwistedModes L s ∧ p.2 ∈ verticalTwistedModes L s}

/-- モードの添字 `(ϖ, ς, δ)` を `(δ, (ϖ, ς))` へ並べ替える全単射。 -/
def fourierModeIndexSplit (L : ℕ) (s : SpinStructure) :
    {m // m ∈ fourierModeIndexSet L s} ≃ ZMod 4 × fourierModePair L s where
  toFun m := (m.val.2.2, ⟨(m.val.1, m.val.2.1), m.property⟩)
  invFun q := ⟨(q.2.val.1, q.2.val.2, q.1), q.2.property⟩
  left_inv m := rfl
  right_inv q := rfl

/-- `claim_fourier_mode_block_entries` を必要十分版から導く。 -/
theorem fourier_mode_block_entries_from_necSuf {L : ℕ} [DecidableEq Qbar] (z : Qbar)
    (s : SpinStructure)
    (κ : OrientedEdge L ≃ {m // m ∈ fourierModeIndexSet L s})
    (g h : OrientedEdge L) :
    (1 - (Polynomial.X : QbarPoly) • (modeBlockMatrix z s κ).map Polynomial.C) g h =
      if ((κ g).val.1, (κ g).val.2.1) = ((κ h).val.1, (κ h).val.2.1) then
        (1 - (Polynomial.X : QbarPoly) •
          (modeSmallMatrix z (κ g).val.1 (κ g).val.2.1).map Polynomial.C)
          (κ g).val.2.2 (κ h).val.2.2
      else 0 := by
  classical
  let κ' := κ.trans (fourierModeIndexSplit L s)
  let small : fourierModePair L s → Matrix (ZMod 4) (ZMod 4) QbarPoly :=
    fun p => (modeSmallMatrix z p.val.1 p.val.2).map Polynomial.C
  have hpair (g h : OrientedEdge L) :
      (κ' g).2 = (κ' h).2 ↔
        ((κ g).val.1, (κ g).val.2.1) = ((κ h).val.1, (κ h).val.2.1) := by
    constructor
    · intro hp
      exact congrArg Subtype.val hp
    · intro hp
      exact Subtype.ext hp
  have hB : ∀ g h, (modeBlockMatrix z s κ).map Polynomial.C g h =
      if (κ' g).2 = (κ' h).2 then small (κ' g).2 (κ' g).1 (κ' h).1 else 0 := by
    intro g h
    by_cases hm : ((κ g).val.1, (κ g).val.2.1) = ((κ h).val.1, (κ h).val.2.1)
    · obtain ⟨hv, hw⟩ := Prod.mk.inj hm
      rw [if_pos ((hpair g h).mpr hm)]
      simp [modeBlockMatrix, small, κ', fourierModeIndexSplit, hv, hw]
    · rw [if_neg (fun h' => hm ((hpair g h).mp h'))]
      have hm' : ¬ ((κ g).val.1 = (κ h).val.1 ∧ (κ g).val.2.1 = (κ h).val.2.1) :=
        fun h' => hm (Prod.ext h'.1 h'.2)
      simp [modeBlockMatrix, hm']
  have hnec := Ising2DLambda.NecSuf.KacWard.fourier_mode_block_entries_necSuf
    κ' small ((modeBlockMatrix z s κ).map Polynomial.C) hB (Polynomial.X : QbarPoly) g h
  rw [hnec]
  by_cases hm : ((κ g).val.1, (κ g).val.2.1) = ((κ h).val.1, (κ h).val.2.1)
  · rw [if_pos ((hpair g h).mpr hm), if_pos hm]
    rfl
  · rw [if_neg (fun h' => hm ((hpair g h).mp h')), if_neg hm]

end Ising2DLambda.KacWard
