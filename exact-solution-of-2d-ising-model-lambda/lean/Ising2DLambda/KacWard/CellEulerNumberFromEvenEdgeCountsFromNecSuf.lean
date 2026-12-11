/- 具体版が必要十分版の特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.CellEulerNumberFromEvenEdgeCounts
import Ising2DLambda.NecSuf.KacWard.CellEulerNumberFromEvenEdgeCounts

namespace Ising2DLambda.KacWard

theorem cellEulerNumber_eq_one_of_even_edge_counts_from_necSuf
    (cells : Finset GridCell) (evenEdgeCount : ℕ)
    (hboundary : evenEdgeCount = 2 ^ cells.card)
    (hgraph : evenEdgeCount =
      2 ^ ((cellEdges cells).card + 1 - (cellVertices cells).card))
    (hvertices : (cellVertices cells).card ≤ (cellEdges cells).card + 1) :
    cellEulerNumber cells = 1 := by
  unfold cellEulerNumber
  rw [cellEdgeEndpointSets_card]
  exact Ising2DLambda.NecSuf.KacWard.cellEuler_eq_one_of_even_edge_counts
    (cellVertices cells).card (cellEdges cells).card cells.card evenEdgeCount
    hboundary hgraph hvertices

end Ising2DLambda.KacWard
