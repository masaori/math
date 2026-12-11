import Ising2DLambda.Tools.FiniteRootedDescent
import Ising2DLambda.Tools.InducedTreeLeafStep
import Ising2DLambda.Tools.InducedTreeRemoveLeaf

namespace Ising2DLambda.Tools

/-- On the whole vertex set the induced graph is the graph itself, with its vertices renumbered
by `Fintype.equivFin`. -/
theorem finiteTreeEdgeData_inducedSubgraph_univ {n : ℕ} (T : FiniteSimpleGraphEdgeData n)
    (hT : FiniteTreeEdgeData T) :
    FiniteTreeEdgeData (FiniteInducedSubgraphEdgeData T Finset.univ) := by
  classical
  let e : (Finset.univ : Finset (Fin n)) ≃ Fin (Fintype.card (Finset.univ : Finset (Fin n))) :=
    Fintype.equivFin _
  let ψ : Fin n ≃ Fin (Fintype.card (Finset.univ : Finset (Fin n))) :=
    (Equiv.subtypeUnivEquiv (fun v => Finset.mem_univ v)).symm.trans e
  refine finiteTreeEdgeData_of_equiv T _ ψ ?_ hT
  intro i j
  rw [finiteInducedSubgraphEdgeData_mem_edges]
  simp [ψ, e]

/-- The paper's statement `claim_even_edge_tree_leaf_induction`: for a spanning tree with edge set
`F ⊆ E` of a connected graph and a root `o`, every `C ⊆ E \ F` is `A ∩ (E \ F)` for an edge set
`A ⊆ E` that is even at every vertex other than the root.  The invariant `P(U, A)` is kept while
non-root leaves of the induced tree `T[U]` are removed one at a time. -/
theorem evenEdge_treeLeafInduction (n : ℕ) (G T : FiniteSimpleGraphEdgeData n)
    (hTG : T.edges ⊆ G.edges) (hTree : FiniteTreeEdgeData T)
    (root : Fin n)
    (C : Finset (Sym2 (Fin n)))
    (hC : C ⊆ G.edges \ T.edges) :
    ∃ A : Finset (Sym2 (Fin n)), A ⊆ G.edges ∧
      A ∩ (G.edges \ T.edges) = C ∧
      ∀ w : Fin n, w ≠ root → edgeParity n A w = 0 := by
  classical
  -- "操作中は ... という条件を P(U, A) と書いて保つ".
  let P : Finset (Fin n) → Finset (Sym2 (Fin n)) → Prop :=
    fun U A => root ∈ U ∧
      FiniteTreeEdgeData (FiniteInducedSubgraphEdgeData T U) ∧
      A ⊆ G.edges ∧
      (∀ f ∈ A, f ∈ T.edges → ∃ w ∈ f, w ∉ U) ∧
      (∀ w : Fin n, w ∉ U → edgeParity n A w = 0) ∧
      A ∩ (G.edges \ T.edges) = C
  have hroot : ∀ U A, P U A → root ∈ U := by
    intro U A h
    exact h.1
  have hstep : ∀ U A, P U A → U ≠ {root} →
      ∃ v B, v ∈ U ∧ v ≠ root ∧ P (U.erase v) B := by
    intro U A hP hsingle
    obtain ⟨hr, ht, hAE, hi, hp, ho⟩ := hP
    have htwo : 2 ≤ U.card := by
      by_contra hnot
      have hle : U.card ≤ 1 := by omega
      have hcard : U.card = 1 := by
        have hpos : 0 < U.card := Finset.card_pos.mpr ⟨root, hr⟩
        omega
      obtain ⟨v, hv⟩ := Finset.card_eq_one.mp hcard
      have hvr : v = root := by
        have : root ∈ ({v} : Finset (Fin n)) := hv ▸ hr
        have hrv : root = v := by simpa using this
        exact hrv.symm
      exact hsingle (hv.trans (by simp [hvr]))
    let r : {w : Fin n // w ∈ U} := ⟨root, hr⟩
    -- "|U| > 1 なら、claim_induced_tree_leaf_step により根でない葉 v と選択辺集合 A' がある".
    obtain ⟨leaf, parent, B, hne, hadj, hleaf, _, hBE, hBp, hBi, hBo⟩ :=
      inducedTree_leafStep n G T hTG U htwo ht r A hAE hi hp
    -- "claim_induced_tree_remove_chosen_leaf により T[U \ {v}] も根を含む木である".
    have hrootErase :=
      inducedTree_removeLeaf n T U ht r leaf parent hne.symm hadj hleaf
    refine ⟨leaf.1, B, leaf.2, ?_, hrootErase.1, hrootErase.2,
      hBE, hBi, hBp, ?_⟩
    · intro heq
      exact hne (Subtype.ext heq)
    · exact hBo.trans ho
  -- "初期状態では T[V] = T で、C ∩ F = ∅ であり、処理済みの頂点はいないので P(V, C)".
  have hinit : P Finset.univ C := by
    refine ⟨Finset.mem_univ _, ?_, hC.trans (Finset.sdiff_subset), ?_, ?_, ?_⟩
    · exact finiteTreeEdgeData_inducedSubgraph_univ T hTree
    · intro f hf hfT
      exact False.elim ((Finset.mem_sdiff.mp (hC hf)).2 hfT)
    · intro w hw
      exact False.elim (hw (Finset.mem_univ _))
    · exact Finset.inter_eq_left.mpr hC
  -- "claim_finite_rooted_descent により有限回で U = {o} となる".
  obtain ⟨A, hfinal⟩ :=
    finiteRootedDescent n root P hroot hstep Finset.univ C hinit
  refine ⟨A, hfinal.2.2.1, hfinal.2.2.2.2.2, ?_⟩
  intro w hw
  exact hfinal.2.2.2.2.1 w (by simpa [hw])

end Ising2DLambda.Tools
