import Ising2DLambda.NecSuf.AlgebraicEigenvalue.MatchingPairComponent
import Ising2DLambda.NecSuf.AlgebraicEigenvalue.MatchingPairPermutation
import Ising2DLambda.NecSuf.KacWard.TaggedSymmetricDifferenceDegree

namespace Ising2DLambda.NecSuf.KacWard

open Ising2DLambda.NecSuf.AlgebraicEigenvalue

variable {J : Type*}

/-- 二つの相手写像の成分は全点を被覆し、二成分は一致するか交わらない。 -/
theorem alternatingCycle_cover (τ υ : J → J)
    (hτ : Function.Involutive τ) (hυ : Function.Involutive υ) :
    (∀ i : J, i ∈ matchingPairComponent τ υ hτ hυ i) ∧
    (∀ i j : J, matchingPairComponent τ υ hτ hυ i = matchingPairComponent τ υ hτ hυ j ∨
      Disjoint (matchingPairComponent τ υ hτ hυ i)
        (matchingPairComponent τ υ hτ hυ j)) ∧
    (∀ i : J, τ i ∈ matchingPairComponent τ υ hτ hυ i ∧
      υ i ∈ matchingPairComponent τ υ hτ hυ i) := by
  let p := involutionPairStep τ υ hτ hυ
  constructor
  · intro i
    exact Or.inl (permutationOrbit_self_mem_necSuf p i)
  constructor
  · intro i j
    by_cases h : matchingPairComponent τ υ hτ hυ i ∩
        matchingPairComponent τ υ hτ hυ j = ∅
    · exact Or.inr (Set.disjoint_iff_inter_eq_empty.mpr h)
    · left
      have hw : (matchingPairComponent τ υ hτ hυ i ∩
          matchingPairComponent τ υ hτ hυ j).Nonempty :=
        Set.nonempty_iff_ne_empty.mpr h
      obtain ⟨k, hki, hkj⟩ := hw
      calc
        matchingPairComponent τ υ hτ hυ i = matchingPairComponent τ υ hτ hυ k :=
          (matchingPairComponent_basepoint τ υ hτ hυ i k hki).symm
        _ = matchingPairComponent τ υ hτ hυ j :=
          matchingPairComponent_basepoint τ υ hτ hυ j k hkj
  · intro i
    constructor
    · exact Or.inr (permutationOrbit_self_mem_necSuf p (τ i))
    · have hself : τ i ∈ permutationOrbit p (τ i) :=
        permutationOrbit_self_mem_necSuf p (τ i)
      have hstep : p (τ i) ∈ permutationOrbit p (τ i) :=
        (permutationOrbit_invariant_necSuf p (τ i) (τ i)).mpr hself
      change υ (τ (τ i)) ∈ permutationOrbit p (τ i) at hstep
      rw [hτ i] at hstep
      exact Or.inr hstep

/-- 本文の三つ目の後半: どちらの相手の対も、後続写像の一方向の一歩になる。
    具体版と同じく、点の色で場合を分け、後続写像の定義の分岐と対合性で読む。 -/
theorem alternatingCycle_pair_step (τ υ : J → J) (C : J → Prop)
    (hτ : Function.Involutive τ) (hυ : Function.Involutive υ)
    (hτcolor : ∀ j, C (τ j) ↔ ¬ C j)
    (hυcolor : ∀ j, C (υ j) ↔ ¬ C j) (i : J) :
    (matchingPairSuccessor τ υ C i = τ i ∨
      matchingPairSuccessor τ υ C (τ i) = i) ∧
    (matchingPairSuccessor τ υ C i = υ i ∨
      matchingPairSuccessor τ υ C (υ i) = i) := by
  classical
  constructor
  · by_cases hc : C i
    -- 第一色なら後続は第一の相手である。
    · left
      rw [matchingPairSuccessor, if_pos hc]
    -- 第二色なら第一の相手は第一色で、その後続は第一の相手の第一の相手 = i である。
    · right
      have hm : C (τ i) := (hτcolor i).mpr hc
      rw [matchingPairSuccessor, if_pos hm, hτ i]
  · by_cases hc : C i
    -- 第一色なら第二の相手は第二色で、その後続は第二の相手の第二の相手 = i である。
    · right
      have hm : ¬ C (υ i) := fun h => (hυcolor i).mp h hc
      rw [matchingPairSuccessor, if_neg hm, hυ i]
    -- 第二色なら後続は第二の相手である。
    · left
      rw [matchingPairSuccessor, if_neg hc]

open scoped symmDiff in
/-- 三つ目の段の前半。標識付き対称差の対の二元集合は D の対か R の対であり、点 i を含むそれぞれの対は
{i, m_D(i)}・{i, m_R(i)} なので、同じ対の点 j は i か二つの相手のどちらかである。
有限性は完全マッチングの型が要求するものだけを使う。 -/
theorem tagged_difference_pair_endpoints_necSuf [Fintype J] (D R : PerfectMatching J)
    (T : Set (Set J)) (q : Set J × Bool) (hq : q ∈ taggedEdges D T ∆ taggedEdges R ∅)
    (i j : J) (hi : i ∈ q.1) (hj : j ∈ q.1) :
    (j = i ∨ j = perfectMatchingMate D i) ∨ (j = i ∨ j = perfectMatchingMate R i) := by
  rcases Set.mem_symmDiff.mp hq with ⟨hD, _⟩ | ⟨hR, _⟩
  · have hqd := (taggedEdges_incident_iff D T i q).mp ⟨hD, hi⟩
    left
    rw [hqd] at hj
    simpa [taggedPairAt] using hj
  · have hqr := (taggedEdges_incident_iff R ∅ i q).mp ⟨hR, hi⟩
    right
    rw [hqr] at hj
    simpa [taggedPairAt] using hj

