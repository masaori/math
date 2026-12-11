import Ising2DLambda.Tools.InducedTreeNonrootLeaf
import Ising2DLambda.Tools.RootedLeafEdge
import Ising2DLambda.Tools.EvenEdgeLeafStep

namespace Ising2DLambda.Tools

/-- The paper's statement `claim_induced_tree_leaf_step`: a non-root leaf `v` of the unprocessed
induced tree `T[U]` and its neighbour `p` give a leaf edge `{v, p} ∈ F` outside `A`, and one
leaf step yields `A'` preserving the edge selection and the parity of the processed vertices.
An edge of `T[U]` is an edge of `T` whose two endpoints lie in `U`. -/
theorem inducedTree_leafStep (n : ℕ) (G T : FiniteSimpleGraphEdgeData n)
    (hTG : T.edges ⊆ G.edges)
    (U : Finset (Fin n)) (hU : 2 ≤ U.card)
    (hTree : FiniteTreeEdgeData (FiniteInducedSubgraphEdgeData T U))
    (root : {w : Fin n // w ∈ U}) (A : Finset (Sym2 (Fin n)))
    (hAE : A ⊆ G.edges)
    (hinside : ∀ f ∈ A, f ∈ T.edges → ∃ w ∈ f, w ∉ U)
    (hprocessed : ∀ w : Fin n, w ∉ U → edgeParity n A w = 0) :
    ∃ (leaf parent : {w : Fin n // w ∈ U}) (A' : Finset (Sym2 (Fin n))),
      leaf ≠ root ∧
      s(leaf.1, parent.1) ∈ T.edges ∧
      (∀ w : {w : Fin n // w ∈ U}, s(leaf.1, w.1) ∈ T.edges → w = parent) ∧
      s(leaf.1, parent.1) ∉ A ∧
      A' ⊆ G.edges ∧
      (∀ w : Fin n, w ∉ U.erase leaf.1 → edgeParity n A' w = 0) ∧
      (∀ f ∈ A', f ∈ T.edges → ∃ w ∈ f, w ∉ U.erase leaf.1) ∧
      A' ∩ (G.edges \ T.edges) = A ∩ (G.edges \ T.edges) := by
  classical
  -- "claim_induced_tree_nonroot_leaf より T[U] の根でない葉 v とその唯一の隣接頂点 p を取る".
  obtain ⟨leaf, parent, hleaf, hadj, hunique⟩ :=
    inducedTree_has_nonrootLeaf n T U hU hTree root
  -- "def_finite_induced_subgraph と def_finite_spanning_tree より e_v ∈ F ⊆ E であり、
  -- 両端点は U に属する".
  let e : Sym2 (Fin n) := s(leaf.1, parent.1)
  have heT : e ∈ T.edges := hadj
  have heG : e ∈ G.edges := hTG heT
  have heU : ∀ w : Fin n, w ∈ e → w ∈ U := by
    intro w hw
    rcases Sym2.mem_iff.mp hw with rfl | rfl
    · exact leaf.2
    · exact parent.2
  -- "claim_unprocessed_tree_edge_unselected より e_v ∉ A".
  have hnotA : e ∉ A :=
    rootedLeafEdge_unselected n G T hTG U A hinside leaf parent hadj
  -- "v ∈ e_v なので、claim_even_edge_leaf_step_invariants を e = e_v に適用する".
  have hve : leaf.1 ∈ e := by simp [e]
  obtain ⟨A', hA'E, _, hA'processed, hA'inside, hA'outside, _⟩ :=
    evenEdge_leafStep n A G.edges T.edges U leaf.1 e
      hve heU heT heG hAE hinside hprocessed
  exact ⟨leaf, parent, A', hleaf, hadj, hunique, hnotA,
    hA'E, hA'processed, hA'inside, hA'outside⟩

end Ising2DLambda.Tools
