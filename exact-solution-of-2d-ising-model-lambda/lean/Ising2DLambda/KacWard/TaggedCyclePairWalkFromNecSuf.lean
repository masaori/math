/-
具体版 `taggedMatchingTerm_cycleWalk` を必要十分版の特殊化として得る。
寄与の読み分けは R = Qbar[x]、J は辞書式順序の向き付き辺、ℓ・𝔰 は長い標識・短い標識の寄与、
cs は実際の交互閉路の点列の列、P は共通対の列とし、前提は具体版の補題で満たす。
閉歩道の辺による読みは A = 活動点、σ = 交互閉路の後続写像、first = 第一色、π = 包含、
K = 向き付き辺、m₀ = 𝒟₀ の相手、ι = 反転、μ = 閉路の最小元とする。
-/
import Ising2DLambda.KacWard.TaggedCyclePairWalk
import Ising2DLambda.NecSuf.KacWard.TaggedCyclePairWalk

namespace Ising2DLambda.KacWard

private theorem pairChunks_eq_consecutivePairs {K : Type*} :
    ∀ c : List K, NecSuf.KacWard.pairChunks c = consecutivePairs c
  | [] => rfl
  | [_] => rfl
  | _ :: _ :: rest => congrArg _ (pairChunks_eq_consecutivePairs rest)

private theorem consecutivePairs_eq_pairChunks_map_range {K : Type*} (k : ℕ) (f : ℕ → K) :
    consecutivePairs ((List.range (2 * k)).map f) =
      NecSuf.KacWard.pairChunks ((List.range (2 * k)).map f) := by
  rw [consecutivePairs_map_range, NecSuf.KacWard.pairChunks_map_range]

open Ising2DLambda.AlgebraicEigenvalue
attribute [local instance] Classical.propDecidable

