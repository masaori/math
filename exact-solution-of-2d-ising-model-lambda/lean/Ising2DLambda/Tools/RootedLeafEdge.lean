import Ising2DLambda.Tools.FiniteSimpleGraph

namespace Ising2DLambda.Tools

/-- The paper's statement `claim_unprocessed_tree_edge_unselected`: for a spanning tree
`T = (V, F)` of `G = (V, E)`, if every selected tree edge meets `V \ U`, then the edge
`{v, p}` of the induced tree on `U` is not selected.  The adjacency of the induced tree is
an edge of `T` whose two endpoints `v, p` lie in `U`. -/
theorem rootedLeafEdge_unselected (n : ℕ) (G T : FiniteSimpleGraphEdgeData n)
    (hTG : T.edges ⊆ G.edges)
    (U : Finset (Fin n)) (A : Finset (Sym2 (Fin n)))
    (hinside : ∀ f ∈ A, f ∈ T.edges → ∃ w ∈ f, w ∉ U)
    (leaf parent : {w : Fin n // w ∈ U})
    (hadj : s(leaf.1, parent.1) ∈ T.edges) :
    s(leaf.1, parent.1) ∉ A := by
  -- "誘導部分木の隣接の定義から e ∈ F であり、全域木より e ∈ E である".
  have heT : s(leaf.1, parent.1) ∈ T.edges := hadj
  have _heG : s(leaf.1, parent.1) ∈ G.edges := hTG heT
  -- "誘導部分木の頂点 v,p はともに U に属する".
  have hendpoints : ∀ w : Fin n, w ∈ s(leaf.1, parent.1) → w ∈ U := by
    intro w hw
    rcases Sym2.mem_iff.mp hw with rfl | rfl
    · exact leaf.2
    · exact parent.2
  -- "仮に e ∈ A なら、選択済みの木辺の条件から e の端点に V \ U の頂点がある".
  intro heA
  obtain ⟨w, hwe, hwU⟩ := hinside _ heA heT
  exact hwU (hendpoints w hwe)

end Ising2DLambda.Tools
