import Ising2DLambda.NecSuf.AlgebraicEigenvalue.PerfectMatching
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Set.SymmDiff

namespace Ising2DLambda.NecSuf.KacWard

open Ising2DLambda.NecSuf.AlgebraicEigenvalue
open scoped symmDiff

variable {J : Type*} [Fintype J]

/-- The pair at a point retains its label as separate data. -/
noncomputable def taggedPairAt (D : PerfectMatching J) (T : Set (Set J)) (i : J) :
    Set J × Bool := by
  classical
  let p : Set J := {i, perfectMatchingMate D i}
  exact (p, decide (p ∈ T))

/-- The two-element set and the label are both part of an edge. -/
noncomputable def taggedEdges (D : PerfectMatching J) (T : Set (Set J)) :
    Set (Set J × Bool) := by
  classical
  exact {q | ∃ p ∈ D.val, q = (p, decide (p ∈ T))}

theorem taggedEdges_incident_iff (D : PerfectMatching J) (T : Set (Set J))
    (i : J) (q : Set J × Bool) :
    (q ∈ taggedEdges D T ∧ i ∈ q.1) ↔ q = taggedPairAt D T i := by
  classical
  constructor
  · rintro ⟨⟨p, hp, rfl⟩, hi⟩
    have hp0 : ({i, perfectMatchingMate D i} : Set J) ∈ D.val :=
      (perfectMatchingMate_spec D i).2
    have heq : p = ({i, perfectMatchingMate D i} : Set J) :=
      (D.property.2 i).unique ⟨hp, hi⟩ ⟨hp0, by simp⟩
    subst p
    rfl
  · intro h
    rw [h]
    constructor
    · exact ⟨{i, perfectMatchingMate D i},
        (perfectMatchingMate_spec D i).2, rfl⟩
    · simp [taggedPairAt]

/-- 本文の主張の前半（点に接する二つの標識付き対は、ともに消えるか、短い対と長い対としてともに残る）。
    具体版と同じ順に、長い標識の D の対が R の対であること（本文の「claim_nonzero_long_pair_reference より
    d ∈ 𝒟₀」）を対の列挙で読み、点の対の標識で場合を分ける。
    * pairs・hpairs・hcover: D の対の昇順の列挙（本文の def_finite_perfect_matching）。長い標識の D の対を
      昇順対として読み、claim_nonzero_long_pair_reference を当てるのに要る。
    * hT: 短い昇順対の二元集合は短い標識を持つ（本文の def_tagged_symmetric_difference の標識）。
      短い標識の付かない対の昇順対が短くないことに要る。
    * hLongPair: claim_nonzero_long_pair_reference の結論。その主張自身に必要十分版がある。 -/
theorem taggedDifference_local_degree [DecidableEq J] (D R : PerfectMatching J)
    (T : Set (Set J)) (pairs t : Finset (J × J))
    (hpairs : ∀ p ∈ pairs, ({p.1, p.2} : Set J) ∈ D.val)
    (hcover : ∀ i, ∃ p ∈ pairs, i = p.1 ∨ i = p.2)
    (hT : ∀ p ∈ t, ({p.1, p.2} : Set J) ∈ T)
    (hLongPair : ∀ p ∈ pairs \ t, ({p.1, p.2} : Set J) ∈ R.val) (i : J) :
    let d := taggedPairAt D T i
    let r := taggedPairAt R ∅ i
    (d = r ∨ (d ≠ r ∧ d.2 = true ∧ r.2 = false)) := by
  classical
  -- 短い標識の付かない D の対は、その昇順対が長いので R の対である。
  have hLong : ∀ q ∈ D.val, q ∉ T → q ∈ R.val := by
    intro q hq hn
    obtain ⟨a, b, _, hqab⟩ := D.property.1 q hq
    obtain ⟨p, hp, hap⟩ := hcover a
    have hpa : a ∈ ({p.1, p.2} : Set J) := by
      rcases hap with h | h <;> simp [h]
    have hqeq : q = ({p.1, p.2} : Set J) :=
      (D.property.2 a).unique ⟨hq, by rw [hqab]; simp⟩ ⟨hpairs p hp, hpa⟩
    have hpt : p ∉ t := fun hpt => hn (hqeq ▸ hT p hpt)
    rw [hqeq]
    exact hLongPair p (Finset.mem_sdiff.mpr ⟨hp, hpt⟩)
  dsimp
  by_cases hshort : ({i, perfectMatchingMate D i} : Set J) ∈ T
  · right
    constructor
    · intro heq
      have htag := congrArg Prod.snd heq
      simp [taggedPairAt, hshort] at htag
    · simp [taggedPairAt, hshort]
  · left
    have hp : ({i, perfectMatchingMate D i} : Set J) ∈ R.val :=
      hLong _ (perfectMatchingMate_spec D i).2 hshort
    have hm : perfectMatchingMate R i = perfectMatchingMate D i :=
      perfectMatchingMate_eq_of_pair R i (perfectMatchingMate D i)
        (perfectMatchingMate_spec D i).1 hp
    simp [taggedPairAt, hshort, hm]

theorem taggedDifference_incident_iff (D R : PerfectMatching J)
    (T : Set (Set J))
    (i : J) (q : Set J × Bool) :
    let d := taggedPairAt D T i
    let r := taggedPairAt R ∅ i
    (q ∈ (taggedEdges D T ∆ taggedEdges R ∅) ∧ i ∈ q.1) ↔
      d ≠ r ∧ (q = d ∨ q = r) := by
  classical
  dsimp
  have hD := taggedEdges_incident_iff D T i q
  have hR := taggedEdges_incident_iff R ∅ i q
  have hdmem : i ∈ (taggedPairAt D T i).1 := by simp [taggedPairAt]
  have hrmem : i ∈ (taggedPairAt R ∅ i).1 := by simp [taggedPairAt]
  constructor
  · rintro ⟨hq, hi⟩
    rcases Set.mem_symmDiff.mp hq with ⟨ha, hb⟩ | ⟨hb, ha⟩
    · have hqd := hD.mp ⟨ha, hi⟩
      refine ⟨?_, Or.inl hqd⟩
      intro heq
      exact hb ((hR.mpr (hqd.trans heq)).1)
    · have hqr := hR.mp ⟨hb, hi⟩
      refine ⟨?_, Or.inr hqr⟩
      intro heq
      exact ha ((hD.mpr (hqr.trans heq.symm)).1)
  · rintro ⟨hne, hq⟩
    rcases hq with hq | hq
    · have hi : i ∈ q.1 := hq ▸ hdmem
      refine ⟨Set.mem_symmDiff.mpr (Or.inl ⟨(hD.mpr hq).1, ?_⟩), hi⟩
      intro hb
      exact hne (hq.symm.trans (hR.mp ⟨hb, hi⟩))
    · have hi : i ∈ q.1 := hq ▸ hrmem
      refine ⟨Set.mem_symmDiff.mpr (Or.inr ⟨(hR.mpr hq).1, ?_⟩), hi⟩
      intro ha
      exact hne ((hD.mp ⟨ha, hi⟩).symm.trans hq)

end Ising2DLambda.NecSuf.KacWard
