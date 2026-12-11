/-
具体版 `taggedMatchingTerm_cycleWalk` を必要十分版の特殊化として得る。
寄与の読み分けは R = Qbar[x]、J は辞書式順序の向き付き辺、ℓ・𝔰 は長い標識・短い標識の寄与、
cs は実際の交互閉路の点列の列、P は共通対の列とし、前提は具体版の補題で満たす。
閉歩道の辺による読み・閉路の対の相手・閉路の対の短い標識・共通対の長い標識は、A = 活動点、
σ = 交互閉路の後続写像、first = 第一色、π = 包含、K = 向き付き辺、m_D = D の相手、m₀ = 𝒟₀ の相手、ι = 反転、
μ = 閉路の最小元として必要十分版を適用し、それぞれ `…_from_necSuf` の名で具体版の補題と同じ主張を得る
（TaggedMatchingCycleWeight の導出もこれらを使う）。
-/
import Ising2DLambda.KacWard.TaggedCyclePairWalk
import Ising2DLambda.KacWard.TaggedSymmetricDifferenceActiveVerticesFromNecSuf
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

section Steps

variable {L : ℕ} (D : PerfectMatching (OrientedEdge L)) (t : Finset (OrientedEdge L × OrientedEdge L))

/-- 後続写像の一歩の値: 第一色なら D の相手、第二色なら 𝒟₀ の相手（def_matching_pair_successor）。 -/
theorem taggedSuccessor_val (a : TaggedActive D t) :
    ((concreteAlternatingSuccessor D t) a).1 =
      if a ∈ matchingPairColor (concreteShortInvolution D t) (concreteLongInvolution D t) then
        perfectMatchingMate D a.1
      else perfectMatchingMate (referenceLongMatching L) a.1 := by
  have h := iterate_succ_val D t a 0
  simp only [finiteMapIterate, zero_add, Function.iterate_one, Function.iterate_zero, id] at h
  exact h

/-- 閉路の点列を σ^[s](μ_Y) の列として、周期 2k で読む。 -/
theorem taggedCyclePoints_iterate (i : TaggedActive D t) :
    let m := matchingPairComponentMinimum (concreteShortInvolution D t)
      (concreteLongInvolution D t) i
    taggedCyclePoints D t m =
        (List.range (2 * taggedCycleLength D t m)).map
          (fun s => Subtype.val ((concreteAlternatingSuccessor D t)^[s] m)) ∧
      (concreteAlternatingSuccessor D t)^[2 * taggedCycleLength D t m] m = m := by
  intro m
  obtain ⟨_, ⟨k, hk⟩, hper⟩ := taggedCycle_period D t m
  have hk2 : finitePermutationMinimalPeriod (concreteAlternatingSuccessor D t) m =
      2 * taggedCycleLength D t m := by
    unfold taggedCycleLength
    omega
  refine ⟨?_, ?_⟩
  · unfold taggedCyclePoints
    rw [hk2]
    rfl
  · rw [← hk2]
    exact hper

/-- `taggedCycle_pair_mate` を必要十分版 `cycle_pair_mate_necSuf` の適用で得る。 -/
theorem taggedCycle_pair_mate_from_necSuf (c : List (OrientedEdge L))
    (hc : c ∈ taggedCycleWords D t)
    (p : OrientedEdge L × OrientedEdge L) (hp : p ∈ consecutivePairs c) :
    p.1 ∈ concreteTaggedActiveVertices D t ∧ p.2 = perfectMatchingMate D p.1 := by
  obtain ⟨m, hm, rfl⟩ := List.mem_map.mp hc
  obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp ((Finset.mem_sort _).mp hm)
  have hpts := (taggedCyclePoints_iterate D t i).1
  rw [hpts, consecutivePairs_eq_pairChunks_map_range] at hp
  obtain ⟨⟨a, ha⟩, hmate⟩ := NecSuf.KacWard.cycle_pair_mate_necSuf (concreteAlternatingSuccessor D t)
    (fun a => a ∈ matchingPairColor (concreteShortInvolution D t) (concreteLongInvolution D t))
    Subtype.val (perfectMatchingMate D) _ (cycleMinimum_self_and_color D t i).2
    (fun a => matchingPairSuccessor_color _ _ a)
    (fun a ha => by rw [taggedSuccessor_val, if_pos ha]) _ p hp
  exact ⟨ha ▸ a.2, hmate⟩

/-- claim_ascending_mate_pair_short_iff_active を必要十分版 `ascending_mate_pair_short_iff_active_necSuf` の
適用で得る（活動点の同値は claim_tagged_symmetric_difference_active_vertices の導出から）。 -/
theorem ascendingMatePair_mem_iff_active_from_necSuf (z : Qbar) (s : SpinStructure)
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (e : OrientedEdge L) :
    ascendingPair (e, perfectMatchingMate D e) ∈ t ↔ e ∈ concreteTaggedActiveVertices D t :=
  NecSuf.KacWard.ascending_mate_pair_short_iff_active_necSuf D.val (perfectMatchingMate D)
    (perfectMatchingMate_ne D) (fun e => (perfectMatchingMate_spec D e).2)
    (matchingOrientedPairs D : Set (OrientedEdge L × OrientedEdge L))
    (fun p => by simp [matchingOrientedPairs])
    t (shortUnderlyingPairs t) (fun p hp => shortUnderlyingPairs_iff D t ht p hp)
    (fun e => e ∈ concreteTaggedActiveVertices D t)
    (fun e => taggedDifference_active_iff_short_from_necSuf z s D t hterm e) e

