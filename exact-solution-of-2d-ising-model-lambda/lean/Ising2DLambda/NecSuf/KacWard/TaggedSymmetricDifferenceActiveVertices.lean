import Ising2DLambda.NecSuf.KacWard.TaggedSymmetricDifferenceDegree

namespace Ising2DLambda.NecSuf.KacWard

open Ising2DLambda.NecSuf.AlgebraicEigenvalue
open scoped symmDiff

variable {J : Type*} [Fintype J]

/-- 本文の二方向（短い標識なら局所次数の短い場合で二本残る、接する対があれば短い対は D の対）を、
    二つの完全マッチングと短い標識の族だけで行う。
    仮定 pairs・hpairs・hcover・hT・hLongPair は、本文が引く局所次数の主張
    claim_tagged_symmetric_difference_degree（その必要十分版 `taggedDifference_local_degree`）の仮定で、
    hLongPair はそこで引く claim_nonzero_long_pair_reference の結論である。 -/
theorem taggedDifference_active_iff_short [DecidableEq J] (D R : PerfectMatching J)
    (T : Set (Set J)) (pairs t : Finset (J × J))
    (hpairs : ∀ p ∈ pairs, ({p.1, p.2} : Set J) ∈ D.val)
    (hcover : ∀ i, ∃ p ∈ pairs, i = p.1 ∨ i = p.2)
    (hT : ∀ p ∈ t, ({p.1, p.2} : Set J) ∈ T)
    (hLongPair : ∀ p ∈ pairs \ t, ({p.1, p.2} : Set J) ∈ R.val) (i : J) :
    (∃ q ∈ taggedEdges D T ∆ taggedEdges R ∅, i ∈ q.1) ↔
      ({i, perfectMatchingMate D i} : Set J) ∈ T := by
  classical
  let d := taggedPairAt D T i
  let r := taggedPairAt R ∅ i
  have hlocal := taggedDifference_local_degree D R T pairs t hpairs hcover hT hLongPair i
  have hincident := taggedDifference_incident_iff D R T i
  change d = r ∨ (d ≠ r ∧ d.2 = true ∧ r.2 = false) at hlocal
  constructor
  · rintro ⟨q, hq, hi⟩
    have hq' : d ≠ r ∧ (q = d ∨ q = r) :=
      (hincident q).mp ⟨hq, hi⟩
    rcases hlocal with heq | hdiff
    · exact False.elim (hq'.1 heq)
    · simpa [d, taggedPairAt] using hdiff.2.1
  · intro hshort
    have hne : d ≠ r := by
      rcases hlocal with heq | hdiff
      · have hd : d.2 = true := by simpa [d, taggedPairAt] using hshort
        have hr : r.2 = false := by simp [r, taggedPairAt]
        rw [heq, hr] at hd
        cases hd
      · exact hdiff.1
    exact ⟨d, (hincident d).mpr ⟨hne, Or.inl rfl⟩⟩

end Ising2DLambda.NecSuf.KacWard
