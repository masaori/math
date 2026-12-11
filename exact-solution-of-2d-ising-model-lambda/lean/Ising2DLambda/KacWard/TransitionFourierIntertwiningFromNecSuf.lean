/-
具体版が必要十分版の特殊化として得られることの導出。

`claim_transition_fourier_intertwining` を、必要十分版 `transition_fourier_intertwining_necSuf` に
モードの添字を「二つのねじれたモードの対」と「方向番号」の組へ並べ直した全単射、
端点のモードベクトル `endpointModeVector`、モードごとの小行列 `modeSmallMatrix` を代入して得る。
各モードベクトルへの作用は `transition_on_endpointModeVector_from_necSuf` が与える。
-/
import Ising2DLambda.KacWard.TransitionFourierIntertwining
import Ising2DLambda.KacWard.TransitionOnEndpointModeVectorFromNecSuf
import Ising2DLambda.NecSuf.KacWard.TransitionFourierIntertwining

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/-- 二つのねじれたモードの対の全体。 -/
private abbrev ModePairs (L : ℕ) (s : SpinStructure) :=
  {p : Qbar × Qbar // p.1 ∈ horizontalTwistedModes L s ∧ p.2 ∈ verticalTwistedModes L s}

/-- モードの添字を、二つのねじれたモードの対と方向番号の組へ並べ直す。 -/
private def modeIndexSplit (L : ℕ) (s : SpinStructure) :
    {m // m ∈ fourierModeIndexSet L s} ≃ ModePairs L s × ZMod 4 where
  toFun m := (⟨(m.val.1, m.val.2.1), m.property⟩, m.val.2.2)
  invFun q := ⟨(q.1.val.1, q.1.val.2, q.2), q.1.property⟩
  left_inv m := rfl
  right_inv q := rfl

theorem transition_fourier_intertwining_from_necSuf {L : ℕ} [NeZero L]
    (z : Qbar) (s : SpinStructure)
    (κ : OrientedEdge L ≃ {m // m ∈ fourierModeIndexSet L s}) :
    kacWardTransitionMatrix L z s * twistedFourierMatrix s κ =
      twistedFourierMatrix s κ * modeBlockMatrix z s κ := by
  classical
  let κ' : OrientedEdge L ≃ ModePairs L s × ZMod 4 := κ.trans (modeIndexSplit L s)
  letI : Fintype (ModePairs L s) :=
    Fintype.ofSurjective (fun e => (κ' e).1) (fun p => ⟨κ'.symm (p, 0), by simp⟩)
  let ψ : ModePairs L s → ZMod 4 → OrientedEdge L → Qbar := fun p d e =>
    endpointModeVector L p.val.1 p.val.2 d e
  let small : ModePairs L s → Matrix (ZMod 4) (ZMod 4) Qbar := fun p =>
    modeSmallMatrix z p.val.1 p.val.2
  have hsupport : ∀ p d e, directionNumber e ≠ d → ψ p d e = 0 := by
    intro p d e h
    simp [ψ, endpointModeVector, h]
  have haction : ∀ p d e, (kacWardTransitionMatrix L z s).mulVec (ψ p d) e =
      small p (directionNumber e) d * ψ p (directionNumber e) e := fun p d e =>
    transition_on_endpointModeVector_from_necSuf L (Nat.pos_of_ne_zero (NeZero.ne L))
      z s p.val.1 p.val.2 p.property.1 p.property.2 d e
  have hfourier : twistedFourierMatrix s κ =
      Ising2DLambda.NecSuf.KacWard.fourierMatrix κ' (fun m e => ψ m.1 m.2 e) := rfl
  have hblock : modeBlockMatrix z s κ =
      Ising2DLambda.NecSuf.KacWard.modeBlockMatrix κ' Prod.fst Prod.snd small := by
    ext g h
    have hiff : (κ' g).1 = (κ' h).1 ↔
        (κ g).val.1 = (κ h).val.1 ∧ (κ g).val.2.1 = (κ h).val.2.1 := by
      simp [κ', modeIndexSplit, Subtype.ext_iff]
    simp only [modeBlockMatrix, Ising2DLambda.NecSuf.KacWard.modeBlockMatrix]
    by_cases hc : (κ g).val.1 = (κ h).val.1 ∧ (κ g).val.2.1 = (κ h).val.2.1
    · rw [if_pos hc, if_pos (hiff.mpr hc)]
      rfl
    · rw [if_neg hc, if_neg (fun h' => hc (hiff.mp h'))]
  rw [hfourier, hblock]
  exact Ising2DLambda.NecSuf.KacWard.transition_fourier_intertwining_necSuf
    κ' directionNumber ψ small (kacWardTransitionMatrix L z s) hsupport haction

end Ising2DLambda.KacWard
