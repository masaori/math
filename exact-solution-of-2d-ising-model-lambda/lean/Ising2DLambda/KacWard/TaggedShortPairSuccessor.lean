import Ising2DLambda.KacWard.TaggedDifferenceCycleCover

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.AlgebraicEigenvalue

/-- 本文 `claim_tagged_short_pair_successor`: 非零項 `(D,T)` の短い標識の順序付き対 `(g,f)∈T` について
    `f ∈ Next(ι(g))` である。

    本文の段との対応:
    1. `claim_tagged_matching_nonzero_support` により、短い標識の対の二端は始点が等しく相異なる（`hshort`）。
    2. `tgt(ι(g)) = src(g)`（`def_edge_reversal`・`def_oriented_edge_endpoints`）`= src(f)`
       （`claim_tagged_matching_nonzero_support`）。
    3. `claim_reversal_is_involution` と `claim_tagged_matching_nonzero_support` により `f ≠ ι(ι(g))`。
    4. `def_nonbacktracking_successors` から結論。 -/
theorem taggedShortPair_successor {L : ℕ} (z : Qbar) (s : SpinStructure)
    (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (p : OrientedEdge L × OrientedEdge L) (hp : p ∈ t) :
    p.2 ∈ nonbacktrackingSuccessors (reversal p.1) := by
  -- 本文の段 1。
  have hshort := (taggedMatching_nonzero_term_support z s D t hterm).2 p hp
  -- 本文の段 4: `def_nonbacktracking_successors` を開く。
  simp only [nonbacktrackingSuccessors, mem_filter, mem_univ, true_and]
  refine ⟨?_, ?_⟩
  · -- 本文の段 2: tgt(ι(g)) = src(g) = src(f)。
    calc
      orientedTarget (reversal p.1) = orientedSource p.1 := orientedTarget_reversal p.1
      _ = orientedSource p.2 := hshort.1.symm
  · -- 本文の段 3: `claim_reversal_is_involution` により ι(ι(g)) = g なので、f ≠ ι(ι(g)) は
    -- `claim_tagged_matching_nonzero_support` の f ≠ g と同じ。
    rw [reversal_involutive]
    exact hshort.2

end Ising2DLambda.KacWard
