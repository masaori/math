/-
「基準マッチングの符号と長い寄与は一である」（claim_reference_matching_sign_and_long_contribution）の具体版。
実際の基準完全マッチング（referenceLongPairs）、辞書式順序 orientedEdgeLinearOrder、
重み gaugePairWeight と長い寄与 gaugedLongContribution について、本文の証明の段を順に示す。

  本文の段                                                        このファイル
  E_{𝒟₀} = {((e,0),(e,1))}（def_oriented_edges、def_reference_long_pairs、
    claim_reversal_is_involution、def_edge_reversal。(e,0) ≺ (e,1) は辞書式順序）
                                                                  `referenceLongPair_lt`、
                                                                  `referenceLongMatching_orientedPairs`
  対を辺番号順に並べた列は 𝒟₀ の列挙である                         `referenceLongEnumeration_spec`
  端点列は全元を含み（claim_perfect_matching_enumeration_complete）、
    辞書式順序で狭義増加なので、def_perfect_matching_sign の
    昇順の全元列に一致する                                        `referenceLongPairWord_sortedLT`、
                                                                  `referenceLongPairWord_eq_base`
  符号の式鎖 sgn(𝒟₀) = sgn(id)（def_perfect_matching_sign、
    claim_perfect_matching_sign_enumeration_independent）= 1
    （恒等置換の符号）                                            `referenceLongMatching_sign`、
                                                                  `matchingWordPermutation_baseWord`、
                                                                  `sign_identity_eq_one`
  方向代表は横辺で (0,2)、縦辺で (1,3)（def_oriented_edge_direction）
                                                                  `directionStandardRepresentative_referenceLong`
  重みの式鎖（四等号）                                            `referenceLong_gaugePairWeight`
  長い寄与の式鎖（三等号）                                        `referenceLong_longContribution`

必要十分版は呼ばない。住処は有限集合・ℤ・Qbar・Qbar[x] で、ℝ / ℂ は現れない。
-/
import Ising2DLambda.KacWard.TaggedMatchingExpansion
import Ising2DLambda.KacWard.ReferenceLongMatching
import Mathlib.Data.List.Sort

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.AlgebraicEigenvalue Ising2DLambda.PartitionPolynomial
open Ising2DLambda.AlgebraicEigenvalue.IndependentFiniteOrderedSign
  (finiteOrderedSign finiteOrderedInversionCount finiteOrderedPairs)

/-- 本文の基準完全マッチング 𝒟₀ を、完全マッチングの型の元として置く。 -/
def referenceLongMatching (L : ℕ) : PerfectMatching (OrientedEdge L) :=
  ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩

/-- 本文の E_{𝒟₀} の元、辺 e の二向きの昇順対 ((e,0),(e,1))。 -/
def referenceLongPair {L : ℕ} (e : Edge L) : OrientedEdge L × OrientedEdge L :=
  ((e, false), (e, true))

lemma referenceLongPair_injective (L : ℕ) :
    Function.Injective (referenceLongPair (L := L)) := by
  intro e f h
  exact congrArg Prod.fst (congrArg Prod.fst h)

/-- 本文: 辺番号を先に、向きを後に比べる辞書式順序では、各辺の二向きは (e,0) ≺ (e,1) と並ぶ。 -/
lemma referenceLongPair_lt {L : ℕ} (e : Edge L) :
    (referenceLongPair e).1 < (referenceLongPair e).2 :=
  (orientedEdge_lt_iff L _ _).mpr (Or.inr ⟨rfl, Bool.false_lt_true⟩)

/-- 本文の E_{𝒟₀} = {((e,0),(e,1)) | e ∈ E_L}。def_reference_long_pairs により 𝒟₀ の各対は {f, ι(f)} の形で、
    昇順対 (e₁,e₂) は e₁ = ι(f) の場合も claim_reversal_is_involution により e₂ = ι(e₁) である。
    def_edge_reversal の反転は向きだけを替えるので、e₁ ≺ e₂ から e₁ = (e,0)、e₂ = (e,1)。 -/
theorem referenceLongMatching_orientedPairs (L : ℕ) :
    matchingOrientedPairs (referenceLongMatching L) = univ.image referenceLongPair := by
  classical
  ext p
  simp only [matchingOrientedPairs, mem_filter, mem_univ, true_and, mem_image]
  constructor
  · rintro ⟨hlt, f, hf⟩
    have hrev : p.2 = reversal p.1 := by
      rcases Set.pair_eq_pair_iff.mp hf with h | h
      · rw [h.1, h.2]
      · rw [h.1, h.2, reversal_involutive]
    have hdir : p.1.2 = false := by
      rw [hrev] at hlt
      rcases (orientedEdge_lt_iff L _ _).mp hlt with h | h
      · exact absurd h (lt_irrefl _)
      · revert h
        cases p.1.2 <;> simp [reversal]
    refine ⟨p.1.1, ?_⟩
    rcases p with ⟨⟨e, d⟩, q⟩
    simp only at hdir hrev
    subst hdir
    rw [hrev]
    rfl
  · rintro ⟨e, rfl⟩
    exact ⟨referenceLongPair_lt e, (e, false), rfl⟩

