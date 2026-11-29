import Ising2DLambda.Tools.FiniteTreeEdgeData

namespace Ising2DLambda.Tools

/-- A spanning tree has the same numbered vertex set and a subset of the edges. -/
def FiniteSpanningTreeEdgeData {n : ℕ}
    (G T : FiniteSimpleGraphEdgeData n) : Prop :=
  FiniteTreeEdgeData T ∧ T.edges ⊆ G.edges

theorem finiteSpanningTreeEdgeData_iff {n : ℕ}
    (G T : FiniteSimpleGraphEdgeData n) :
    FiniteSpanningTreeEdgeData G T ↔
      FiniteSpanningTree G.toSimpleGraph T.toSimpleGraph := by
  rw [FiniteSpanningTreeEdgeData, FiniteSpanningTree,
    finiteTreeEdgeData_iff, FiniteSimpleGraphEdgeData.toSimpleGraph_le_iff]

end Ising2DLambda.Tools
