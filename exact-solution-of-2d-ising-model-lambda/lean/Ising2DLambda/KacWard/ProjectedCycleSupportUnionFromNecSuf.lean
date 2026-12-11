/-
具体版が必要十分版の特殊化として得られることの導出。

活動点の部分型の上で、短い相手・長い相手を具体の対合に、二歩置換・後続置換・軌道・成分・最小元・第一色・
一周期の長さを具体の定義に、台を向き付き辺の第一成分に、補辺を `taggedComplementEdges` にとって必要十分版を適用する。
-/
import Ising2DLambda.KacWard.ProjectedCycleSupportUnion
import Ising2DLambda.NecSuf.KacWard.ProjectedCycleSupportUnion

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
open Ising2DLambda.PartitionPolynomial
attribute [local instance] Classical.propDecidable

/-- `claim_projected_cycle_support_union` を必要十分版から導く。 -/
theorem projectedCycleSupportUnion_eq_complement_from_necSuf {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0) :
    projectedCycleSupportUnion D t = ↑(taggedComplementEdges D t) := by
  classical
  let A := concreteTaggedActiveVertices D t
  let τ := concreteShortInvolution D t
  let υ := concreteLongInvolution D t
  let σ := matchingPairPermutation τ υ
  let step := matchingPairStep τ υ
  let μ := matchingPairComponentMinimum τ υ
  have hυp (j : {a : OrientedEdge L // a ∈ A}) : (υ.val j).val.1 = j.val.1 := by
    change (perfectMatchingMate
      (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
        PerfectMatching (OrientedEdge L)) j.val).1 = j.val.1
    rw [referenceLongMate_eq_reversal]
    rfl
  exact Ising2DLambda.NecSuf.KacWard.projectedCycleSupportUnion_necSuf
    (⇑σ) (⇑step) τ.val υ.val μ (finitePermutationOrbit step)
    (concreteAlternatingComponent D t)
    (fun i => finitePermutationMinimalPeriod σ (μ i)) (matchingPairColor τ υ)
    (fun j => j.val.1) (fun j => (reversal j.val).1) ↑(taggedComplementEdges D t)
    (fun x => ⟨0, Or.inl rfl⟩)
    (fun y z hz => (finitePermutationOrbit_invariant step y z).2 hz)
    (fun z => rfl)
    (fun i x => Iff.rfl)
    (fun x => Iff.rfl)
    (matchingPairComponentMinimum_mem τ υ)
    (fun i x hx => matchingPairComponentMinimum_basepoint τ υ i x hx)
    (matchingPairSuccessor_color τ υ)
    (by
      intro i x
      obtain ⟨-, hbij, horbit, -, -, -⟩ := taggedActive_alternatingCycle D t i
      change x ∈ matchingPairComponent τ υ i ↔ _
      rw [← horbit]
      constructor
      · intro hx
        obtain ⟨r, hr⟩ := hbij.2 ⟨x, hx⟩
        exact ⟨r.val, r.isLt, congrArg Subtype.val hr⟩
      · rintro ⟨r, -, rfl⟩
        exact ⟨r, Or.inl rfl⟩)
    (fun i => (taggedActive_alternatingCycle D t i).1)
    τ.property.2
    (matchingPairSecondColor_alternates τ υ)
    (taggedActive_cycleCover D t).1
    (fun x => rfl)
    hυp
    (by
      intro j
      have hj : j.val ∈ taggedActiveByLabels D t := by
        rw [taggedActiveByLabels_eq_concreteTaggedActiveVertices]
        exact j.property
      exact (taggedComplement_iff_active_concrete z s D t ht hterm j.val).2 hj)
    (by
      intro e he
      let a : OrientedEdge L := (e, false)
      have ha : a ∈ A := by
        dsimp [A]
        rw [← taggedActiveByLabels_eq_concreteTaggedActiveVertices D t]
        exact (taggedComplement_iff_active_concrete z s D t ht hterm a).1
          (by simpa [a] using he)
      exact ⟨⟨a, ha⟩, rfl⟩)

end Ising2DLambda.KacWard
