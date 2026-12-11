import Ising2DLambda.Tools.EvenEdgeTreeExtension

namespace Ising2DLambda.Tools

/-- The paper's statement `claim_even_edge_tree_complement_bijection`: `ρ(A) := A ∩ (E \ F)` is a
bijection from the even edge subsets onto the subsets of the edges outside the spanning tree. -/
theorem evenEdge_treeComplementBijection (n : ℕ) (G T : FiniteSimpleGraphEdgeData n)
    (hTG : T.edges ⊆ G.edges) (hTree : FiniteTreeEdgeData T) (root : Fin n) :
    Function.Bijective
      (fun A : {A : Finset (Sym2 (Fin n)) // IsEvenEdgeSubsetOfData n G A} =>
        (⟨A.1 ∩ (G.edges \ T.edges), Finset.inter_subset_right⟩ :
          {C : Finset (Sym2 (Fin n)) // C ⊆ G.edges \ T.edges})) := by
  classical
  constructor
  · -- "claim_even_edge_subset_tree_complement_injective より A = B".
    intro A B h
    apply Subtype.ext
    exact evenEdgeSubset_treeComplement_injective n G T hTree hTG
      A.1 B.1 A.2 B.2 (congrArg Subtype.val h)
  · -- "claim_even_edge_tree_extension より偶辺集合 A が存在して ρ(A) = C".
    intro C
    obtain ⟨A, hA, _⟩ := evenEdge_treeExtension n G T hTG hTree root C.1 C.2
    refine ⟨⟨A, hA.1⟩, ?_⟩
    apply Subtype.ext
    exact hA.2

end Ising2DLambda.Tools
