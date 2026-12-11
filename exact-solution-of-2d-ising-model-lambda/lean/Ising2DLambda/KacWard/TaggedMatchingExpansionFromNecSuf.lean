/-
具体版が必要十分版の特殊化として得られることの導出。

`claim_tagged_matching_expansion` の各マッチングの単項式の展開を、必要十分版
`taggedProductExpansion` を昇順対の集合 `matchingOrientedPairs D` と二つの寄与
`gaugedLongContribution`・`gaugedShortContribution` へ適用して得る。成分が二つの寄与の差で
あることは具体版の補題 `gaugedTerminalMatrix_entry_separated` が与える。
-/
import Ising2DLambda.KacWard.TaggedMatchingExpansion
import Ising2DLambda.NecSuf.KacWard.TaggedMatchingExpansion

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.AlgebraicEigenvalue

theorem gaugedPfaffian_taggedMatchingExpansion_from_necSuf (L : ℕ) [NeZero L]
    (z : Qbar) (s : SpinStructure) :
    qbarPolynomialPfaffian (gaugedTerminalMatrix L z s) =
      ∑ D : PerfectMatching (OrientedEdge L),
        ∑ t ∈ (matchingOrientedPairs D).powerset,
          matchingSignPolynomial D *
            ((-1 : Polynomial Qbar) ^ t.card *
              (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
              (∏ p ∈ t, gaugedShortContribution z s p)) := by
  classical
  have hentry (p : OrientedEdge L × OrientedEdge L) :
      gaugedTerminalMatrix L z s p.1 p.2 =
        gaugedLongContribution z s p - gaugedShortContribution z s p :=
    gaugedTerminalMatrix_entry_separated L z s p.1 p.2
  unfold qbarPolynomialPfaffian
  apply Finset.sum_congr rfl
  intro D _
  have hprod : matchingMatrixMonomial (gaugedTerminalMatrix L z s) D =
      ∑ t ∈ (matchingOrientedPairs D).powerset,
        (-1 : Polynomial Qbar) ^ t.card *
          (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
          (∏ p ∈ t, gaugedShortContribution z s p) := by
    unfold matchingMatrixMonomial
    simp_rw [hentry]
    exact Ising2DLambda.NecSuf.KacWard.taggedProductExpansion
      (matchingOrientedPairs D) (gaugedLongContribution z s) (gaugedShortContribution z s)
  rw [hprod, Finset.mul_sum]

end Ising2DLambda.KacWard
