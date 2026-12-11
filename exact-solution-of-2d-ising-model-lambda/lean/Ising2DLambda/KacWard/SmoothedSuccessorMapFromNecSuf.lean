/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.SmoothedSuccessorMap
import Ising2DLambda.NecSuf.KacWard.SmoothedSuccessorMap
import Ising2DLambda.KacWard.ClosedWalkPassesFromNecSuf

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial

theorem smoothedSuccessorMap_from_necSuf {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (k l r : Fin (m + 1)) :
    smoothedSuccessorMap γ hγ k l r =
      Ising2DLambda.NecSuf.KacWard.smoothedSuccessorMap k l r := by
  simp only [smoothedSuccessorMap,
    Ising2DLambda.NecSuf.KacWard.smoothedSuccessorMap,
    closedWalkSuccessor_from_necSuf]


/-- `def_smoothed_successor_map` の出辺の表示: 出辺の交換後の出辺は、平滑化した後続写像の先の辺である。
具体版の出辺 `smoothedExitEdge` と後続写像を必要十分版の `smoothedSuccessorEdge`・`smoothedSuccessorMap`
へ書き換え、必要十分版 `smoothedSuccessorEdge_eq_map` を適用する。 -/
theorem smoothedExitEdge_eq_map_from_necSuf {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) (k l r : Fin (m + 1)) :
    smoothedExitEdge γ k l r = γ (smoothedSuccessorMap γ hγ k l r) := by
  rw [smoothedSuccessorMap_from_necSuf]
  exact Ising2DLambda.NecSuf.KacWard.smoothedSuccessorEdge_eq_map γ k l r

end Ising2DLambda.KacWard
