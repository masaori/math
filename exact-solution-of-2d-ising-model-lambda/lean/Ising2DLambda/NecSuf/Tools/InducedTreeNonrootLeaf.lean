import Ising2DLambda.NecSuf.Tools.FiniteTreeEdgeSet
import Ising2DLambda.NecSuf.Tools.RootedTreeHasNonrootLeaf

namespace Ising2DLambda.NecSuf.Tools

/-- The steps of the concrete proof: the leaf theorem `rootedTreeEdgeData_has_nonrootLeaf` is
applied to the induced tree on `U`, whose vertices are the elements of `U`; an edge of the
induced tree is an edge of `T` between elements of `U`.  `noLoops` is needed by the leaf
theorem, and `2 ≤ U.card` gives the two distinct vertices joined by a path. -/
theorem inducedTreeEdgeSet_has_nonrootLeaf {V : Type*} [DecidableEq V]
    (T : Finset (Sym2 V)) (noLoops : ∀ v : V, s(v, v) ∉ T)
    (U : Finset V) (hU : 2 ≤ U.card)
    (hTree : IsTreeEdgeSet (inducedEdgeSet T U))
    (root : {w : V // w ∈ U}) :
    ∃ leaf parent : {w : V // w ∈ U}, leaf ≠ root ∧
      s(leaf.1, parent.1) ∈ T ∧
      ∀ w : {w : V // w ∈ U}, s(leaf.1, w.1) ∈ T → w = parent := by
  classical
  have hedge : ∀ i j : {w : V // w ∈ U},
      s(i, j) ∈ inducedEdgeSet T U ↔ s(i.1, j.1) ∈ T :=
    mem_inducedEdgeSet T U
  have hnoLoops : ∀ v : {w : V // w ∈ U}, s(v, v) ∉ inducedEdgeSet T U :=
    fun v hv => noLoops v.1 ((hedge v v).mp hv)
  -- Two distinct vertices of the induced tree and the path between them.
  have hcard : 1 < Fintype.card {w : V // w ∈ U} := by simp; omega
  obtain ⟨a, b, hab⟩ := Fintype.exists_pair_of_one_lt_card hcard
  obtain ⟨Q, hQchain, hQnodup, hQa, hQb⟩ := hTree.1 a b
  obtain ⟨leaf, parent, hleaf, hadj, hunique⟩ :=
    rootedTreeEdgeData_has_nonrootLeaf (inducedEdgeSet T U) hnoLoops hTree.2
      ⟨a, b, Q, hab, hQchain, hQnodup, hQa, hQb⟩ root
  exact ⟨leaf, parent, hleaf, (hedge leaf parent).mp hadj,
    fun w hw => hunique w ((hedge leaf w).mpr hw)⟩

end Ising2DLambda.NecSuf.Tools