theorem taggedMatchingTerm_cycleWalk_from_necSuf {L : ℕ} (z : Qbar) (hz : z ^ (4 : ℕ) = -1)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0) :
    (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p) =
      qbarConst ((((taggedOrientationList D t).map pairOrientation).prod : ℤ) : Qbar) *
        ((((taggedCycleMinima D t).sort (· ≤ ·)).map (fun m =>
            ((List.range (taggedCycleLength D t m)).map (fun r =>
              gaugedShortContribution z s
                (reversal (taggedCycleWalk D t m r), taggedCycleWalk D t m (r + 1)))).prod)).prod *
          ((taggedCommonPairs D t).map (gaugedLongContribution z s)).prod) := by
  have hev : ∀ c ∈ taggedCycleWords D t, Even c.length := by
    intro c hc
    obtain ⟨m, _, rfl⟩ := List.mem_map.mp hc
    exact (taggedCyclePoints_even D t m).2
  have hD : ∀ c ∈ taggedCycleWords D t, ∀ p ∈ consecutivePairs c,
      ({p.1, p.2} : Set (OrientedEdge L)) ∈ D.val := by
    intro c hc p hp
    obtain ⟨_, hmate⟩ := taggedCycle_pair_mate D t c hc p hp
    rw [hmate]
    exact (perfectMatchingMate_spec D p.1).2
  have hD' : ∀ c ∈ taggedCycleWords D t, ∀ p ∈ NecSuf.KacWard.pairChunks c,
      ({p.1, p.2} : Set (OrientedEdge L)) ∈ D.val := by
    simpa only [pairChunks_eq_consecutivePairs] using hD
  have hshort' : ∀ c ∈ taggedCycleWords D t, ∀ p ∈ NecSuf.KacWard.pairChunks c,
      NecSuf.KacWard.ascendingPairOf p ∈ t := by
    simpa only [pairChunks_eq_consecutivePairs, NecSuf.KacWard.ascendingPairOf,
      ascendingPair] using taggedCycle_pairs_short D t z s ht hterm
  have hlong' : ∀ p ∈ taggedCommonPairs D t,
      NecSuf.KacWard.ascendingPairOf p ∉ t := by
    simpa only [NecSuf.KacWard.ascendingPairOf, ascendingPair] using
      (fun p hp => (taggedCommonPairs_long D t z s ht hterm p hp).1)
  have hpairs : matchingOrientedPairs D =
      NecSuf.AlgebraicEigenvalue.orientedMatchingPairs D := rfl
  rw [hpairs]
  rw [NecSuf.KacWard.tagged_cycle_term_split_necSuf (Polynomial.C : Qbar →+* _)
    Polynomial.X
    (fun p => if p.2 = reversal p.1 then gaugePairWeight z s p.1 p.2 else 0)
    (fun p => if orientedSource p.2 = orientedSource p.1 ∧ p.2 ≠ p.1 then
      gaugePairWeight z s p.1 p.2 * ((twistSign s p.2 : Qbar) * rotationPhase z (reversal p.1) p.2)
      else 0)
    (fun p => gaugeLongCoefficient_skew z hz s p.2 p.1)
    (fun p => gaugeShortCoefficient_skew z hz s p.2 p.1)
    (gaugedLongContribution z s) (gaugedShortContribution z s) (fun _ => rfl) (fun _ => rfl) D t ht (taggedCycleWords D t) (taggedCommonPairs D t)
    hev (taggedCycleWords_complete D t) hD' (fun p hp => (taggedCommonPairs_spec D t p hp).2.1)
    hshort' hlong']
  refine congrArg₂ (· * ·) ?_ ?_
  · rw [qbarConst, Polynomial.C_eq_intCast, Int.cast_list_prod, List.map_map]
    have hcs : (taggedCycleWords D t).map NecSuf.KacWard.pairChunks =
        (taggedCycleWords D t).map consecutivePairs := by
      apply List.map_congr_left
      intro c _
      exact pairChunks_eq_consecutivePairs c
    rw [hcs]
    unfold taggedOrientationList
    refine congrArg List.prod ?_
    apply List.map_congr_left
    intro p _
    simp only [Function.comp, NecSuf.KacWard.pairOrientationIn, pairOrientation]
    split_ifs <;> simp
  · refine congrArg (· * _) ?_
    unfold taggedCycleWords
    rw [List.map_map]
    apply congrArg List.prod
    apply List.map_congr_left
    intro m hm
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp ((Finset.mem_sort _).mp hm)
    set m := matchingPairComponentMinimum (concreteShortInvolution D t)
      (concreteLongInvolution D t) i
    obtain ⟨k, hk⟩ := (taggedCycle_period D t m).2.1
    have hk2 : finitePermutationMinimalPeriod (concreteAlternatingSuccessor D t) m = 2 * k := by
      omega
    have hlen : taggedCycleLength D t m = k := by
      unfold taggedCycleLength
      omega
    have hcolor := (cycleMinimum_self_and_color D t i).2
    simp only [Function.comp]
    unfold taggedCyclePoints
    rw [hk2, show ((List.range (2 * k)).map fun r =>
        (finiteMapIterate (concreteAlternatingSuccessor D t) r m).1) =
        (List.range (2 * k)).map fun r => Subtype.val ((concreteAlternatingSuccessor D t)^[r] m)
        from rfl,
      NecSuf.KacWard.cycle_pairs_walk_necSuf (concreteAlternatingSuccessor D t)
        (fun a => a ∈ matchingPairColor (concreteShortInvolution D t) (concreteLongInvolution D t))
        Subtype.val
        (perfectMatchingMate (referenceLongMatching L)) reversal m hcolor
        (fun a => matchingPairSuccessor_color _ _ a)
        (fun a ha => by
          have h := iterate_succ_val D t a 0
          simp only [finiteMapIterate, zero_add, Function.iterate_one, Function.iterate_zero, id] at h
          rw [h, if_neg ha])
        referenceLongMate_eq_reversal reversal_involutive k, hlen, List.map_map]
    rfl

end Ising2DLambda.KacWard