/-- 本文の列挙: E_{𝒟₀} の対を辺番号順に並べた列。 -/
def referenceLongEnumeration (L : ℕ) : List (OrientedEdge L × OrientedEdge L) :=
  (List.finRange (2 * L ^ 2)).map referenceLongPair

/-- 本文: この列は 𝒟₀ の列挙である（def_perfect_matching_enumeration）。 -/
theorem referenceLongEnumeration_spec (L : ℕ) :
    IsMatchingEnumeration (referenceLongMatching L) (referenceLongEnumeration L) := by
  refine ⟨(List.nodup_finRange _).map (referenceLongPair_injective L), fun p => ?_⟩
  rw [referenceLongMatching_orientedPairs]
  simp only [referenceLongEnumeration, List.mem_map, mem_image, mem_univ, true_and]
  exact ⟨fun ⟨a, _, h⟩ => ⟨a, h⟩, fun ⟨a, h⟩ => ⟨a, List.mem_finRange a, h⟩⟩

/-- 本文: 列挙の端点列は辞書式順序で狭義増加である。 -/
theorem referenceLongPairWord_sortedLT (L : ℕ) :
    (matchingPairWord (referenceLongEnumeration L)).SortedLT := by
  rw [List.sortedLT_iff_pairwise, matchingPairWord, referenceLongEnumeration,
    List.flatMap_map, List.pairwise_flatMap]
  refine ⟨fun e _ => ?_, ?_⟩
  · simpa using referenceLongPair_lt e
  · refine (List.sortedLT_finRange (2 * L ^ 2)).pairwise.imp ?_
    intro e f hef x hx y hy
    simp only [referenceLongPair, List.mem_cons, List.not_mem_nil, or_false] at hx hy
    refine (orientedEdge_lt_iff L x y).mpr (Or.inl ?_)
    rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> exact hef

/-- 本文: 端点列は claim_perfect_matching_enumeration_complete により全元を含み、狭義増加なので、
    def_perfect_matching_sign の昇順の全元列に一致する。 -/
theorem referenceLongPairWord_eq_base (L : ℕ) :
    matchingPairWord (referenceLongEnumeration L) = matchingBaseWord (OrientedEdge L) := by
  have hc := matchingEnumeration_complete _ _ (referenceLongEnumeration_spec L)
  exact (referenceLongPairWord_sortedLT L).eq_of_mem_iff (Finset.sortedLT_sort univ)
    (fun x => iff_of_true (hc.2 x) (matchingBaseWord_complete.2 x))

/-- 本文の符号の式鎖の一行目の後半: 昇順の全元列が定める置換は恒等置換 id である。 -/
theorem matchingWordPermutation_baseWord {J : Type*} [Fintype J] [LinearOrder J] :
    matchingWordPermutation (matchingBaseWord J) matchingBaseWord_complete = 1 := by
  ext x
  obtain ⟨k, hk⟩ := List.mem_iff_get.mp (matchingBaseWord_complete.2 x)
  rw [← hk, matchingWordPermutation_apply_get]
  rfl

/-- 本文の符号の式鎖の二行目「恒等置換の符号」。恒等置換は昇順の対の順序を入れ替えないので、
    転倒数は零である。 -/
lemma sign_identity_eq_one {J : Type*} [Fintype J] [LinearOrder J] :
    finiteOrderedSign (1 : Equiv.Perm J) = 1 := by
  have hinv : finiteOrderedInversionCount (1 : Equiv.Perm J) = 0 := by
    rw [finiteOrderedInversionCount, Finset.card_eq_zero,
      Finset.filter_eq_empty_iff]
    intro p hp
    have hlt : p.1 < p.2 := by
      simpa [finiteOrderedPairs] using hp
    exact lt_asymm hlt
  rw [finiteOrderedSign, hinv, pow_zero]

/-- 本文の符号の式鎖（二等号）。sgn(𝒟₀) = sgn(id) = 1。一行目（def_perfect_matching_sign と
    claim_perfect_matching_sign_enumeration_independent）を calc の初めの四段で、二行目を最後の段で示す。 -/
