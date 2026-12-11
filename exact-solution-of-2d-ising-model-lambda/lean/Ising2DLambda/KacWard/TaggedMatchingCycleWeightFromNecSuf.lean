/-
具体版 `taggedMatchingTerm_cycleWeight` を必要十分版の特殊化として得る。
閉路ごとの比は K = 向き付き辺、R = Qbar[x]、ι = 反転、g = 対角変換の重みの定数多項式、
η = 長い対の向きの符号、S = 短い標識の寄与、h = ねじれ符号と回転位相の積の定数多項式とし、
比の仮定は対角変換因子の比（claim_alternating_cycle_gauge_ratio の導出）、長い対の仮定は
`long_pair_weight_orientation_necSuf`、短い寄与が零でないことは `short_contribution_ne_zero_of_ascending_necSuf`
で満たす。α₀(Y) の閉歩道による読みは `cycle_reference_orientation_walk_necSuf`、α² = 1 は
`pair_orientation_prod_sq_necSuf`、閉路の対・共通対の読みは TaggedCyclePairWalk の導出の `…_from_necSuf` で得る。
符号の整理と組み立ては R = Qbar[x]、l = 交互閉路の最小元の列とする。
-/
import Ising2DLambda.KacWard.TaggedMatchingCycleWeight
import Ising2DLambda.KacWard.TaggedCyclePairWalkFromNecSuf
import Ising2DLambda.KacWard.TaggedAlternatingCycleMatchingSignFromNecSuf
import Ising2DLambda.KacWard.ReferenceMatchingConstantTermFromNecSuf
import Ising2DLambda.KacWard.AlternatingCycleGaugeRatioFromNecSuf
import Ising2DLambda.KacWard.PairChunksFromNecSuf
import Ising2DLambda.NecSuf.KacWard.TaggedMatchingCycleWeight

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
attribute [local instance] Classical.propDecidable

/-- 昇順へ直す符号 η の ℤ の値の積を Qbar[x] へ送ったものは、必要十分版の Qbar[x] 値の η の積である。 -/
private theorem pairOrientation_list_cast {L : ℕ} (l : List (OrientedEdge L × OrientedEdge L)) :
    (((l.map pairOrientation).prod : ℤ) : Polynomial Qbar) =
      (l.map (NecSuf.KacWard.pairOrientationIn (Polynomial Qbar))).prod := by
  rw [Int.cast_list_prod, List.map_map]
  apply congrArg List.prod
  apply List.map_congr_left
  intro p _
  simp only [Function.comp, pairOrientation, NecSuf.KacWard.pairOrientationIn]
  split_ifs <;> simp

/-- 本文の「長い対の重みは昇順へ直す符号で書ける」を `long_pair_weight_orientation_necSuf` の適用で得る。 -/
theorem gaugePairWeight_reversal_orientation_from_necSuf {L : ℕ} (z : Qbar) (hz : z ^ (4 : ℕ) = -1)
    (s : SpinStructure) (e : OrientedEdge L) :
    gaugePairWeight z s e (reversal e) = ((pairOrientation (e, reversal e) : ℤ) : Qbar) :=
  NecSuf.KacWard.long_pair_weight_orientation_necSuf (fun x y : OrientedEdge L => x < y)
    (fun d => (orientedEdge_lt_iff L _ _).mpr (Or.inr ⟨rfl, Bool.false_lt_true⟩))
    (fun d h => by
      rcases (orientedEdge_lt_iff L _ _).mp h with h | ⟨_, h⟩
      · exact lt_irrefl _ h
      · exact absurd h (by simp))
    reversal (fun _ => rfl) (gaugePairWeight z s)
    (fun p : OrientedEdge L × OrientedEdge L => ((pairOrientation p : ℤ) : Qbar))
    (fun (p : OrientedEdge L × OrientedEdge L) hp => by
      simp only [pairOrientation, if_pos hp, Int.cast_one])
    (fun (p : OrientedEdge L × OrientedEdge L) hp => by
      simp only [pairOrientation, if_neg hp, Int.cast_neg, Int.cast_one])
    (referenceLong_gaugePairWeight_from_necSuf z hz s) (gaugeLongCoefficient_skew z hz s) e

