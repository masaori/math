import Ising2DLambda.NecSuf.Tools.TreeInduceRemoveLeaf

namespace Ising2DLambda.NecSuf.Tools

/-- The steps of the concrete proof: `tree_induce_remove_leaf` is applied to the induced tree
on `U`, and the graph it leaves is the graph induced on `U \ {v}` along the bijection that
forgets the membership in `U`.  Only decidable equality of the vertices is used; the induced
graph on the subtype of `U` needs no numbering. -/
theorem inducedTree_removeLeaf {V : Type*} [DecidableEq V]
    (T : Finset (Sym2 V)) (U : Finset V)
    (hTree : IsTreeEdgeSet (inducedEdgeSet T U))
    (root leaf parent : {w : V // w ∈ U}) (hroot : root ≠ leaf)
    (hleaf : ∀ w : {w : V // w ∈ U}, s(leaf.1, w.1) ∈ T → w = parent) :
    root.1 ∈ U.erase leaf.1 ∧ IsTreeEdgeSet (inducedEdgeSet T (U.erase leaf.1)) := by
  classical
  let H := inducedEdgeSet T U
  have hH : ∀ i j : {w : V // w ∈ U}, s(i, j) ∈ H ↔ s(i.1, j.1) ∈ T :=
    mem_inducedEdgeSet T U
  -- `tree_induce_remove_leaf` applied to the tree on `U` and the leaf `v`.
  have hremoved := (tree_induce_remove_leaf H hTree root leaf parent hroot
    (fun w hw => hleaf w ((hH _ _).mp hw))).2
  -- The remaining edges are those of `T` between vertices of `U \ {v}`.
  let W : Finset {w : V // w ∈ U} := Finset.univ.erase leaf
  let U' : Finset V := U.erase leaf.1
  have hmemU' : ∀ i : {i // i ∈ W}, i.1.1 ∈ U' := by
    intro i
    refine Finset.mem_erase.mpr ⟨fun h => ?_, i.1.2⟩
    exact (Finset.mem_erase.mp i.2).1 (Subtype.ext h)
  have hmemW : ∀ w : {w : V // w ∈ U'}, (⟨w.1, (Finset.mem_erase.mp w.2).2⟩ :
      {w : V // w ∈ U}) ∈ W := by
    intro w
    refine Finset.mem_erase.mpr ⟨fun h => ?_, Finset.mem_univ _⟩
    exact (Finset.mem_erase.mp w.2).1 (congrArg Subtype.val h)
  let mid : {i // i ∈ W} ≃ {w : V // w ∈ U'} := {
    toFun i := ⟨i.1.1, hmemU' i⟩
    invFun w := ⟨⟨w.1, (Finset.mem_erase.mp w.2).2⟩, hmemW w⟩
    left_inv i := rfl
    right_inv w := rfl }
  have hmid : ∀ i j : {i // i ∈ W},
      s(i, j) ∈ inducedEdgeSet H W ↔ s(mid i, mid j) ∈ inducedEdgeSet T U' := by
    intro i j
    rw [mem_inducedEdgeSet, hH, mem_inducedEdgeSet]
    rfl
  exact ⟨Finset.mem_erase.mpr ⟨fun h => hroot (Subtype.ext h), root.2⟩,
    isTreeEdgeSet_of_equiv _ _ mid hmid hremoved⟩

end Ising2DLambda.NecSuf.Tools
