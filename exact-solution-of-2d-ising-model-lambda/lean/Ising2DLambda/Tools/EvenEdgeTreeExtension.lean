import Ising2DLambda.Tools.EvenEdgeTreeLeafInduction
import Ising2DLambda.Tools.EvenEdgeRootParity
import Ising2DLambda.Tools.EvenEdgeTreeComplementInjective

namespace Ising2DLambda.Tools

/-- The paper's statement `claim_even_edge_tree_extension`: prescribing the edges outside a
spanning tree with edge set `F ⊆ E` determines exactly one edge set that is even at every
vertex. -/
theorem evenEdge_treeExtension (n : ℕ) (G T : FiniteSimpleGraphEdgeData n)
    (hTG : T.edges ⊆ G.edges) (hTree : FiniteTreeEdgeData T) (root : Fin n)
    (C : Finset (Sym2 (Fin n)))
    (hC : C ⊆ G.edges \ T.edges) :
    ∃! A : Finset (Sym2 (Fin n)),
      IsEvenEdgeSubsetOfData n G A ∧ A ∩ (G.edges \ T.edges) = C := by
  classical
  -- "claim_even_edge_tree_leaf_induction より、木外辺の指定を保ち、根以外で偶数の辺集合 A".
  obtain ⟨A, hAE, houtside, hother⟩ :=
    evenEdge_treeLeafInduction n G T hTG hTree root C hC
  -- "claim_even_edge_subset_root_parity より、根でも接続辺数は偶数である".
  have hroot := evenEdgeSubset_root_of_other_even n G A root hAE hother
  have hEven : IsEvenEdgeSubsetOfData n G A := by
    refine ⟨hAE, ?_⟩
    intro w
    by_cases hw : w = root
    · simpa [hw] using hroot
    · exact hother w hw
  refine ⟨A, ⟨hEven, houtside⟩, ?_⟩
  -- "claim_even_edge_subset_tree_complement_injective を A, B に適用する".
  intro B hB
  exact (evenEdgeSubset_treeComplement_injective n G T hTree hTG
    B A hB.1 hEven (hB.2.trans houtside.symm))

end Ising2DLambda.Tools
