import Ising2DLambda.Tools.EvenEdgeSetCount
import Ising2DLambda.Tools.EvenEdgeTreeComplementBijectionFromNecSuf
import Ising2DLambda.NecSuf.Tools.EvenEdgeSetCount

namespace Ising2DLambda.Tools

/-- The finite labelled graph statement follows by specializing the necessary and sufficient
proof to the graph on `Fin n` whose adjacency is membership in the edge set, with the spanning
tree of `claim_finite_connected_graph_has_spanning_tree`. -/
theorem finiteConnectedGraph_evenEdgeSet_count_from_necSuf {n : ℕ}
    (G : FiniteSimpleGraphEdgeData n)
    (hG : FiniteGraphConnectedEdgeData G) :
    Nat.card {A : Finset (Sym2 (Fin n)) // IsEvenEdgeSubsetOfData n G A} =
      2 ^ (G.edges.card + 1 - n) := by
  classical
  obtain ⟨T, hTree, hTG⟩ := finiteGraphConnected_has_spanningTree_edges G hG
  have hle : T.toSimpleGraph ≤ G.toSimpleGraph :=
    (FiniteSimpleGraphEdgeData.toSimpleGraph_le_iff T G).mpr hTG
  have hIsTree : T.toSimpleGraph.IsTree := finiteTreeEdgeData_isTree_necSuf T hTree
  let root : Fin n := Classical.choice hG.1
  have h := Ising2DLambda.NecSuf.Tools.evenEdgeSet_count
    G.toSimpleGraph T.toSimpleGraph hle hIsTree root
  simp only [FiniteSimpleGraphEdgeData.edgeFinset_toSimpleGraph, Fintype.card_fin] at h
  simpa only [IsEvenEdgeSubsetOfData, IsEvenEdgeSet, edgeParity,
    Ising2DLambda.NecSuf.Tools.IsEvenIncidence,
    Ising2DLambda.NecSuf.Tools.incidenceParity] using h

end Ising2DLambda.Tools
