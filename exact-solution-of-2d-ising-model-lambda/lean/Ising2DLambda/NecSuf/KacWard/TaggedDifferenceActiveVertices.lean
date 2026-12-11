import Ising2DLambda.NecSuf.KacWard.TaggedSymmetricDifferenceDegree

namespace Ising2DLambda.NecSuf.KacWard

open Ising2DLambda.NecSuf.AlgebraicEigenvalue
open scoped symmDiff

variable {J : Type*} [Fintype J]

/-- 本文の活動点の定義: 標識付き対称差の対が接する点。 -/
noncomputable def activeVertices (D R : PerfectMatching J) (T : Set (Set J)) : Set J :=
  {i | ∃ q ∈ taggedEdges D T ∆ taggedEdges R ∅, i ∈ q.1}

/-- 活動点であることは、点に接する二つの標識付き対が異なることと同値である。
    具体版 `taggedActiveByLabels_eq_concreteTaggedActiveVertices` と同じ段（各マッチングで点を含む
    標識付き対の一意性、対称差の二つの側の場合分け）を、基準の相手を反転と読まずに行う。 -/
theorem mem_activeVertices_iff_incident (D R : PerfectMatching J)
    (T : Set (Set J)) (i : J) :
    i ∈ activeVertices D R T ↔ taggedPairAt D T i ≠ taggedPairAt R ∅ i := by
  classical
  let d := taggedPairAt D T i
  let r := taggedPairAt R ∅ i
  -- 各マッチングで i を含む標識付き対は一つだけである。
  have hD (q : Set J × Bool) := taggedEdges_incident_iff D T i q
  have hR (q : Set J × Bool) := taggedEdges_incident_iff R ∅ i q
  have hdmem : i ∈ d.1 := by simp [d, taggedPairAt]
  change (∃ q ∈ taggedEdges D T ∆ taggedEdges R ∅, i ∈ q.1) ↔ d ≠ r
  constructor
  · rintro ⟨q, hq, hi⟩
    rcases Set.mem_symmDiff.mp hq with ⟨hqD, hqR⟩ | ⟨hqR, hqD⟩
    · have hqd := (hD q).mp ⟨hqD, hi⟩
      intro heq
      exact hqR ((hR q).mpr (hqd.trans heq)).1
    · have hqr := (hR q).mp ⟨hqR, hi⟩
      intro heq
      exact hqD ((hD q).mpr (hqr.trans heq.symm)).1
  · intro hne
    refine ⟨d, Set.mem_symmDiff.mpr (Or.inl ⟨((hD d).mpr rfl).1, ?_⟩), hdmem⟩
    intro hr
    exact hne ((hR d).mp ⟨hr, hdmem⟩)

/-- 本文の三段（接する点の固定、二つの標識付き対がともに残ること、相手がそれぞれの対に属するので
    活動点の定義で活動点になること）を、二つの完全マッチングと短い標識の族だけで行う。
    端点が同じで標識の異なる平行な対も区別したまま進む。 -/
theorem activeVertices_mates (D R : PerfectMatching J) (T : Set (Set J))
    (i : J) (hi : i ∈ activeVertices D R T) :
    perfectMatchingMate D i ∈ activeVertices D R T ∧
      perfectMatchingMate R i ∈ activeVertices D R T := by
  classical
  let d := taggedPairAt D T i
  let r := taggedPairAt R ∅ i
  obtain ⟨q, hq, hqi⟩ := hi
  have hactive : d ≠ r :=
    ((taggedDifference_incident_iff D R T i q).mp ⟨hq, hqi⟩).1
  -- 点に接する短い対と長い対はともに対称差に残る。
  have hd : d ∈ taggedEdges D T ∆ taggedEdges R ∅ :=
    (taggedDifference_incident_iff D R T i d).mpr
      ⟨hactive, Or.inl rfl⟩ |>.1
  have hr : r ∈ taggedEdges D T ∆ taggedEdges R ∅ :=
    (taggedDifference_incident_iff D R T i r).mpr
      ⟨hactive, Or.inr rfl⟩ |>.1
  constructor
  -- 残った対の他方の端点は、活動点の定義により活動点である。
  · have hj : perfectMatchingMate D i ∈ d.1 := by
      simp [d, taggedPairAt]
    exact ⟨d, hd, hj⟩
  · have hj : perfectMatchingMate R i ∈ r.1 := by
      simp [r, taggedPairAt]
    exact ⟨r, hr, hj⟩

end Ising2DLambda.NecSuf.KacWard