theorem referenceLongMatching_sign (L : ℕ) :
    perfectMatchingSign (referenceLongMatching L) = 1 := by
  calc
    perfectMatchingSign (referenceLongMatching L) =
        matchingWordSign (matchingPairWord (referenceLongEnumeration L)) :=
      (perfectMatchingSign_enumeration_independent _ _ (referenceLongEnumeration_spec L)).symm
    _ = matchingWordSign (matchingBaseWord (OrientedEdge L)) := by
      rw [referenceLongPairWord_eq_base]
    _ = finiteOrderedSign
          (matchingWordPermutation (matchingBaseWord (OrientedEdge L))
            matchingBaseWord_complete) := matchingWordSign_eq _ _
    _ = finiteOrderedSign 1 := by
      rw [matchingWordPermutation_baseWord]
    _ = 1 := sign_identity_eq_one

/-- 本文: def_oriented_edge_direction により方向代表は横辺で (0,2)、縦辺で (1,3) なので（二つの場合）、
    反転した向きの代表は二だけ大きい。 -/
lemma directionStandardRepresentative_referenceLong {L : ℕ} (e : Edge L) :
    directionStandardRepresentative (directionNumber ((e, true) : OrientedEdge L)) =
      directionStandardRepresentative (directionNumber ((e, false) : OrientedEdge L)) + 2 := by
  by_cases hk : e.val < L ^ 2 <;> simp [directionNumber, hk] <;> rfl

/-- 本文の重みの式鎖（四等号）。w_{(e,0),(e,1)} = ζ₈² v_{(e,0)} u_{(e,1)}（def_gauged_terminal_matrix）
    = ζ₈^{2 + r₄(dir(e,0)) - r₄(dir(e,1))}（def_diagonal_gauge と、def_seam_parities・def_twist_parity による
    反転での偶奇の一致 `hq`）= ζ₈⁰（def_oriented_edge_direction の二つの場合）= 1。
    Lean の一段目は一行目と二行目の定義の展開を、二段目は二行目の指数の整理を行う。 -/
theorem referenceLong_gaugePairWeight {L : ℕ} (z : Qbar) (hz : z ^ (4 : ℕ) = -1)
    (s : SpinStructure) (e : Edge L) :
    gaugePairWeight z s ((e, false) : OrientedEdge L) ((e, true) : OrientedEdge L) = 1 := by
  have hnz := diagonalGauge_root_ne_zero z hz
  let r0 := directionStandardRepresentative (directionNumber ((e, false) : OrientedEdge L))
  let r1 := directionStandardRepresentative (directionNumber ((e, true) : OrientedEdge L))
  let q := twistGaugeExponent s ((e, false) : OrientedEdge L)
  have hq : twistGaugeExponent s ((e, true) : OrientedEdge L) = q := rfl
  calc
    gaugePairWeight z s ((e, false) : OrientedEdge L) ((e, true) : OrientedEdge L) =
        z ^ (2 : ℕ) * ((z ^ (-q) * z ^ r0) * (z ^ (-r1) * z ^ q)) := by
      simp only [gaugePairWeight, diagonalGaugeInverseWeight, diagonalGaugeWeight,
        directionGaugeExponent, hq, neg_neg, r0, r1, q]
    _ = z ^ ((2 : ℤ) + r0 - r1) := by
      rw [← zpow_natCast z 2, ← zpow_add₀ hnz (-q), ← zpow_add₀ hnz (-r1), ← zpow_add₀ hnz,
        ← zpow_add₀ hnz]
      congr 1
      ring
    _ = z ^ (0 : ℤ) := by
      congr 1
      simp only [r0, r1, directionStandardRepresentative_referenceLong]
      ring
    _ = 1 := zpow_zero z

/-- 本文の長い寄与の式鎖（三等号）。𝖫_{(e,0),(e,1)} = C(w)（def_tagged_matching_contributions と反転対の条件）
    = C(1)（上で求めた重み）= 1（def_qbar_constant_embedding の一の保存）。 -/
theorem referenceLong_longContribution {L : ℕ} (z : Qbar) (hz : z ^ (4 : ℕ) = -1)
    (s : SpinStructure) (e : Edge L) :
    gaugedLongContribution z s (referenceLongPair e) = 1 := by
  calc
    gaugedLongContribution z s (referenceLongPair e) =
        qbarConst (gaugePairWeight z s ((e, false) : OrientedEdge L)
          ((e, true) : OrientedEdge L)) := by
      rw [gaugedLongContribution]
      exact congrArg qbarConst
        (if_pos (rfl : (referenceLongPair e).2 = reversal (referenceLongPair e).1))
    _ = qbarConst 1 := by rw [referenceLong_gaugePairWeight z hz s e]
    _ = 1 := Polynomial.C_1

end Ising2DLambda.KacWard
