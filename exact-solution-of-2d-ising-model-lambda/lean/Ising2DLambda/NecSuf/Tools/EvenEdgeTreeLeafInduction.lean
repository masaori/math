import Ising2DLambda.NecSuf.Tools.FiniteRootedDescent
import Ising2DLambda.NecSuf.Tools.InducedTreeLeafStep
import Ising2DLambda.NecSuf.Tools.InducedTreeRemoveLeaf

namespace Ising2DLambda.NecSuf.Tools

/-- The steps of the concrete proof on any finite vertex type: the invariant `P(U, A)` is kept
while non-root leaves of the induced tree on `U` are removed one at a time, and finite descent
ends at `U = {root}`.  Of the spanning tree only the tree condition on its edges, `F ⊆ E`, and
`noLoops` of `F` (used by the leaf theorem) are used. -/
theorem evenEdge_treeLeafInduction {V : Type*} [Fintype V] [DecidableEq V]
    (G T : Finset (Sym2 V)) (noLoops : ∀ v : V, s(v, v) ∉ T)
    (hTG : T ⊆ G) (hTree : IsTreeEdgeSet T)
    (root : V) (C : Finset (Sym2 V))
    (hC : C ⊆ G \ T) :
    ∃ A : Finset (Sym2 V), A ⊆ G ∧
      A ∩ (G \ T) = C ∧
      ∀ w : V, w ≠ root → incidenceParity (fun w f => w ∈ f) A w = 0 := by
  classical
  let P : Finset V → Finset (Sym2 V) → Prop :=
    fun U A => root ∈ U ∧
      IsTreeEdgeSet (inducedEdgeSet T U) ∧
      A ⊆ G ∧
      (∀ f ∈ A, f ∈ T → ∃ w ∈ f, w ∉ U) ∧
      (∀ w : V, w ∉ U → incidenceParity (fun w f => w ∈ f) A w = 0) ∧
      A ∩ (G \ T) = C
  have hstep : ∀ U A, P U A → U ≠ {root} →
      ∃ v B, v ∈ U ∧ P (U.erase v) B := by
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
        have hm : root ∈ ({v} : Finset V) := hv ▸ hr
        have hrv : root = v := by simpa using hm
        exact hrv.symm
      exact hsingle (hv.trans (by simp [hvr]))
    let r : {w : V // w ∈ U} := ⟨root, hr⟩
    -- A non-root leaf and the selection after one leaf step.
    obtain ⟨leaf, parent, B, hne, _, hleaf, _, hBE, hBp, hBi, hBo⟩ :=
      inducedTree_leafStep G T noLoops hTG U htwo ht r A hAE hi hp
    -- The induced graph on `U \ {v}` is again a tree containing the root.
    have hrootErase :=
      inducedTree_removeLeaf T U ht r leaf parent hne.symm hleaf
    exact ⟨leaf.1, B, leaf.2, hrootErase.1, hrootErase.2,
      hBE, hBi, hBp, hBo.trans ho⟩
  -- The initial state is `P(V, C)`.
  have hinit : P Finset.univ C := by
    refine ⟨Finset.mem_univ _, isTreeEdgeSet_inducedEdgeSet_univ T hTree,
      hC.trans (Finset.sdiff_subset), ?_, ?_, Finset.inter_eq_left.mpr hC⟩
    · intro f hf hfT
      exact False.elim ((Finset.mem_sdiff.mp (hC hf)).2 hfT)
    · intro w hw
      exact False.elim (hw (Finset.mem_univ _))
  obtain ⟨A, hfinal⟩ :=
    finiteRootedDescent root P hstep Finset.univ C hinit
  refine ⟨A, hfinal.2.2.1, hfinal.2.2.2.2.2, ?_⟩
  intro w hw
  exact hfinal.2.2.2.2.1 w (by simpa [hw])

end Ising2DLambda.NecSuf.Tools
