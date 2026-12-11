import Ising2DLambda.Tools.FiniteSimpleGraph
import Ising2DLambda.NecSuf.Tools.RootedLeafEdge

namespace Ising2DLambda.Tools

/-- The abstract incidence argument specializes to an edge of the induced tree. -/
theorem rootedLeafEdge_unselected_from_necSuf (n : ℕ) (G T : FiniteSimpleGraphEdgeData n)
    (hTG : T.edges ⊆ G.edges)
    (U : Finset (Fin n)) (A : Finset (Sym2 (Fin n)))
    (hinside : ∀ f ∈ A, f ∈ T.edges → ∃ w ∈ f, w ∉ U)
    (leaf parent : {w : Fin n // w ∈ U})
    (hadj : s(leaf.1, parent.1) ∈ T.edges) :
    s(leaf.1, parent.1) ∉ A := by
  have hendpoints : ∀ w : Fin n, w ∈ s(leaf.1, parent.1) → w ∈ U := by
    intro w hw
    rcases Sym2.mem_iff.mp hw with rfl | rfl
    · exact leaf.2
    · exact parent.2
  exact Ising2DLambda.NecSuf.Tools.unprocessedEdge_unselected
    (fun w e => w ∈ e) A T.edges (U : Set (Fin n))
    (s(leaf.1, parent.1)) hinside hadj hendpoints

end Ising2DLambda.Tools
