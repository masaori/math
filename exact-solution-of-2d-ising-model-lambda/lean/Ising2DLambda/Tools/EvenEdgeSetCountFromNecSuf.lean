import Ising2DLambda.Tools.EvenEdgeSetCount
import Ising2DLambda.NecSuf.Tools.EvenEdgeSetCount

namespace Ising2DLambda.Tools

/-- The finite labelled graph statement follows by specializing the necessary and sufficient
proof to the numbered vertices `Fin n` and the edge set of `G`: a path between two vertices is
a walk, and a vertex exists because the graph is connected. -/
theorem finiteConnectedGraph_evenEdgeSet_count_from_necSuf {n : ℕ}
    (G : FiniteSimpleGraphEdgeData n)
    (hG : FiniteGraphConnectedEdgeData G) :
    Nat.card {A : Finset (Sym2 (Fin n)) // IsEvenEdgeSubsetOfData n G A} =
      2 ^ (G.edges.card + 1 - n) := by
  classical
  have hwalk : ∀ u v : Fin n, ∃ vertices : List (Fin n),
      vertices.IsChain (fun x y => s(x, y) ∈ G.edges) ∧
        vertices.head? = some u ∧ vertices.getLast? = some v := by
    intro u v
    obtain ⟨_, vertices, hpath, hu, hv⟩ := hG.2 u v
    exact ⟨vertices, hpath.2.1, hu, hv⟩
  have h := Ising2DLambda.NecSuf.Tools.evenEdgeSet_count
    G.edges G.noLoops hwalk (Classical.choice hG.1)
  rw [Fintype.card_fin] at h
  simpa only [IsEvenEdgeSubsetOfData, IsEvenEdgeSet, edgeParity,
    Ising2DLambda.NecSuf.Tools.IsEvenIncidence,
    Ising2DLambda.NecSuf.Tools.incidenceParity] using h

end Ising2DLambda.Tools
