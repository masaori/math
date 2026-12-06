import Ising2DLambda.Tools.FiniteInducedSubgraphEdgeData
import Ising2DLambda.Tools.TreeInduceRemoveLeaf

namespace Ising2DLambda.Tools

/-- Removing the chosen leaf from the unprocessed vertex set preserves its induced tree. -/
theorem inducedTree_removeLeaf (n : ℕ) (T : SimpleGraph (Fin n))
    [DecidableRel T.Adj] (U : Finset (Fin n))
    (hTree : FiniteTreeEdgeData
      (FiniteInducedSubgraphEdgeData (FiniteSimpleGraphEdgeData.ofSimpleGraph T) U))
    (root leaf parent : {w : Fin n // w ∈ U}) (hroot : root ≠ leaf)
    (hadj : (FiniteInducedSubgraph T (U : Set (Fin n))).Adj leaf parent)
    (hleaf : ∀ w : {w : Fin n // w ∈ U},
      (FiniteInducedSubgraph T (U : Set (Fin n))).Adj leaf w → w = parent) :
    root.1 ∈ U.erase leaf.1 ∧
      FiniteTreeEdgeData
        (FiniteInducedSubgraphEdgeData (FiniteSimpleGraphEdgeData.ofSimpleGraph T) (U.erase leaf.1)) := by
  classical
  let H := T.induce (U : Set (Fin n))
  have hTree' : (H.induce ({leaf}ᶜ : Set {w : Fin n // w ∈ U})).IsTree :=
    (tree_induce_remove_leaf H
      ((finiteTreeEdgeData_inducedSubgraph_iff_isTree T U).mp hTree) root leaf parent hroot hadj hleaf).2
  have hrootErase : root.1 ∈ U.erase leaf.1 := by
    exact Finset.mem_erase.mpr ⟨fun h => hroot (Subtype.ext h), root.2⟩
  let e : {w : Fin n // w ∈ U.erase leaf.1} ≃
      {w : {w : Fin n // w ∈ U} // w ≠ leaf} := {
    toFun w := ⟨⟨w.1, (Finset.mem_erase.mp w.2).2⟩,
      fun h => (Finset.mem_erase.mp w.2).1 (congrArg Subtype.val h)⟩
    invFun w := ⟨w.1.1, Finset.mem_erase.mpr
      ⟨fun h => w.2 (Subtype.ext h), w.1.2⟩⟩
    left_inv w := by cases w; rfl
    right_inv w := by cases w with | mk w hw => cases w; rfl
  }
  let iso : T.induce (U.erase leaf.1 : Set (Fin n)) ≃g
      (FiniteInducedSubgraph T (U : Set (Fin n))).induce ({leaf}ᶜ) := {
    __ := e
    map_rel_iff' := by intro a b; rfl
  }
  exact ⟨hrootErase, (finiteTreeEdgeData_inducedSubgraph_iff_isTree T (U.erase leaf.1)).mpr
    (iso.isTree_iff.mpr hTree')⟩

end Ising2DLambda.Tools
