import Ising2DLambda.KacWard.CellGraphEdgeSubsetCorrespondence
import Ising2DLambda.KacWard.CellVertexGraphConnected
import Ising2DLambda.Tools.EvenEdgeSetCount
import Mathlib.Tactic

namespace Ising2DLambda.KacWard

open Ising2DLambda.Tools

/-- Count the even subsets of the edge set of `G_S` by the finite-graph count
`claim_even_edge_set_count`, applied to the connected graph `G_S`. -/
theorem cellVertexGraph_evenEdgeSubset_count
    (cells : Finset GridCell) (hnonempty : cells.Nonempty)
    (hconnected : EdgeConnectedCellSet (cells : Set GridCell)) :
    Nat.card {B : Finset (cellVertexGraph cells).edges //
      IsEvenCellGraphEdgeSet cells B} =
      2 ^ ((cellVertexGraph cells).edges.card + 1 - (cellVertices cells).card) := by
  rw [cellGraphEdgeSubset_even_card]
  exact finiteConnectedGraph_evenEdgeSet_count_edges (cellVertexGraph cells)
    (edgeConnectedCellSet_actualVertexGraphConnected cells hnonempty hconnected)

end Ising2DLambda.KacWard
