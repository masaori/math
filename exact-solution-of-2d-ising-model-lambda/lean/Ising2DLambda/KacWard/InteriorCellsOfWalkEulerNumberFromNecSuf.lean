/-
具体版が必要十分版の特殊化として得られることの導出。

内側セル集合の辺の全体を `cellEdges`、境界を `planeCellBoundary`、各辺の接続数を
その辺を含むセルの個数に取り、境界で一・内部で二の接続数の分類を必要十分版
`edgeIncidence_sum_partition` へ渡して、接続数の総和を境界辺数と内部辺数の二倍の和へ書き換える。
-/
import Ising2DLambda.KacWard.InteriorCellsOfWalkEulerNumber
import Ising2DLambda.NecSuf.KacWard.EdgeIncidencePartition

namespace Ising2DLambda.KacWard

/-- `interiorCellsOfWalk_edgeIncidence_boundary_interior` を必要十分版から導く。 -/
theorem interiorCellsOfWalk_edgeIncidence_boundary_interior_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hh : horizontalDirectedWindingNumber γ = 0)
    (hv : verticalDirectedWindingNumber γ = 0) :
    let cells := (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset
    4 * cells.card =
      (planeCellBoundary cells).card +
        2 * (cellEdges cells \ planeCellBoundary cells).card := by
  classical
  dsimp only
  let cells := (oddRayInteriorCellsOfWalk_finite γ hγ hh hv).toFinset
  change 4 * cells.card =
    (planeCellBoundary cells).card +
      2 * (cellEdges cells \ planeCellBoundary cells).card
  have hclass := interiorCellsOfWalk_edgeIncidence_classification γ hγ hh hv
  have htotal := interiorCellsOfWalk_edgeIncidence_sum γ hγ hh hv
  change (∑ e ∈ cellEdges cells,
    (cells.filter (fun x => e ∈ edgesOfCell x)).card) = 4 * cells.card at htotal
  rw [← htotal]
  exact Ising2DLambda.NecSuf.KacWard.edgeIncidence_sum_partition
    (cellEdges cells) (planeCellBoundary cells)
    (fun e => (cells.filter (fun x => e ∈ edgesOfCell x)).card)
    (Finset.filter_subset _ _)
    (fun e he => ((hclass e).1).2 he)
    (fun e he => ((hclass e).2).2 he)

end Ising2DLambda.KacWard