open scoped symmDiff in
/-- 本文の主張の全体。一つ目・二つ目と準備は `alternatingCycle_cover`、三つ目の前半は
    `tagged_difference_pair_endpoints_necSuf`、後半は `alternatingCycle_pair_step` で、具体版と同じ順に行う。
    二つの相手写像は不動点を持たなくてよく、対合であることだけを使う。 -/
theorem tagged_difference_cycle_cover_necSuf [Fintype J] (D R : PerfectMatching J)
    (T : Set (Set J)) (A : Set J)
    -- 活動点集合の定義（本文の def_tagged_difference_active_vertices）。具体版の活動点は別の名前で
    -- 定義されるので、所属の同値として受ける。三つ目で対の端点が活動点であることに要る。
    (hA : ∀ i, i ∈ A ↔ ∃ q ∈ taggedEdges D T ∆ taggedEdges R ∅, i ∈ q.1)
    (τ υ : {i // i ∈ A} → {i // i ∈ A})
    -- 本文の制限（claim_tagged_difference_active_mate_restrictions）は活動点で元の相手と同じ値を取る。
    -- 三つ目で対の他端を制限の値と読むのに要る。
    (hτD : ∀ i, (τ i).1 = perfectMatchingMate D i.1)
    (hυR : ∀ i, (υ i).1 = perfectMatchingMate R i.1)
    (hτ : Function.Involutive τ) (hυ : Function.Involutive υ)
    (C : {i // i ∈ A} → Prop)
    -- 本文が引く claim_matching_pair_coloring_alternates と
    -- claim_matching_pair_second_coloring_alternates の結論。後続の一歩の向きを決めるのに要る。
    (hτcolor : ∀ j, C (τ j) ↔ ¬ C j) (hυcolor : ∀ j, C (υ j) ↔ ¬ C j) :
    (∀ i, i ∈ matchingPairComponent τ υ hτ hυ i) ∧
    (∀ i j, matchingPairComponent τ υ hτ hυ i = matchingPairComponent τ υ hτ hυ j ∨
      Disjoint (matchingPairComponent τ υ hτ hυ i) (matchingPairComponent τ υ hτ hυ j)) ∧
    (∀ q ∈ taggedEdges D T ∆ taggedEdges R ∅,
      ∀ i ∈ q.1, ∀ j ∈ q.1, i ≠ j →
        ∃ (ii jj : {k // k ∈ A}),
          ii.1 = i ∧ jj.1 = j ∧ jj ∈ matchingPairComponent τ υ hτ hυ ii ∧
            (matchingPairSuccessor τ υ C ii = jj ∨
              matchingPairSuccessor τ υ C jj = ii)) := by
  -- 一つ目・二つ目・準備（二つの相手が同じ合併に属すること）。
  obtain ⟨hself, hdisj, hmates⟩ := alternatingCycle_cover τ υ hτ hυ
  refine ⟨hself, hdisj, ?_⟩
  intro q hq i hi j hj hne
  -- 三つ目: 対の他端は i か二つの相手のどちらかである。
  have hpair := tagged_difference_pair_endpoints_necSuf D R T q hq i j hi hj
  -- 活動点の定義により、対の二端は活動点である。
  let ii : {k // k ∈ A} := ⟨i, (hA i).mpr ⟨q, hq, hi⟩⟩
  let jj : {k // k ∈ A} := ⟨j, (hA j).mpr ⟨q, hq, hj⟩⟩
  refine ⟨ii, jj, rfl, rfl, ?_, ?_⟩
  -- 準備により他端は i の合併に属する。
  · rcases hpair with hd | hr
    · rcases hd with h | h
      · have hsub : jj = ii := Subtype.ext h
        rw [hsub]
        exact hself ii
      · have hsub : jj = τ ii := Subtype.ext (h.trans (hτD ii).symm)
        rw [hsub]
        exact (hmates ii).1
    · rcases hr with h | h
      · have hsub : jj = ii := Subtype.ext h
        rw [hsub]
        exact hself ii
      · have hsub : jj = υ ii := Subtype.ext (h.trans (hυR ii).symm)
        rw [hsub]
        exact (hmates ii).2
  -- 色で場合を分けた後続の一歩。
  · have hstep := alternatingCycle_pair_step τ υ C hτ hυ hτcolor hυcolor ii
    rcases hpair with hd | hr
    · rcases hd with h | h
      · exact False.elim (hne h.symm)
      · have hsub : jj = τ ii := Subtype.ext (h.trans (hτD ii).symm)
        rw [hsub]
        exact hstep.1
    · rcases hr with h | h
      · exact False.elim (hne h.symm)
      · have hsub : jj = υ ii := Subtype.ext (h.trans (hυR ii).symm)
        rw [hsub]
        exact hstep.2

end Ising2DLambda.NecSuf.KacWard