/-- α₀(Y) を閉歩道の長い対で読む段を `cycle_reference_orientation_walk_necSuf` の適用で得る。 -/
theorem cycleReferenceOrientation_walk_from_necSuf {L : ℕ} (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) (i : TaggedActive D t) :
    let m := matchingPairComponentMinimum (concreteShortInvolution D t)
      (concreteLongInvolution D t) i
    cycleReferenceOrientation (taggedCyclePoints D t m) =
      ∏ r ∈ Finset.range (taggedCycleLength D t m),
        pairOrientation (taggedCycleWalk D t m r, reversal (taggedCycleWalk D t m r)) := by
  intro m
  obtain ⟨hpts, hret⟩ := taggedCyclePoints_iterate D t i
  have hpos : 0 < 2 * taggedCycleLength D t m := by
    have := taggedCycleLength_pos D t m
    omega
  have h := NecSuf.KacWard.cycle_reference_orientation_walk_necSuf (concreteAlternatingSuccessor D t)
    (fun a => a ∈ matchingPairColor (concreteShortInvolution D t) (concreteLongInvolution D t))
    Subtype.val (perfectMatchingMate (referenceLongMatching L)) reversal m
    (cycleMinimum_self_and_color D t i).2
    (fun a => matchingPairSuccessor_color _ _ a)
    (fun a ha => by rw [taggedSuccessor_val, if_neg ha])
    referenceLongMate_eq_reversal reversal_involutive pairOrientation
    (fun x => by unfold pairOrientation; split_ifs <;> decide)
    (taggedCycleLength D t m) hpos hret
  unfold cycleReferenceOrientation
  rw [hpts, ← pairChunks_eq_consecutivePairs, h]
  rfl

