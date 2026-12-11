import Ising2DLambda.Tools.TreeInduceRemoveLeaf

namespace Ising2DLambda.Tools

/-- The paper's statement `claim_induced_tree_remove_chosen_leaf`: if the induced graph `T[U]`
is a tree and `v ∈ U \ {o}` is a leaf of it with neighbour `p`, then `T[U \ {v}]` is a tree
containing the root.  `claim_tree_induce_remove_leaf` is applied to the tree `T[U]` (vertices
numbered by `Fintype.equivFin`); the graph it leaves is `T[U \ {v}]` up to renumbering, since
an edge of either is an edge of `T` whose two endpoints lie in `U` and differ from `v`. -/
theorem inducedTree_removeLeaf (n : ℕ) (T : FiniteSimpleGraphEdgeData n)
    (U : Finset (Fin n))
    (hTree : FiniteTreeEdgeData (FiniteInducedSubgraphEdgeData T U))
    (root leaf parent : {w : Fin n // w ∈ U}) (hroot : root ≠ leaf)
    (hadj : s(leaf.1, parent.1) ∈ T.edges)
    (hleaf : ∀ w : {w : Fin n // w ∈ U}, s(leaf.1, w.1) ∈ T.edges → w = parent) :
    root.1 ∈ U.erase leaf.1 ∧
      FiniteTreeEdgeData (FiniteInducedSubgraphEdgeData T (U.erase leaf.1)) := by
  classical
  let H := FiniteInducedSubgraphEdgeData T U
  let e : U ≃ Fin (Fintype.card U) := Fintype.equivFin U
  have hH : ∀ i j : Fin (Fintype.card U),
      s(i, j) ∈ H.edges ↔ s((e.symm i).1, (e.symm j).1) ∈ T.edges :=
    finiteInducedSubgraphEdgeData_mem_edges T U
  -- "claim_tree_induce_remove_leaf を木 T[U] と葉 v に適用する".
  have hremoved := (tree_induce_remove_leaf (Fintype.card U) H hTree (e root) (e leaf) (e parent)
    (fun h => hroot (e.injective h))
    ((hH _ _).mpr (by simpa using hadj))
    (fun w hw => by
      have hw' : s(leaf.1, (e.symm w).1) ∈ T.edges := by simpa using (hH _ _).mp hw
      rw [← hleaf (e.symm w) hw', Equiv.apply_symm_apply])).2
  -- "残った辺集合は {e ∈ F : e ⊆ U, v ∉ e} であり、T[U'] に等しい".
  let W : Finset (Fin (Fintype.card U)) := Finset.univ.erase (e leaf)
  let U' : Finset (Fin n) := U.erase leaf.1
  let e₁ : W ≃ Fin (Fintype.card W) := Fintype.equivFin W
  let e₂ : U' ≃ Fin (Fintype.card U') := Fintype.equivFin U'
  have hmemW : ∀ w : U', e ⟨w.1, (Finset.mem_erase.mp w.2).2⟩ ∈ W := by
    intro w
    refine Finset.mem_erase.mpr ⟨fun h => ?_, Finset.mem_univ _⟩
    have := congrArg Subtype.val (e.injective h)
    exact (Finset.mem_erase.mp w.2).1 this
  have hmemU' : ∀ i : W, (e.symm i.1).1 ∈ U' := by
    intro i
    refine Finset.mem_erase.mpr ⟨fun h => ?_, (e.symm i.1).2⟩
    have hi := (Finset.mem_erase.mp i.2).1
    exact hi (by rw [← Subtype.ext h, Equiv.apply_symm_apply])
  let mid : W ≃ U' := {
    toFun i := ⟨(e.symm i.1).1, hmemU' i⟩
    invFun w := ⟨e ⟨w.1, (Finset.mem_erase.mp w.2).2⟩, hmemW w⟩
    left_inv i := by
      apply Subtype.ext
      simp
    right_inv w := by
      apply Subtype.ext
      simp }
  let ψ : Fin (Fintype.card W) ≃ Fin (Fintype.card U') := (e₁.symm.trans mid).trans e₂
  have hψ : ∀ i j : Fin (Fintype.card W),
      s(i, j) ∈ (FiniteInducedSubgraphEdgeData H W).edges ↔
        s(ψ i, ψ j) ∈ (FiniteInducedSubgraphEdgeData T U').edges := by
    intro i j
    rw [finiteInducedSubgraphEdgeData_mem_edges, hH, finiteInducedSubgraphEdgeData_mem_edges]
    simp [ψ, mid, e₁, e₂]
  -- "o ∈ U' = U \ {v}（∵ o ∈ U かつ o ≠ v）".
  exact ⟨Finset.mem_erase.mpr ⟨fun h => hroot (Subtype.ext h), root.2⟩,
    finiteTreeEdgeData_of_equiv _ _ ψ hψ hremoved⟩

end Ising2DLambda.Tools
