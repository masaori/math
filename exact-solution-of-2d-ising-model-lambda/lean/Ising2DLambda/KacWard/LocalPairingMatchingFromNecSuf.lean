/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.LocalPairingMatching
import Ising2DLambda.NecSuf.KacWard.LocalPairingMatching
import Ising2DLambda.NecSuf.KacWard.MatchingRecovery
import Ising2DLambda.NecSuf.KacWard.TaggedMatchingLabelRecovery

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
open Ising2DLambda.PartitionPolynomial

/-- The concrete branch statement is an instance of the source-preserving
    splice argument. -/
theorem localPairingMatching_pair_support_from_necSuf {L : ℕ}
    (P : Finset (Edge L)) (κ : OrientedEdge L → OrientedEdge L)
    (hlocalSelected : ∀ h, h.1 ∈ P → (κ h).1 ∈ P)
    (hlocalInvolutive : ∀ h, h.1 ∈ P → κ (κ h) = h)
    (hlocalNe : ∀ h, h.1 ∈ P → κ h ≠ h)
    (hlocalSource : ∀ h, h.1 ∈ P → orientedSource (κ h) = orientedSource h)
    (p : OrientedEdge L × OrientedEdge L)
    (hp : p ∈ matchingOrientedPairs
      (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe)) :
    (p.1.1 ∈ P → p.2 = κ p.1 ∧ p.2.1 ∈ P ∧
      orientedSource p.2 = orientedSource p.1) ∧
    (p.1.1 ∉ P → p.2 = reversal p.1 ∧ p.2.1 ∉ P) := by
  classical
  have hp' := (Finset.mem_filter.mp hp).2
  have hmate : p.2 = if p.1.1 ∈ P then κ p.1 else reversal p.1 := by
    have h := perfectMatchingMate_eq_of_pair
      (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe)
      p.1 p.2 hp'.1.ne' hp'.2
    rw [localPairingMatching_mate] at h
    exact h.symm
  exact NecSuf.KacWard.splice_pair_support (fun h : OrientedEdge L => h.1 ∈ P) κ reversal
    orientedSource (fun h hh => hlocalSelected h hh) (fun h hh => hlocalSource h hh)
    (fun h hh => by simpa [reversal] using hh) p hmate


/-- 具体版の局所対の完全マッチングは、選ぶ点を「台の辺が `P` に入る」、局所の相手を `κ`、
外側の相手を反転に取った、必要十分版の接ぎ合わせの完全マッチングに等しい。 -/
theorem localPairingMatching_eq_splicePairingMatching {L : ℕ}
    (P : Finset (Edge L)) (κ : OrientedEdge L → OrientedEdge L)
    (hlocalSelected : ∀ h, h.1 ∈ P → (κ h).1 ∈ P)
    (hlocalInvolutive : ∀ h, h.1 ∈ P → κ (κ h) = h)
    (hlocalNe : ∀ h, h.1 ∈ P → κ h ≠ h) :
    (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe :
        NecSuf.AlgebraicEigenvalue.PerfectMatching (OrientedEdge L)) =
      NecSuf.KacWard.splicePairingMatching (fun h : OrientedEdge L => h.1 ∈ P) κ reversal
        hlocalSelected hlocalInvolutive hlocalNe
        (fun h hh => by simpa [reversal] using hh)
        (fun h _ => reversal_involutive h) (fun h _ => reversal_ne h) := by
  classical
  apply Subtype.ext
  simp only [localPairingMatching, NecSuf.KacWard.splicePairingMatching,
    NecSuf.KacWard.splicePairings, involutionToPerfectMatching,
    NecSuf.AlgebraicEigenvalue.involutionToPerfectMatching, involutionPairs,
    NecSuf.AlgebraicEigenvalue.involutionPairs]
  ext q
  simp only [Set.mem_setOf_eq]
  constructor
  · rintro ⟨i, hi⟩
    refine ⟨i, ?_⟩
    by_cases hh : i.1 ∈ P <;> simp_all
  · rintro ⟨i, hi⟩
    refine ⟨i, ?_⟩
    by_cases hh : i.1 ∈ P <;> simp_all

