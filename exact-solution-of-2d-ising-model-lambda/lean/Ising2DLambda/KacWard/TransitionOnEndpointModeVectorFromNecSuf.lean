/-
具体版が必要十分版の特殊化として得られることの導出。

`claim_transition_on_endpoint_mode_vector` を、必要十分版 `transition_on_endpointModeVector_necSuf` に
後続辺の集合 `nonbacktrackingSuccessors`、方向番号、反対向き `δ ↦ δ + 2`、終点の単項式、
ねじれ符号、回転位相と、その方向番号での表 `rotationPhase` の右辺、方向の重み
`directionModeWeight` を代入して得る。後退の除外と選んだ方向の後続辺の一意性は
`successorDirection_selection` と `sourceDirection_bijective`、位相の運搬は
`seamModePhase_allDirections` が与える。
-/
import Ising2DLambda.KacWard.TransitionOnEndpointModeVector
import Ising2DLambda.KacWard.StepTurningFromNecSuf
import Ising2DLambda.NecSuf.KacWard.TransitionOnEndpointModeVector

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

theorem transition_on_endpointModeVector_from_necSuf (L : ℕ) (hL : 1 ≤ L)
    (z : Qbar) (s : SpinStructure) (varpi varsigma : Qbar)
    (hvarpi : varpi ∈ horizontalTwistedModes L s)
    (hvarsigma : varsigma ∈ verticalTwistedModes L s)
    (d : ZMod 4) (e : OrientedEdge L) :
    (kacWardTransitionMatrix L z s).mulVec
      (endpointModeVector L varpi varsigma d) e =
      modeSmallMatrix z varpi varsigma (directionNumber e) d *
        endpointModeVector L varpi varsigma (directionNumber e) e := by
  letI : NeZero L := ⟨by omega⟩
  classical
  let position : OrientedEdge L → Qbar := fun f =>
    varpi ^ (orientedTarget f).2.val * varsigma ^ (orientedTarget f).1.val
  let phaseDirection : ZMod 4 → ZMod 4 → Qbar := fun a b =>
    if b = a then 1 else if b = a + 1 then z else if b = a - 1 then z⁻¹ else 0
  have hselect : ∀ (e : OrientedEdge L) (d : ZMod 4), d ≠ directionNumber e + 2 →
      ∃! f, f ∈ nonbacktrackingSuccessors e ∧ directionNumber f = d := by
    intro e d hd
    obtain ⟨f, ⟨hsource, hdir, hnext⟩, _⟩ := successorDirection_selection e d
    refine ⟨f, ⟨hnext.mpr hd, hdir⟩, ?_⟩
    rintro g ⟨hg, hgd⟩
    have hsrc : orientedSource g = orientedTarget e :=
      (Finset.mem_filter.mp hg).2.1.symm
    exact sourceDirection_bijective.1
      (Prod.ext (hsrc.trans hsource.symm) (hgd.trans hdir.symm))
  have htransport : ∀ e f, f ∈ nonbacktrackingSuccessors e →
      (twistSign s f : Qbar) * position f =
        directionModeWeight varpi varsigma (directionNumber f) * position e := by
    intro e f hf
    have hsrc : orientedSource f = orientedTarget e :=
      (Finset.mem_filter.mp hf).2.1.symm
    have hseam := seamModePhase_allDirections L hL s varpi varsigma hvarpi hvarsigma f
    rw [hsrc] at hseam
    exact hseam
  have hnecSuf := Ising2DLambda.NecSuf.KacWard.transition_on_endpointModeVector_necSuf
    nonbacktrackingSuccessors directionNumber (fun δ => δ + 2) position
    (fun f => (twistSign s f : Qbar)) (rotationPhase z) phaseDirection
    (directionModeWeight varpi varsigma)
    (fun e f hf => directionNumber_successor_ne_add_two e f hf) hselect htransport
    (fun e f _ => rfl) e d
  have hleft : (kacWardTransitionMatrix L z s).mulVec
      (endpointModeVector L varpi varsigma d) e =
      ∑ f : OrientedEdge L,
        (if f ∈ nonbacktrackingSuccessors e then
          (twistSign s f : Qbar) * rotationPhase z e f else 0) *
          (if directionNumber f = d then position f else 0) := rfl
  have hsmall : (if d = directionNumber e + 2 then 0 else
      phaseDirection (directionNumber e) d * directionModeWeight varpi varsigma d) =
      modeSmallMatrix z varpi varsigma (directionNumber e) d := by
    by_cases hback : d = directionNumber e + 2
    · rw [if_pos hback, hback]
      have hneq : ∀ δ : ZMod 4, δ + 2 ≠ δ ∧ δ + 2 ≠ δ + 1 ∧ δ + 2 ≠ δ - 1 := by decide
      obtain ⟨hzero, hone, hthree⟩ := hneq (directionNumber e)
      simp [modeSmallMatrix, hzero, hone, hthree]
    · rw [if_neg hback]
      rfl
  rw [hleft, hnecSuf, hsmall]
  simp [endpointModeVector, position]

end Ising2DLambda.KacWard
