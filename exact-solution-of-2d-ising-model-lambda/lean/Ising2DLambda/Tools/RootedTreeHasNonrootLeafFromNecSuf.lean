import Ising2DLambda.Tools.RootedTreeHasNonrootLeaf
import Ising2DLambda.NecSuf.Tools.RootedTreeHasNonrootLeaf

namespace Ising2DLambda.Tools

/-- The concrete statement obtained by applying the necessary-and-sufficient version to the
numbered vertex set `Fin n`: connectedness supplies a path between the two distinct vertices
`0` and `1`. -/
theorem rootedTree_has_nonrootLeaf_from_necSuf (n : ℕ) (hn : 2 ≤ n)
    (G : FiniteSimpleGraphEdgeData n) (hG : FiniteTreeEdgeData G) (root : Fin n) :
    ∃ leaf parent : Fin n, leaf ≠ root ∧ s(leaf, parent) ∈ G.edges ∧
      ∀ w : Fin n, s(leaf, w) ∈ G.edges → w = parent := by
  let a : Fin n := ⟨0, by omega⟩
  let b : Fin n := ⟨1, by omega⟩
  have hab : a ≠ b := by
    intro h
    have := congrArg Fin.val h
    simp [a, b] at this
  obtain ⟨_, Q, ⟨_, hQchain, hQnodup⟩, hQa, hQb⟩ := hG.1.2 a b
  exact Ising2DLambda.NecSuf.Tools.rootedTreeEdgeData_has_nonrootLeaf G.edges G.noLoops
    (fun u ⟨m, vertices, hcycle, hu⟩ => hG.2 u ⟨m, vertices, hcycle, hu⟩)
    ⟨a, b, Q, hab, hQchain, hQnodup, hQa, hQb⟩ root

end Ising2DLambda.Tools