/-- `claim_local_pairing_matching_construction` の相手の式を、必要十分版 `splicePairingMatching_mate` から導く。 -/
theorem localPairingMatching_mate_from_necSuf {L : ℕ} (P : Finset (Edge L))
    (κ : OrientedEdge L → OrientedEdge L)
    (hlocalSelected : ∀ h, h.1 ∈ P → (κ h).1 ∈ P)
    (hlocalInvolutive : ∀ h, h.1 ∈ P → κ (κ h) = h)
    (hlocalNe : ∀ h, h.1 ∈ P → κ h ≠ h)
    (h : OrientedEdge L) :
    perfectMatchingMate (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe) h =
      if h.1 ∈ P then κ h else reversal h := by
  classical
  change NecSuf.AlgebraicEigenvalue.perfectMatchingMate
    (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe) h = _
  rw [localPairingMatching_eq_splicePairingMatching]
  exact NecSuf.KacWard.splicePairingMatching_mate
    (fun h : OrientedEdge L => h.1 ∈ P) κ reversal _ _ _ _ _ _ h

/-- `claim_local_pairing_matching_local_mate_recovery`: 必要十分版
`splicePairingMatching_selected_mate` から、選んだ半辺での相手が `κ` であることを得る。 -/
theorem localPairingMatching_recovers_local_mate_from_necSuf {L : ℕ} (P : Finset (Edge L))
    (κ : OrientedEdge L → OrientedEdge L)
    (hlocalSelected : ∀ h, h.1 ∈ P → (κ h).1 ∈ P)
    (hlocalInvolutive : ∀ h, h.1 ∈ P → κ (κ h) = h)
    (hlocalNe : ∀ h, h.1 ∈ P → κ h ≠ h)
    (h : OrientedEdge L) (hh : h.1 ∈ P) :
    perfectMatchingMate
      (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe) h = κ h := by
  change NecSuf.AlgebraicEigenvalue.perfectMatchingMate
    (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe) h = κ h
  rw [localPairingMatching_eq_splicePairingMatching]
  exact NecSuf.KacWard.splicePairingMatching_selected_mate
    (fun h : OrientedEdge L => h.1 ∈ P) κ reversal _ _ _ _ _ _ h hh

