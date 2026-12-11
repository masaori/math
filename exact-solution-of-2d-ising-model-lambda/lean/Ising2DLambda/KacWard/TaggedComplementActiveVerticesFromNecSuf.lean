/-
具体版が必要十分版の特殊化として得られることの導出。

`claim_tagged_complement_active_vertices` を、必要十分版 `referencePair_uncovered_iff_active` に
基準のマッチング `R`（反転の対）と短い印の対の集合 `shortUnderlyingPairs t` を代入して得る。
必要十分版の仮定「印の付かない対は基準の対である」は、零でない項の長い対が反転の対であること
（`taggedMatching_nonzero_term_support`）が与える。基準の相手は反転である
（`referenceLongMate_eq_reversal`）ので、必要十分版の左辺は「`{e, ι(e)}` が印の付かない対として
`D` に在ること」の否定になり、これは補集合の辺の定義の言い換えである。
-/
import Ising2DLambda.KacWard.TaggedComplementActiveVertices
import Ising2DLambda.KacWard.TaggedActiveByLabelsFromNecSuf
import Ising2DLambda.NecSuf.KacWard.TaggedComplementActiveVertices

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/-- 昇順対 `p` が向き付き辺 `e` を端点に持つなら、`D` の `e` を含む対は `{p.1, p.2}` である。 -/
private theorem matching_pair_eq_mate_pair {L : ℕ}
    (D : PerfectMatching (OrientedEdge L)) (p : OrientedEdge L × OrientedEdge L)
    (hp : p ∈ matchingOrientedPairs D) (e : OrientedEdge L) (he : e = p.1 ∨ e = p.2) :
    ({e, perfectMatchingMate D e} : Set (OrientedEdge L)) = {p.1, p.2} := by
  classical
  have hmate := perfectMatchingMate_eq_of_pair D p.1 p.2
    (Finset.mem_filter.mp hp).2.1.ne' (Finset.mem_filter.mp hp).2.2
  rcases he with rfl | rfl
  · rw [hmate]
  · rw [← hmate, perfectMatchingMate_involutive, Set.pair_comm]

/-- The abstract activity predicate specializes to the concrete complement. -/
theorem taggedComplement_iff_active_from_necSuf {L : ℕ} (z : Qbar) (s : SpinStructure)
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (ht : t ⊆ matchingOrientedPairs D)
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (e : OrientedEdge L) :
    e.1 ∈ taggedComplementEdges D t ↔
      e ∈ Ising2DLambda.NecSuf.KacWard.activeVertices D
        (⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩ :
          PerfectMatching (OrientedEdge L))
        (shortUnderlyingPairs t) := by
  classical
  let R : PerfectMatching (OrientedEdge L) :=
    ⟨referenceLongPairs L, referenceLongMatching_isPerfectMatching L⟩
  have hLongPairs := (taggedMatching_nonzero_term_support z s D t hterm).1
  -- 印の付かない `D` の対は反転の対である。
  have hLong : ∀ q ∈ D.val, q ∉ shortUnderlyingPairs t → q ∈ R.val := by
    intro q hq hqT
    obtain ⟨a, b, hab, rfl⟩ := D.property.1 q hq
    obtain ⟨p, hp, hap⟩ := matching_pair_cover D a
    have hmateA : ({a, perfectMatchingMate D a} : Set (OrientedEdge L)) = {a, b} :=
      by rw [perfectMatchingMate_eq_of_pair D a b hab.symm hq]
    have hpq : ({p.1, p.2} : Set (OrientedEdge L)) = {a, b} :=
      (matching_pair_eq_mate_pair D p hp a hap).symm.trans hmateA
    have hpt : p ∉ t := by
      intro hpt
      apply hqT
      rw [← hpq]
      exact (shortUnderlyingPairs_iff D t ht p hp).2 hpt
    have hrev := hLongPairs p (Finset.mem_sdiff.mpr ⟨hp, hpt⟩)
    refine ⟨p.1, ?_⟩
    rw [← hpq, hrev]
  -- 基準の相手は反転である。
  have hRmate : Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate R e =
      reversal e := by
    rw [← referenceLongMate_eq_reversal e]
    exact (perfectMatchingMate_eq_of_pair R e _
      (Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate_spec R e).1
      (Ising2DLambda.NecSuf.AlgebraicEigenvalue.perfectMatchingMate_spec R e).2).symm
  have hnecSuf := Ising2DLambda.NecSuf.KacWard.referencePair_uncovered_iff_active
    D R (shortUnderlyingPairs t) hLong e
  rw [hRmate] at hnecSuf
  refine Iff.trans ?_ hnecSuf
  -- 補集合の辺の定義を、`{e, ι(e)}` が印の付かない対として `D` に在ることの否定へ書き換える。
  have hbase (f : OrientedEdge L) (hf : f.1 = e.1) : f = e ∨ f = reversal e := by
    rcases e with ⟨edge, b⟩
    rcases f with ⟨edge', b'⟩
    simp only at hf
    subst hf
    cases b <;> cases b' <;> simp [reversal]
  simp only [taggedComplementEdges, Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · rintro hnone ⟨hD, hT⟩
    apply hnone
    obtain ⟨p, hp, hep⟩ := matching_pair_cover D e
    have hmate : perfectMatchingMate D e = reversal e :=
      perfectMatchingMate_eq_of_pair D e (reversal e) (reversal_ne e) hD
    have hpq : ({p.1, p.2} : Set (OrientedEdge L)) = {e, reversal e} := by
      rw [← matching_pair_eq_mate_pair D p hp e hep, hmate]
    have hpt : p ∉ t := by
      intro hpt
      apply hT
      rw [← hpq]
      exact (shortUnderlyingPairs_iff D t ht p hp).2 hpt
    have hbase1 : p.1.1 = e.1 := by
      have h1 : p.1 ∈ ({e, reversal e} : Set (OrientedEdge L)) := by
        rw [← hpq]; simp
      rcases h1 with h1 | h1
      · rw [h1]
      · rw [Set.mem_singleton_iff.mp h1]; rfl
    have hbase2 : p.2.1 = e.1 := by
      have h2 : p.2 ∈ ({e, reversal e} : Set (OrientedEdge L)) := by
        rw [← hpq]; simp
      rcases h2 with h2 | h2
      · rw [h2]
      · rw [Set.mem_singleton_iff.mp h2]; rfl
    exact ⟨p, Finset.mem_sdiff.mpr ⟨hp, hpt⟩, hbase1, hbase2⟩
  · rintro hnot ⟨p, hp, h1, _⟩
    apply hnot
    have hpD := Finset.mem_sdiff.mp hp
    have hrev := hLongPairs p hp
    have hpq : ({p.1, p.2} : Set (OrientedEdge L)) = {e, reversal e} := by
      rw [hrev]
      rcases hbase p.1 h1 with h | h
      · rw [h]
      · rw [h, Set.pair_comm]
        congr 1
        rcases e with ⟨edge, b⟩
        cases b <;> rfl
    refine ⟨?_, ?_⟩
    · rw [← hpq]
      exact (Finset.mem_filter.mp hpD.1).2.2
    · rw [← hpq]
      intro hT
      exact hpD.2 ((shortUnderlyingPairs_iff D t ht p hpD.1).1 hT)

end Ising2DLambda.KacWard
