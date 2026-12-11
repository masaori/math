import Ising2DLambda.Tools.FiniteTreeEdgeData

namespace Ising2DLambda.Tools

/-- A spanning tree has the same numbered vertex set and a subset of the edges. -/
def FiniteSpanningTreeEdgeData {n : ℕ}
    (G T : FiniteSimpleGraphEdgeData n) : Prop :=
  FiniteTreeEdgeData T ∧ T.edges ⊆ G.edges

end Ising2DLambda.Tools
