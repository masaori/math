/- 具体版が、ラベルの繊維で有限和を分ける必要十分版を、偶部分グラフの全体・巻き付きセクター・
符号係数・辺数の単項式へ適用して得られることの導出。 -/
import Ising2DLambda.KacWard.SignedEvenSubgraphSectorSum
import Ising2DLambda.NecSuf.KacWard.SignedEvenSubgraphSectorSum

namespace Ising2DLambda.KacWard

open Finset Ising2DLambda.PartitionPolynomial Ising2DLambda.FisherZero

theorem signedEvenSubgraphPolynomial_eq_sectorSum_from_necSuf (L : ℕ) [NeZero L] (a b : Fin 2) :
    signedEvenSubgraphPolynomial L a b =
      ∑ sector : Fin 2 × Fin 2,
        signedEvenSubgraphCoefficient a b sector * sectorGeneratingPolynomial L sector := by
  classical
  rw [show signedEvenSubgraphPolynomial L a b =
      ∑ A ∈ (univ : Finset (Finset (Edge L))).filter (IsEvenEdgeSubset L),
        signedEvenSubgraphCoefficient a b (torusHomologySector L A) *
          (Polynomial.X : Polynomial ℤ) ^ A.card by
    unfold signedEvenSubgraphPolynomial; congr]
  rw [NecSuf.KacWard.weightedSum_eq_sum_label_fibers_necSuf
    ((univ : Finset (Finset (Edge L))).filter (IsEvenEdgeSubset L)) (torusHomologySector L)
    (signedEvenSubgraphCoefficient a b) (fun A => (Polynomial.X : Polynomial ℤ) ^ A.card)]
  apply Finset.sum_congr rfl
  intro sector _
  congr 1
  simp only [sectorGeneratingPolynomial, Finset.filter_filter]
  apply Finset.sum_congr _ (fun _ _ => rfl)
  ext A
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, IsInTorusHomologySector]

end Ising2DLambda.KacWard
