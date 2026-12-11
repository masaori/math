/-
具体版が必要十分版の特殊化として得られることの導出。

対合を向き付き辺の反転に取ると、参照長対の集合は必要十分版の「反転対の族」そのものである。
長いラベルの対の第二成分が第一成分の反転であること（零でない項の台の主張）を渡して、
必要十分版 `longPair_mem_reversalPairs` を適用する。
-/
import Ising2DLambda.KacWard.NonzeroLongPairReference
import Ising2DLambda.NecSuf.KacWard.NonzeroLongPairReference

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

/-- `claim_nonzero_long_pair_reference` を必要十分版から導く。 -/
theorem nonzeroLongPair_mem_referenceLongPairs_from_necSuf {L : ℕ} (z : Qbar)
    (s : SpinStructure) (D : PerfectMatching (OrientedEdge L))
    (t : Finset (OrientedEdge L × OrientedEdge L))
    (hterm : matchingSignPolynomial D *
      ((-1 : Polynomial Qbar) ^ t.card *
        (∏ p ∈ matchingOrientedPairs D \ t, gaugedLongContribution z s p) *
        (∏ p ∈ t, gaugedShortContribution z s p)) ≠ 0)
    (p : OrientedEdge L × OrientedEdge L)
    (hp : p ∈ matchingOrientedPairs D \ t) :
    ({p.1, p.2} : Set (OrientedEdge L)) ∈ referenceLongPairs L :=
  Ising2DLambda.NecSuf.KacWard.longPair_mem_reversalPairs reversal p
    ((taggedMatching_nonzero_term_support z s D t hterm).1 p hp)

end Ising2DLambda.KacWard
