import Ising2DLambda.Tools.FiniteInducedSubgraphEdgeData
import Ising2DLambda.Tools.RootedTreeHasNonrootLeaf

namespace Ising2DLambda.Tools

/-- The paper's statement `claim_induced_tree_nonroot_leaf`: if the induced graph on the
unprocessed vertices `U` (`|U| ≥ 2`) is a tree containing the root `o`, it has a leaf `v ≠ o`.
The leaf theorem `claim_rooted_tree_nonroot_leaf` is applied to the induced tree, whose
vertices are the elements of `U` numbered by `Fintype.equivFin`; an edge of the induced tree
is an edge of `T` whose two endpoints lie in `U`. -/
theorem inducedTree_has_nonrootLeaf (n : ℕ) (T : FiniteSimpleGraphEdgeData n)
    (U : Finset (Fin n)) (hU : 2 ≤ U.card)
    (hTree : FiniteTreeEdgeData (FiniteInducedSubgraphEdgeData T U))
    (root : {w : Fin n // w ∈ U}) :
    ∃ leaf parent : {w : Fin n // w ∈ U}, leaf ≠ root ∧
      s(leaf.1, parent.1) ∈ T.edges ∧
      ∀ w : {w : Fin n // w ∈ U}, s(leaf.1, w.1) ∈ T.edges → w = parent := by
  classical
  let e : {w : Fin n // w ∈ U} ≃ Fin (Fintype.card {w : Fin n // w ∈ U}) := Fintype.equivFin _
  -- An edge of the induced tree is an edge of `T` between the corresponding elements of `U`.
  have hedge : ∀ i j : Fin (Fintype.card {w : Fin n // w ∈ U}),
      s(i, j) ∈ (FiniteInducedSubgraphEdgeData T U).edges ↔
        s((e.symm i).1, (e.symm j).1) ∈ T.edges := by
    intro i j
    simp [FiniteInducedSubgraphEdgeData, e]
  have hcard : 2 ≤ Fintype.card {w : Fin n // w ∈ U} := by simpa using hU
  obtain ⟨leaf, parent, hleaf, hadj, hunique⟩ :=
    rootedTree_has_nonrootLeaf (Fintype.card {w : Fin n // w ∈ U}) hcard
      (FiniteInducedSubgraphEdgeData T U) hTree (e root)
  refine ⟨e.symm leaf, e.symm parent, ?_, (hedge leaf parent).mp hadj, ?_⟩
  · intro h
    exact hleaf (by rw [← h, Equiv.apply_symm_apply])
  · intro w hw
    have hw' : s(leaf, e w) ∈ (FiniteInducedSubgraphEdgeData T U).edges := by
      rw [hedge, Equiv.symm_apply_apply]
      exact hw
    rw [← hunique (e w) hw', Equiv.symm_apply_apply]

end Ising2DLambda.Tools
