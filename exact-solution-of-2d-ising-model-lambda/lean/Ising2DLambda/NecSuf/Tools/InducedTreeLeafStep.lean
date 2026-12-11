import Ising2DLambda.NecSuf.Tools.InducedTreeNonrootLeaf
import Ising2DLambda.NecSuf.Tools.EvenEdgeLeafStep
import Ising2DLambda.NecSuf.Tools.RootedLeafEdge

namespace Ising2DLambda.NecSuf.Tools

/-- The steps of the concrete proof on any finite vertex type: a non-root leaf of the induced
tree on `U` and its neighbour give a tree edge with both ends in `U`, which is unselected, and
one leaf step keeps the edge selection and the parity of the processed vertices.  `noLoops`
of the tree edges is used by the leaf theorem. -/
theorem inducedTree_leafStep {V : Type*} [Fintype V] [DecidableEq V]
    (G T : Finset (Sym2 V)) (noLoops : ∀ v : V, s(v, v) ∉ T)
    (hTG : T ⊆ G) (U : Finset V) (hU : 2 ≤ U.card)
    (hTree : IsTreeEdgeSet (inducedEdgeSet T U))
    (root : {w : V // w ∈ U}) (A : Finset (Sym2 V))
    (hAE : A ⊆ G)
    (hinside : ∀ f ∈ A, f ∈ T → ∃ w ∈ f, w ∉ U)
    (hprocessed : ∀ w : V, w ∉ U →
      incidenceParity (fun w f => w ∈ f) A w = 0) :
    ∃ (leaf parent : {w : V // w ∈ U}) (A' : Finset (Sym2 V)),
      leaf ≠ root ∧
      s(leaf.1, parent.1) ∈ T ∧
      (∀ w : {w : V // w ∈ U}, s(leaf.1, w.1) ∈ T → w = parent) ∧
      s(leaf.1, parent.1) ∉ A ∧
      A' ⊆ G ∧
      (∀ w : V, w ∉ U.erase leaf.1 →
        incidenceParity (fun w f => w ∈ f) A' w = 0) ∧
      (∀ f ∈ A', f ∈ T → ∃ w ∈ f, w ∉ U.erase leaf.1) ∧
      A' ∩ (G \ T) = A ∩ (G \ T) := by
  classical
  -- A non-root leaf of the induced tree and its unique neighbour.
  obtain ⟨leaf, parent, hleaf, hadj, hunique⟩ :=
    inducedTreeEdgeSet_has_nonrootLeaf T noLoops U hU hTree root
  -- The leaf edge lies in `F ⊆ E` and both of its ends lie in `U`.
  let e : Sym2 V := s(leaf.1, parent.1)
  have heT : e ∈ T := hadj
  have heG : e ∈ G := hTG heT
  have heU : ∀ w : V, w ∈ e → w ∈ U := by
    intro w hw
    rcases Sym2.mem_iff.mp hw with rfl | rfl
    · exact leaf.2
    · exact parent.2
  -- An edge of `F` with both ends unprocessed is unselected.
  have hnotA : e ∉ A :=
    unprocessedEdge_unselected (fun w f => w ∈ f) A T (U : Set V) e hinside heT heU
  -- One leaf step at the leaf `v ∈ e`.
  have hve : leaf.1 ∈ e := by simp [e]
  obtain ⟨A', hA'E, _, hA'processed, hA'inside, hA'outside, _⟩ :=
    incidenceParity_leafStep (fun w f => w ∈ f)
      A G T (U : Set V) leaf.1 e
      hve heU heT heG hAE hinside hprocessed
  refine ⟨leaf, parent, A', hleaf, hadj, hunique, hnotA,
    hA'E, ?_, ?_, hA'outside⟩
  · intro w hw
    apply hA'processed w
    intro hwU
    exact hw (Finset.mem_erase.mpr ⟨hwU.2, hwU.1⟩)
  · intro f hf hfT
    obtain ⟨w, hwf, hw⟩ := hA'inside f hf hfT
    refine ⟨w, hwf, ?_⟩
    intro hwErase
    obtain ⟨hne, hU⟩ := Finset.mem_erase.mp hwErase
    exact hw ⟨hU, hne⟩

end Ising2DLambda.NecSuf.Tools
