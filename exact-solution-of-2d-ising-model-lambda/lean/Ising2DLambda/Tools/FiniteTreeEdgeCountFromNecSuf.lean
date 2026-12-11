import Ising2DLambda.Tools.FiniteTreeEdgeData
import Ising2DLambda.NecSuf.Tools.FiniteTreeEdgeCount

namespace Ising2DLambda.Tools

/-- The concrete edge count obtained by applying the necessary-and-sufficient version to the
numbered vertex set `Fin n`: connectedness supplies the paths to a base point. -/
theorem finiteTreeEdgeData_edge_count_from_necSuf (n : ℕ) (G : FiniteSimpleGraphEdgeData n)
    (h : FiniteTreeEdgeData G) : G.edges.card + 1 = n := by
  obtain ⟨⟨o⟩, hconnected⟩ := h.1
  have hcount := Ising2DLambda.NecSuf.Tools.finiteTreeEdgeData_edge_count G.edges G.noLoops o
    (fun v => by
      obtain ⟨_, L, ⟨_, hchain, hnodup⟩, hv, ho⟩ := hconnected v o
      exact ⟨L, hchain, hnodup, hv, ho⟩)
    (fun u ⟨m, vertices, hcycle, hu⟩ => h.2 u ⟨m, vertices, hcycle, hu⟩)
  simpa only [Fintype.card_fin] using hcount

end Ising2DLambda.Tools