/-- `taggedCycle_pairs_short` を必要十分版 `cycle_pairs_short_necSuf` の適用で得る。 -/
theorem taggedCycle_pairs_short_from_necSuf (z : Qbar) (s : SpinStructure)
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (c : List (OrientedEdge L)) (hc : c ∈ taggedCycleWords D t)
    (p : OrientedEdge L × OrientedEdge L) (hp : p ∈ consecutivePairs c) :
    ascendingPair p ∈ t := by
  obtain ⟨hact, hmate⟩ := taggedCycle_pair_mate_from_necSuf D t c hc p hp
  exact NecSuf.KacWard.cycle_pairs_short_necSuf (perfectMatchingMate D)
    (fun e => e ∈ concreteTaggedActiveVertices D t) t
    (ascendingMatePair_mem_iff_active_from_necSuf D t z s ht hterm) p hact hmate

/-- `taggedCommonPairs_long` を必要十分版 `common_pairs_long_necSuf` の適用で得る。 -/
theorem taggedCommonPairs_long_from_necSuf (z : Qbar) (s : SpinStructure)
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (p : OrientedEdge L × OrientedEdge L) (hp : p ∈ taggedCommonPairs D t) :
    ascendingPair p ∉ t ∧ p.2 = reversal p.1 :=
  NecSuf.KacWard.common_pairs_long_necSuf (perfectMatchingMate D)
    (perfectMatchingMate (referenceLongMatching L)) reversal
    (fun e => e ∈ concreteTaggedActiveVertices D t) t
    (ascendingMatePair_mem_iff_active_from_necSuf D t z s ht hterm)
    (fun e he => (inactive_mate_eq_reference D t e he).1) referenceLongMate_eq_reversal
    _ (fun _ he => (Finset.mem_filter.mp ((Finset.mem_sort _).mp he)).2.1) p hp

/-- `taggedCycle_pairs_walk` を必要十分版 `cycle_pairs_walk_necSuf` の適用で得る。 -/
theorem taggedCycle_pairs_walk_from_necSuf (i : TaggedActive D t) :
    let m := matchingPairComponentMinimum (concreteShortInvolution D t)
      (concreteLongInvolution D t) i
    consecutivePairs (taggedCyclePoints D t m) =
        (List.range (taggedCycleLength D t m)).map
          (fun r => (reversal (taggedCycleWalk D t m r), taggedCycleWalk D t m (r + 1))) ∧
      taggedCycleWalk D t m (taggedCycleLength D t m) = taggedCycleWalk D t m 0 := by
  intro m
  obtain ⟨hpts, hret⟩ := taggedCyclePoints_iterate D t i
  have h := NecSuf.KacWard.cycle_pairs_walk_necSuf (concreteAlternatingSuccessor D t)
    (fun a => a ∈ matchingPairColor (concreteShortInvolution D t) (concreteLongInvolution D t))
    Subtype.val (perfectMatchingMate (referenceLongMatching L)) reversal m
    (cycleMinimum_self_and_color D t i).2
    (fun a => matchingPairSuccessor_color _ _ a)
    (fun a ha => by rw [taggedSuccessor_val, if_neg ha])
    referenceLongMate_eq_reversal reversal_involutive (taggedCycleLength D t m) hret
  refine ⟨?_, h.2⟩
  rw [hpts, consecutivePairs_eq_pairChunks_map_range, h.1]
  rfl

end Steps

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
    obtain ⟨_, hmate⟩ := taggedCycle_pair_mate_from_necSuf D t c hc p hp
    rw [hmate]
    exact (perfectMatchingMate_spec D p.1).2
  have hD' : ∀ c ∈ taggedCycleWords D t, ∀ p ∈ NecSuf.KacWard.pairChunks c,
      ({p.1, p.2} : Set (OrientedEdge L)) ∈ D.val := by
    simpa only [pairChunks_eq_consecutivePairs] using hD
  have hshort' : ∀ c ∈ taggedCycleWords D t, ∀ p ∈ NecSuf.KacWard.pairChunks c,
      NecSuf.KacWard.ascendingPairOf p ∈ t := by
    simpa only [pairChunks_eq_consecutivePairs, NecSuf.KacWard.ascendingPairOf,
      ascendingPair] using taggedCycle_pairs_short_from_necSuf D t z s ht hterm
  have hlong' : ∀ p ∈ taggedCommonPairs D t,
      NecSuf.KacWard.ascendingPairOf p ∉ t := by
    simpa only [NecSuf.KacWard.ascendingPairOf, ascendingPair] using
      (fun p hp => (taggedCommonPairs_long_from_necSuf D t z s ht hterm p hp).1)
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
    simp only [Function.comp]
    rw [pairChunks_eq_consecutivePairs,
      (taggedCycle_pairs_walk_from_necSuf D t i).1, List.map_map]
    rfl

end Ising2DLambda.KacWard