/-- `claim_local_pairing_matching_label_support`: 正準な対の各々の相手を二つの枝で書き、
必要十分版 `splice_label_support` を適用する。対の二成分が異なることは、正準な対が昇順であることから渡す。 -/
theorem localPairingMatching_label_support_from_necSuf {L : ℕ} (P : Finset (Edge L))
    (κ : OrientedEdge L → OrientedEdge L)
    (hlocalSelected : ∀ h, h.1 ∈ P → (κ h).1 ∈ P)
    (hlocalInvolutive : ∀ h, h.1 ∈ P → κ (κ h) = h)
    (hlocalNe : ∀ h, h.1 ∈ P → κ h ≠ h)
    (hlocalSource : ∀ h, h.1 ∈ P → orientedSource (κ h) = orientedSource h) :
    let D := localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe
    let t := localPairingMatchingShortPairs P D
    t ⊆ matchingOrientedPairs D ∧
      (∀ p ∈ t, p.2 = κ p.1 ∧ p.2.1 ∈ P ∧
        orientedSource p.2 = orientedSource p.1 ∧ p.2 ≠ p.1) ∧
      (∀ p ∈ matchingOrientedPairs D \ t,
        p.2 = reversal p.1 ∧ p.2.1 ∉ P) := by
  classical
  dsimp only
  have hmate : ∀ p ∈ matchingOrientedPairs
      (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe),
      p.2 = if p.1.1 ∈ P then κ p.1 else reversal p.1 := by
    intro p hp
    have hp' := (Finset.mem_filter.mp hp).2
    have h := perfectMatchingMate_eq_of_pair
      (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe)
      p.1 p.2 hp'.1.ne' hp'.2
    rw [localPairingMatching_mate_from_necSuf] at h
    exact h.symm
  obtain ⟨hsub, hshort, hlong⟩ := NecSuf.KacWard.splice_label_support
    (matchingOrientedPairs
      (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe))
    (fun h : OrientedEdge L => h.1 ∈ P) κ reversal orientedSource
    (fun h hh => hlocalSelected h hh) (fun h hh => hlocalSource h hh)
    (fun h hh => by simpa [reversal] using hh) hmate
    (fun p hp => (Finset.mem_filter.mp hp).2.1.ne')
  exact ⟨hsub, hshort, hlong⟩

/-- `claim_local_pairing_matching_complement_recovery`: 台の辺への射影を向き付き辺の第一成分に取り、
被覆・枝の一致・長い対の台の辺の一致を必要十分版 `selected_eq_long_pair_complement` へ渡す。 -/
theorem localPairingMatching_complement_edges_from_necSuf {L : ℕ} (P : Finset (Edge L))
    (κ : OrientedEdge L → OrientedEdge L)
    (hlocalSelected : ∀ h, h.1 ∈ P → (κ h).1 ∈ P)
    (hlocalInvolutive : ∀ h, h.1 ∈ P → κ (κ h) = h)
    (hlocalNe : ∀ h, h.1 ∈ P → κ h ≠ h)
    (hlocalSource : ∀ h, h.1 ∈ P → orientedSource (κ h) = orientedSource h) :
    let D := localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe
    taggedComplementEdges D (localPairingMatchingShortPairs P D) = P := by
  classical
  dsimp only
  have hlabels := localPairingMatching_label_support P κ hlocalSelected
    hlocalInvolutive hlocalNe hlocalSource
  dsimp only at hlabels
  have hcover : ∀ e : Edge L, ∃ p ∈ matchingOrientedPairs
      (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe),
      p.1.1 = e ∨ p.2.1 = e := by
    intro e
    obtain ⟨p, hp, hh⟩ := matching_pair_cover
      (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe) (e, false)
    rcases hh with hh | hh
    · exact ⟨p, hp, Or.inl (congrArg Prod.fst hh).symm⟩
    · exact ⟨p, hp, Or.inr (congrArg Prod.fst hh).symm⟩
  have hagrees : ∀ p ∈ matchingOrientedPairs
      (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe),
      p.1.1 ∈ P ↔ p.2.1 ∈ P := by
    intro p hp
    have hbranch := localPairingMatching_pair_support P κ hlocalSelected
      hlocalInvolutive hlocalNe hlocalSource p hp
    constructor
    · intro hP
      exact (hbranch.1 hP).2.1
    · intro hP
      by_contra hnot
      exact (hbranch.2 hnot).2 hP
  have hlong : ∀ p ∈ matchingOrientedPairs
      (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe) \
        localPairingMatchingShortPairs P
          (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe),
      p.1.1 = p.2.1 := by
    intro p hp
    rw [(hlabels.2.2 p hp).1]
    rfl
  unfold taggedComplementEdges
  exact NecSuf.KacWard.selected_eq_long_pair_complement
    (fun h : OrientedEdge L => h.1) P
    (matchingOrientedPairs
      (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe))
    (localPairingMatchingShortPairs P
      (localPairingMatching P κ hlocalSelected hlocalInvolutive hlocalNe))
    hcover hagrees rfl hlong

/-- `claim_tagged_matching_matching_recovery`: 完全マッチングは相手写像で決まる
（`perfectMatchingToInvolution` の単射性）ので、選んだ半辺と外側の二つの枝で相手写像が一致することを
必要十分版 `matching_eq_of_branch_mates` へ渡す。 -/
theorem taggedMatching_recovers_matching_from_necSuf {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (κ : OrientedEdge L → OrientedEdge L)
    (hlocalSelected : ∀ h, h.1 ∈ taggedComplementEdges D t →
      (κ h).1 ∈ taggedComplementEdges D t)
    (hlocalInvolutive : ∀ h, h.1 ∈ taggedComplementEdges D t → κ (κ h) = h)
    (hlocalNe : ∀ h, h.1 ∈ taggedComplementEdges D t → κ h ≠ h)
    (hκ : ∀ h, h.1 ∈ taggedComplementEdges D t →
      κ h = perfectMatchingMate D h) :
    localPairingMatching (taggedComplementEdges D t) κ
      hlocalSelected hlocalInvolutive hlocalNe = D := by
  classical
  have hmateInjective : Function.Injective
      (fun D' : PerfectMatching (OrientedEdge L) => perfectMatchingMate D') := by
    intro D₁ D₂ h
    apply (perfectMatchingToInvolution_bijective (J := OrientedEdge L)).1
    exact Subtype.ext h
  exact NecSuf.KacWard.matching_eq_of_branch_mates
    (fun D' : PerfectMatching (OrientedEdge L) => perfectMatchingMate D') hmateInjective
    (fun h : OrientedEdge L => h.1 ∈ taggedComplementEdges D t) _ D
    (fun h hh => (localPairingMatching_recovers_local_mate _ _ _ _ _ h hh).trans (hκ h hh))
    (fun h hh => by
      rw [localPairingMatching_mate, if_neg hh]
      exact (taggedMatching_mate_outside_complement z s D t ht hterm h hh).symm)

/-- 短い印の回復: 印の付いた対の集合は、補集合の辺の上に第一の端点を持つ昇順対の集合である。
必要十分版 `tagged_labels_eq_complement_filter_necSuf` を、台 = 辺、反転、昇順対の互いに交わらないこと、
非零項の支持、補辺の定義へ適用する。 -/
theorem taggedMatching_recovers_labels_from_necSuf {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0) :
    t = localPairingMatchingShortPairs (taggedComplementEdges D t) D := by
  classical
  obtain ⟨hLong, _⟩ := taggedMatching_nonzero_term_support z s D t hterm
  exact NecSuf.KacWard.tagged_labels_eq_complement_filter_necSuf
    (fun x : OrientedEdge L => x.1) reversal (fun _ => rfl)
    (fun x y hxy => by
      rcases x with ⟨e, false | true⟩ <;> rcases y with ⟨e', false | true⟩ <;>
        change e = e' at hxy <;> subst e' <;> simp [reversal])
    (matchingOrientedPairs D) t (taggedComplementEdges D t) ht
    (fun p hp q hq x hxp hxq => matchingOrientedPairs_disjoint D hp hq hxp hxq) hLong
    (fun b => by simp [taggedComplementEdges])

/-- `claim_tagged_matching_label_recovery`: マッチングの回復と、必要十分版
`tagged_labels_eq_complement_filter_necSuf` による短い印の回復を合わせる。 -/
theorem taggedMatching_recovers_matching_and_labels_from_necSuf {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (κ : OrientedEdge L → OrientedEdge L)
    (hlocalSelected : ∀ h, h.1 ∈ taggedComplementEdges D t →
      (κ h).1 ∈ taggedComplementEdges D t)
    (hlocalInvolutive : ∀ h, h.1 ∈ taggedComplementEdges D t → κ (κ h) = h)
    (hlocalNe : ∀ h, h.1 ∈ taggedComplementEdges D t → κ h ≠ h)
    (hκ : ∀ h, h.1 ∈ taggedComplementEdges D t →
      κ h = perfectMatchingMate D h) :
    localPairingMatching (taggedComplementEdges D t) κ
        hlocalSelected hlocalInvolutive hlocalNe = D ∧
      localPairingMatchingShortPairs (taggedComplementEdges D t)
        (localPairingMatching (taggedComplementEdges D t) κ
          hlocalSelected hlocalInvolutive hlocalNe) = t := by
  have hD := taggedMatching_recovers_matching_from_necSuf z s D t ht hterm κ
    hlocalSelected hlocalInvolutive hlocalNe hκ
  refine ⟨hD, ?_⟩
  rw [hD]
  exact (taggedMatching_recovers_labels_from_necSuf z s D t ht hterm).symm

end Ising2DLambda.KacWard
