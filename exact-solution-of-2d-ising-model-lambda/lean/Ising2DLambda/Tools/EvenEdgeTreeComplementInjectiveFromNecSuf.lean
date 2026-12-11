import Ising2DLambda.Tools.EvenEdgeTreeComplementInjective
import Ising2DLambda.NecSuf.Tools.EvenEdgeTreeComplementInjective
import Ising2DLambda.NecSuf.Tools.NonemptyTreeEdgeSubsetLeaf

namespace Ising2DLambda.Tools

/-- The concrete statement obtained by applying the necessary-and-sufficient version to the
numbered vertex set `Fin n`, with the incidence `v ∈ e`; the leaf of a nonempty tree edge subset
is supplied by the necessary-and-sufficient leaf theorem from the absence of loops and cycles. -/
theorem evenEdgeSubset_treeComplement_injective_from_necSuf (n : ℕ)
    (G T : FiniteSimpleGraphEdgeData n)
    (hT : FiniteTreeEdgeData T) (_hTG : T.edges ⊆ G.edges)
    (A B : Finset (Sym2 (Fin n)))
    (hA : IsEvenEdgeSubsetOfData n G A) (hB : IsEvenEdgeSubsetOfData n G B)
    (hsame : A ∩ (G.edges \ T.edges) = B ∩ (G.edges \ T.edges)) : A = B := by
  classical
  have hLeaf : ∀ D : Finset (Sym2 (Fin n)), D ⊆ T.edges → D.Nonempty →
      ∃ v : Fin n, ∃ e : Sym2 (Fin n), e ∈ D ∧ v ∈ e ∧
        ∀ f ∈ D, v ∈ f → f = e := by
    intro D hD hne
    obtain ⟨v, w, hvw, hunique⟩ :=
      Ising2DLambda.NecSuf.Tools.nonemptyTreeEdgeData_has_leaf T.edges T.noLoops
        (fun u ⟨m, vertices, hcycle, hu⟩ => hT.2 u ⟨m, vertices, hcycle, hu⟩) D hD hne
    refine ⟨v, s(v, w), hvw, Sym2.mem_mk_left v w, ?_⟩
    intro f hf hvf
    obtain ⟨u, rfl⟩ := Sym2.mem_iff_exists.mp hvf
    exact congrArg (fun u => s(v, u)) (hunique u hf)
  exact Ising2DLambda.NecSuf.Tools.evenIncidenceSubset_treeComplement_injective
    (fun v e => v ∈ e) G.edges T.edges A B
    ⟨hA.1, hA.2⟩ ⟨hB.1, hB.2⟩ hLeaf hsame

end Ising2DLambda.Tools
