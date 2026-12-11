import Ising2DLambda.Tools.EvenEdgeTreeComplementBijection
import Ising2DLambda.Tools.ForestEdgeScan
import Ising2DLambda.Tools.FiniteTreeEdgeCount
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic

namespace Ising2DLambda.Tools

/-- The paper's statement `claim_even_edge_set_count`: a connected finite graph `G = (V, E)` has
`2 ^ (|E| + 1 - |V|)` edge subsets that are even at every vertex. -/
theorem finiteConnectedGraph_evenEdgeSet_count_edges {n : ℕ}
    (G : FiniteSimpleGraphEdgeData n)
    (hG : FiniteGraphConnectedEdgeData G) :
    Nat.card {A : Finset (Sym2 (Fin n)) // IsEvenEdgeSubsetOfData n G A} =
      2 ^ (G.edges.card + 1 - n) := by
  classical
  -- "claim_finite_connected_graph_has_spanning_tree より全域木の辺集合 F ⊆ E を取る".
  obtain ⟨T, hTree, hTG⟩ := finiteGraphConnected_has_spanningTree_edges G hG
  -- "claim_finite_tree_edge_count より |F| + 1 = |V|".
  have hcount : T.edges.card + 1 = n := finiteTreeEdgeData_edge_count n T hTree
  have hle := Finset.card_le_card hTG
  -- "|E| + 1 - |V| = |E| + 1 - (|F| + 1) = |E| - |F| = |E \ F|".
  have hout : (G.edges \ T.edges).card = G.edges.card + 1 - n := by
    rw [Finset.card_sdiff_of_subset hTG]
    omega
  let root : Fin n := Classical.choice hG.1
  -- "|𝓔(G)| = |{C : C ⊆ E \ F}|（∵ claim_even_edge_tree_complement_bijection）".
  have hbij := evenEdge_treeComplementBijection n G T hTG hTree root
  have hcard := Fintype.card_congr (Equiv.ofBijective _ hbij)
  -- "= 2 ^ |E \ F|（∵ E \ F の部分集合の数）".
  have hpowerset :
      Fintype.card {C : Finset (Sym2 (Fin n)) // C ⊆ G.edges \ T.edges} =
        2 ^ (G.edges \ T.edges).card := by
    rw [Fintype.card_subtype]
    convert (Finset.card_powerset (G.edges \ T.edges)) using 1
    congr 1
    ext C
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_powerset]
  rw [Nat.card_eq_fintype_card, hcard, hpowerset, hout]

end Ising2DLambda.Tools
