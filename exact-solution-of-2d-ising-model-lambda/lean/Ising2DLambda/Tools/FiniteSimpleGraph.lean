import Mathlib.Combinatorics.SimpleGraph.Paths

namespace Ising2DLambda.Tools

/-! The paper specifies a graph by its finite vertex set and a set of unordered
distinct pairs.  `Fin n` is the numbered copy of that vertex set. -/
structure FiniteSimpleGraphEdgeData (n : ℕ) where
  edges : Finset (Sym2 (Fin n))
  noLoops : ∀ v : Fin n, s(v, v) ∉ edges

/-- The paper's path condition on a list of `m + 1` vertices: consecutive vertices
form an edge of `G` and no vertex is repeated. -/
def VertexSimplePathSequence {n : ℕ} (G : FiniteSimpleGraphEdgeData n)
    (m : ℕ) (vertices : List (Fin n)) : Prop :=
  vertices.length = m + 1 ∧ vertices.IsChain (fun a b => s(a, b) ∈ G.edges) ∧
    vertices.Nodup

/-- The paper's cycle condition on a list of `m + 1` vertices: `m ≥ 3`, the first and
last vertices agree, consecutive vertices form an edge, and the first `m` are distinct. -/
def VertexSimpleCycleSequence {n : ℕ} (G : FiniteSimpleGraphEdgeData n)
    (m : ℕ) (vertices : List (Fin n)) : Prop :=
  3 ≤ m ∧ vertices.length = m + 1 ∧ vertices.IsChain (fun a b => s(a, b) ∈ G.edges) ∧
    vertices.dropLast.Nodup ∧ vertices.head? = vertices.reverse.head?

/-- The paper's connectedness: the vertex set is nonempty and any two vertices `u, v`
are the first and last vertex of a vertex list satisfying the path condition. -/
def FiniteGraphConnectedEdgeData {n : ℕ} (G : FiniteSimpleGraphEdgeData n) : Prop :=
  Nonempty (Fin n) ∧ ∀ u v : Fin n, ∃ (m : ℕ) (vertices : List (Fin n)),
    VertexSimplePathSequence G m vertices ∧ vertices.head? = some u ∧
      vertices.getLast? = some v

end Ising2DLambda.Tools
