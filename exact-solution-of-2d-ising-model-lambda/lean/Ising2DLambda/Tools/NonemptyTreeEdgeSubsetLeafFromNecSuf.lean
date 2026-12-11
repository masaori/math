import Ising2DLambda.Tools.NonemptyTreeEdgeSubsetLeaf
import Ising2DLambda.NecSuf.Tools.NonemptyTreeEdgeSubsetLeaf

namespace Ising2DLambda.Tools

/-- The concrete statement obtained by applying the necessary-and-sufficient version to the
numbered vertex set `Fin n`: of the tree it takes the absence of loops and of cycles. -/
theorem nonemptyTreeEdgeSubset_has_leaf_from_necSuf (n : ℕ) (G : FiniteSimpleGraphEdgeData n)
    (hG : FiniteTreeEdgeData G) (A : Finset (Sym2 (Fin n))) (hA : A ⊆ G.edges)
    (hne : A.Nonempty) :
    ∃ v w : Fin n, s(v, w) ∈ A ∧ ∀ u : Fin n, s(v, u) ∈ A → u = w :=
  Ising2DLambda.NecSuf.Tools.nonemptyTreeEdgeData_has_leaf G.edges G.noLoops
    (fun u ⟨m, vertices, hcycle, hu⟩ => hG.2 u ⟨m, vertices, hcycle, hu⟩) A hA hne

end Ising2DLambda.Tools
