/-
具体版が必要十分版の特殊化として得られることの導出。

`claim_tagged_matching_expansion` を、必要十分版 `tagged_matching_expansion_necSuf` を
完全マッチングの型、昇順対の集合 `matchingOrientedPairs D`、符号因子 `matchingSignPolynomial`、
二つの寄与 `gaugedLongContribution`・`gaugedShortContribution` へ適用して得る。成分が二つの寄与の差で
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
  unfold qbarPolynomialPfaffian matchingMatrixMonomial
  exact Ising2DLambda.NecSuf.KacWard.tagged_matching_expansion_necSuf
    (fun D : PerfectMatching (OrientedEdge L) => matchingOrientedPairs D) matchingSignPolynomial
    (fun p => gaugedTerminalMatrix L z s p.1 p.2) (gaugedLongContribution z s)
    (gaugedShortContribution z s) (fun p => gaugedTerminalMatrix_entry_separated L z s p.1 p.2)

end Ising2DLambda.KacWard
