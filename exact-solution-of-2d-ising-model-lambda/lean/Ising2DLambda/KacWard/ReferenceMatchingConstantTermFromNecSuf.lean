/-
「基準マッチングの符号と長い寄与は一である」の具体版が必要十分版の特殊化として得られることの記録。
昇順対と端点列の段は E = 辺・順序 = orientedEdgeLinearOrder・ι = 反転、
符号の段は J = 向き付き辺、重みと長い寄与の段は K = Qbar・R = Qbar[x]・C = 定数多項式・
p = 方向の指数・q = ねじれの指数と取る。
-/
import Ising2DLambda.KacWard.ReferenceMatchingConstantTerm
import Ising2DLambda.NecSuf.KacWard.ReferenceMatchingConstantTerm

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.AlgebraicEigenvalue Ising2DLambda.PartitionPolynomial

/-- 𝒟₀ の昇順対を、必要十分版の昇順対の段で求める。 -/
theorem referenceLongMatching_orientedPairs_from_necSuf (L : ℕ) :
    matchingOrientedPairs (referenceLongMatching L) = univ.image referenceLongPair := by
  classical
  ext p
  have h := Ising2DLambda.NecSuf.KacWard.reference_oriented_pairs_necSuf
    (fun e f : Edge L => e.val < f.val) (fun x y : OrientedEdge L => x < y)
    (fun x y => orientedEdge_lt_iff L x y) (fun _ => lt_irrefl _) reversal (fun _ => rfl) p
  simp only [matchingOrientedPairs, mem_filter, mem_univ, true_and, mem_image]
  exact h

/-- 𝒟₀ の符号を、端点列の段と符号の段で求める。 -/
theorem referenceLongMatching_sign_from_necSuf (L : ℕ) :
    perfectMatchingSign (referenceLongMatching L) = 1 := by
  classical
  have hc := matchingEnumeration_complete _ _ (referenceLongEnumeration_spec L)
  have hword : matchingPairWord (referenceLongEnumeration L) =
      (List.finRange (2 * L ^ 2)).flatMap
        (fun e => [((e, false) : Edge L × Bool), (e, true)]) := by
    simp only [matchingPairWord, referenceLongEnumeration, List.flatMap_map, referenceLongPair]
    rfl
  have hs : (matchingPairWord (referenceLongEnumeration L)).SortedLT := by
    rw [hword, List.sortedLT_iff_pairwise]
    exact Ising2DLambda.NecSuf.KacWard.reference_pair_word_sortedLT_necSuf
      (fun e f : Edge L => e.val < f.val) (fun x y : OrientedEdge L => x < y)
      (fun x y => orientedEdge_lt_iff L x y) _ (List.sortedLT_finRange _).pairwise
  have hperm : matchingWordPermutation (matchingPairWord (referenceLongEnumeration L)) hc =
      Ising2DLambda.NecSuf.AlgebraicEigenvalue.completeWordPermutation
        (matchingBaseWord (OrientedEdge L)) (matchingPairWord (referenceLongEnumeration L))
        matchingBaseWord_complete hc := by
    ext x
    obtain ⟨k, hk⟩ := List.mem_iff_get.mp (matchingBaseWord_complete.2 x)
    rw [← hk, matchingWordPermutation_apply_get]
    simp [Ising2DLambda.NecSuf.AlgebraicEigenvalue.completeWordPermutation,
      List.Nodup.getEquivOfForallMemList, finCongr, matchingBaseWord_complete.1]
  calc
    perfectMatchingSign (referenceLongMatching L) =
        matchingWordSign (matchingPairWord (referenceLongEnumeration L)) :=
      (perfectMatchingSign_enumeration_independent _ _ (referenceLongEnumeration_spec L)).symm
    _ = Ising2DLambda.NecSuf.AlgebraicEigenvalue.sign (fun x y : OrientedEdge L => x < y)
          (matchingWordPermutation (matchingPairWord (referenceLongEnumeration L)) hc) :=
      matchingWordSign_eq _ _
    _ = Ising2DLambda.NecSuf.AlgebraicEigenvalue.sign (fun x y : OrientedEdge L => x < y)
          (Ising2DLambda.NecSuf.AlgebraicEigenvalue.completeWordPermutation
            (matchingBaseWord (OrientedEdge L)) (matchingPairWord (referenceLongEnumeration L))
            matchingBaseWord_complete hc) := by rw [hperm]
    _ = 1 := Ising2DLambda.NecSuf.KacWard.reference_word_sign_necSuf _ hs hc
      matchingBaseWord_complete

/-- 方向の指数は反転した向きで二だけ小さい（本文の方向代表の二つの場合）。 -/
private theorem referenceLong_directionGaugeExponent {L : ℕ} (e : Edge L) :
    directionGaugeExponent ((e, true) : OrientedEdge L) =
      directionGaugeExponent ((e, false) : OrientedEdge L) - 2 := by
  simp only [directionGaugeExponent, directionStandardRepresentative_referenceLong]
  ring

theorem referenceLong_gaugePairWeight_from_necSuf {L : ℕ} (z : Qbar) (hz : z ^ (4 : ℕ) = -1)
    (s : SpinStructure) (e : Edge L) :
    gaugePairWeight z s ((e, false) : OrientedEdge L) ((e, true) : OrientedEdge L) = 1 :=
  Ising2DLambda.NecSuf.KacWard.reference_pair_weight_necSuf z
    (diagonalGauge_root_ne_zero z hz) directionGaugeExponent (twistGaugeExponent s)
    ((e, false) : OrientedEdge L) ((e, true) : OrientedEdge L) rfl
    (referenceLong_directionGaugeExponent e)

theorem referenceLong_longContribution_from_necSuf {L : ℕ} (z : Qbar)
    (hz : z ^ (4 : ℕ) = -1) (s : SpinStructure) (e : Edge L) :
    gaugedLongContribution z s (referenceLongPair e) = 1 :=
  Ising2DLambda.NecSuf.KacWard.reference_long_contribution_necSuf (Polynomial.C : Qbar →+* _)
    z (diagonalGauge_root_ne_zero z hz) directionGaugeExponent (twistGaugeExponent s)
    ((e, false) : OrientedEdge L) ((e, true) : OrientedEdge L) rfl
    (referenceLong_directionGaugeExponent e) _
    (rfl : (referenceLongPair e).2 = reversal (referenceLongPair e).1)

end Ising2DLambda.KacWard