theorem taggedMatchingTerm_cycleWeight_from_necSuf {L : ℕ} (z : Qbar) (hz : z ^ (4 : ℕ) = -1)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L)) (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0) :
    matchingSignPolynomial D *
        ((-1 : Polynomial Qbar) ^ t.card *
          (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
          (∏ p ∈ t, gaugedShortContribution z s p)) =
      (((taggedCycleMinima D t).sort (· ≤ ·)).map (fun m =>
        -(Polynomial.X ^ taggedCycleLength D t m) *
          qbarConst (∏ r ∈ Finset.range (taggedCycleLength D t m),
            (twistSign s (taggedCycleWalk D t m (r + 1)) : Qbar) *
              rotationPhase z (taggedCycleWalk D t m r) (taggedCycleWalk D t m (r + 1))))).prod := by
  have hcast : ∀ a : ℤ, qbarConst ((a : ℤ) : Qbar) = ((a : ℤ) : Polynomial Qbar) := fun a =>
    Polynomial.C_eq_intCast a
  have hmin : ∀ m ∈ (taggedCycleMinima D t).sort (· ≤ ·), ∃ i,
      matchingPairComponentMinimum (concreteShortInvolution D t) (concreteLongInvolution D t) i = m := by
    intro m hm
    obtain ⟨i, _, hi⟩ := Finset.mem_image.mp ((Finset.mem_sort _).mp hm)
    exact ⟨i, hi⟩
  let Y : TaggedActive D t → Polynomial Qbar := fun m =>
    Polynomial.X ^ taggedCycleLength D t m * qbarConst (taggedCyclePhase z s D t m)
  let P : TaggedActive D t → Polynomial Qbar := fun m =>
    ((List.range (taggedCycleLength D t m)).map (fun r =>
      gaugedShortContribution z s
        (reversal (taggedCycleWalk D t m r), taggedCycleWalk D t m (r + 1)))).prod
  have hP : ∀ m ∈ (taggedCycleMinima D t).sort (· ≤ ·),
      P m = ((-1) ^ taggedCycleLength D t m *
        ((cycleReferenceOrientation (taggedCyclePoints D t m) : ℤ) : Polynomial Qbar)) * Y m := by
    intro m hm
    have hmw : taggedCyclePoints D t m ∈ taggedCycleWords D t :=
      List.mem_map.mpr ⟨m, (Finset.mem_sort _).mpr ((Finset.mem_sort _).mp hm), rfl⟩
    obtain ⟨i, rfl⟩ := hmin m hm
    have hwalk := taggedCycle_pairs_walk_from_necSuf D t i
    have ha0 := cycleReferenceOrientation_walk_from_necSuf D t i
    simp only at hwalk ha0
    set m0 := matchingPairComponentMinimum (concreteShortInvolution D t)
      (concreteLongInvolution D t) i with hm0
    obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_lt (taggedCycleLength_pos D t m0)
    rw [zero_add] at hn
    have hper := hwalk.2
    rw [hn] at hper
    let w := taggedCycleWalk D t m0
    have hne : ∀ r < n + 1,
        gaugedShortContribution z s (reversal (w r), w (r + 1)) ≠ 0 := by
      intro r hr
      have hp : (reversal (w r), w (r + 1)) ∈ consecutivePairs (taggedCyclePoints D t m0) := by
        rw [hwalk.1]
        exact List.mem_map.mpr ⟨r, List.mem_range.mpr (lt_of_lt_of_eq hr hn.symm), rfl⟩
      have hB : (∏ p ∈ t, gaugedShortContribution z s p) ≠ 0 :=
        right_ne_zero_of_mul (right_ne_zero_of_mul hterm)
      exact NecSuf.KacWard.short_contribution_ne_zero_of_ascending_necSuf
        (gaugedShortContribution z s) (gaugedShortContribution_swap z hz s) _
        (Finset.prod_ne_zero_iff.mp hB _
          (taggedCycle_pairs_short_from_necSuf D t z s ht hterm _ hmw _ hp))
    have hcyc := NecSuf.KacWard.cycle_short_product_necSuf (Polynomial.C : Qbar →+* _)
      Polynomial.X reversal reversal_involutive (fun e f => gaugePairWeight z s e f)
      (fun e f => (twistSign s f : Qbar) * rotationPhase z e f)
      (fun e => ((pairOrientation (e, reversal e) : ℤ) : Qbar))
      (fun p => orientedSource p.2 = orientedSource p.1 ∧ p.2 ≠ p.1)
      (gaugedShortContribution z s)
      (fun p => by unfold gaugedShortContribution qbarConst; congr 2)
      n w hper hne (alternating_cycle_gauge_ratio_from_necSuf z hz s (fun r : Fin (n + 1) => w r.val))
      (gaugePairWeight_reversal_orientation_from_necSuf z hz s)
    simp only [P, Y]
    rw [ha0, hn]
    simp only [w] at hcyc
    rw [hcyc, taggedCyclePhase, hn]
    simp only [qbarConst, map_prod, map_mul, map_pow, map_neg, map_one, map_intCast]
    push_cast
    ring
  have hsplit := taggedMatchingTerm_cycleWalk_from_necSuf z hz s D t ht hterm
  have hev : ∀ c ∈ taggedCycleWords D t, Even c.length := by
    intro c hc
    obtain ⟨m, _, rfl⟩ := List.mem_map.mp hc
    exact (taggedCyclePoints_even D t m).2
  have hD' : ∀ c ∈ taggedCycleWords D t, ∀ p ∈ NecSuf.KacWard.pairChunks c,
      ({p.1, p.2} : Set (OrientedEdge L)) ∈ D.val := by
    intro c hc p hp
    rw [pairChunks_eq_consecutivePairs] at hp
    obtain ⟨_, hmate⟩ := taggedCycle_pair_mate_from_necSuf D t c hc p hp
    rw [hmate]
    exact (perfectMatchingMate_spec D p.1).2
  have hshort' : ∀ c ∈ taggedCycleWords D t, ∀ p ∈ NecSuf.KacWard.pairChunks c,
      NecSuf.KacWard.ascendingPairOf p ∈ t := by
    simpa only [pairChunks_eq_consecutivePairs, NecSuf.KacWard.ascendingPairOf,
      ascendingPair] using taggedCycle_pairs_short_from_necSuf D t z s ht hterm
  have hlong' : ∀ p ∈ taggedCommonPairs D t,
      NecSuf.KacWard.ascendingPairOf p ∉ t := by
    simpa only [NecSuf.KacWard.ascendingPairOf, ascendingPair] using
      (fun p hp => (taggedCommonPairs_long_from_necSuf D t z s ht hterm p hp).1)
  have hcard : (-1 : Polynomial Qbar) ^ t.card =
      (((taggedCycleMinima D t).sort (· ≤ ·)).map
        (fun m => (-1 : Polynomial Qbar) ^ taggedCycleLength D t m)).prod := by
    rw [NecSuf.KacWard.tagged_cycle_card_sign_necSuf D t ht (taggedCycleWords D t)
      (taggedCommonPairs D t) hev (taggedCycleWords_complete D t) hD'
      (fun p hp => (taggedCommonPairs_spec D t p hp).2.1) hshort' hlong']
    unfold taggedCycleWords
    rw [List.map_map]
    apply congrArg List.prod
    apply List.map_congr_left
    intro m hm
    obtain ⟨i, rfl⟩ := hmin m hm
    simp only [Function.comp]
    rw [pairChunks_eq_consecutivePairs, (taggedCycle_pairs_walk_from_necSuf D t i).1, List.length_map,
      List.length_range]
  have hLc : ((taggedCommonPairs D t).map (gaugedLongContribution z s)).prod = 1 :=
    NecSuf.KacWard.common_long_contribution_necSuf
      (fun e f : PartitionPolynomial.Edge L => e.val < f.val)
      (fun x y : OrientedEdge L => x < y) (fun x y => orientedEdge_lt_iff L x y)
      (fun _ => lt_irrefl _) reversal (fun _ => rfl) (gaugedLongContribution z s)
      (fun e => referenceLong_longContribution_from_necSuf z hz s e) (taggedCommonPairs D t)
      (fun p hp => ⟨(taggedCommonPairs_spec D t p hp).1,
        (taggedCommonPairs_long_from_necSuf D t z s ht hterm p hp).2⟩)
  have hsignD := taggedAlternatingCycles_matching_sign_from_necSuf D t
  rw [referenceLongMatching_sign_from_necSuf, mul_one, ← Finset.length_sort (· ≤ ·)] at hsignD
  have hsign' : perfectMatchingSign D = (-1) ^ ((taggedCycleMinima D t).sort (· ≤ ·)).length *
      (((taggedCycleMinima D t).sort (· ≤ ·)).map (fun m =>
        cycleShortOrientation (taggedCyclePoints D t m) *
          cycleReferenceOrientation (taggedCyclePoints D t m))).prod := by
    rw [hsignD]
    unfold taggedCycleWords
    rw [List.map_map]
    rfl
  -- W の η の積は閉路ごとの α_D の積（共通対は昇順なので η = 1）: `pairOrientationIn_cycles`。
  have hAD : qbarConst ((((taggedOrientationList D t).map pairOrientation).prod : ℤ) : Qbar) =
      (((taggedCycleMinima D t).sort (· ≤ ·)).map (fun m =>
        ((cycleShortOrientation (taggedCyclePoints D t m) : ℤ) : Polynomial Qbar))).prod := by
    have hcs : (taggedCycleWords D t).map consecutivePairs =
        (taggedCycleWords D t).map NecSuf.KacWard.pairChunks :=
      List.map_congr_left fun c _ => (pairChunks_eq_consecutivePairs c).symm
    rw [hcast, pairOrientation_list_cast]
    unfold taggedOrientationList
    rw [hcs, NecSuf.KacWard.pairOrientationIn_cycles _ _
      (fun p hp => (taggedCommonPairs_spec D t p hp).1)]
    unfold taggedCycleWords
    rw [List.map_map]
    apply congrArg List.prod
    apply List.map_congr_left
    intro m _
    simp only [Function.comp, cycleShortOrientation]
    rw [pairOrientation_list_cast, pairChunks_eq_consecutivePairs]
  -- α² = 1: `pair_orientation_prod_sq_necSuf`。
  have hsq : ∀ l : List (OrientedEdge L × OrientedEdge L),
      (((l.map pairOrientation).prod : ℤ) : Polynomial Qbar) *
        (((l.map pairOrientation).prod : ℤ) : Polynomial Qbar) = 1 := fun l => by
    rw [pairOrientation_list_cast]
    exact NecSuf.KacWard.pair_orientation_prod_sq_necSuf l
  have hres := NecSuf.KacWard.cycle_term_compose_necSuf ((taggedCycleMinima D t).sort (· ≤ ·))
    ((perfectMatchingSign D : ℤ) : Polynomial Qbar) ((-1 : Polynomial Qbar) ^ t.card)
    (qbarConst ((((taggedOrientationList D t).map pairOrientation).prod : ℤ) : Qbar))
    ((taggedCommonPairs D t).map (gaugedLongContribution z s)).prod
    (matchingSignPolynomial D *
        ((-1 : Polynomial Qbar) ^ t.card *
          (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
          (∏ p ∈ t, gaugedShortContribution z s p)))
    (taggedCycleLength D t)
    (fun m => ((cycleShortOrientation (taggedCyclePoints D t m) : ℤ) : Polynomial Qbar))
    (fun m => ((cycleReferenceOrientation (taggedCyclePoints D t m) : ℤ) : Polynomial Qbar))
    P Y
    (by
      rw [hsign']
      simp only [Int.cast_mul, Int.cast_pow, Int.cast_neg, Int.cast_one, Int.cast_list_prod,
        List.map_map, Function.comp_def])
    (fun m _ => hsq _)
    (fun m _ => hsq _)
    hcard
    hAD
    hP
    hLc
    (by
      rw [mul_assoc ((-1 : Polynomial Qbar) ^ t.card), hsplit, matchingSignPolynomial,
        Polynomial.C_eq_intCast])
  rw [hres]
  apply congrArg List.prod
  apply List.map_congr_left
  intro m _
  simp only [Y, taggedCyclePhase]
  ring

end Ising2DLambda.KacWard
