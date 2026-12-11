import Ising2DLambda.Tools.FiniteSimpleGraph

namespace Ising2DLambda.Tools

/-- The paper's tree condition on a finite vertex and edge set: the graph is connected
and no vertex is the first vertex of a vertex list satisfying the cycle condition. -/
def FiniteTreeEdgeData {n : ℕ} (G : FiniteSimpleGraphEdgeData n) : Prop :=
  FiniteGraphConnectedEdgeData G ∧ ∀ u : Fin n,
    ¬ ∃ (m : ℕ) (vertices : List (Fin n)),
      VertexSimpleCycleSequence G m vertices ∧ vertices.head? = some u

end Ising2DLambda.Tools
