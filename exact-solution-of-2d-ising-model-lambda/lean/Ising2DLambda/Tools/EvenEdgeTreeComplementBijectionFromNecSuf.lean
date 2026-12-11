import Ising2DLambda.Tools.EvenEdgeTreeComplementBijection
import Ising2DLambda.NecSuf.Tools.EvenEdgeTreeComplementBijection

namespace Ising2DLambda.Tools

/-- The paper's tree condition on the numbered vertices gives the tree condition of the
necessary and sufficient versions: the length index of a path and the nonemptiness of the
vertex set are dropped, and the cycle condition is the same. -/
theorem finiteTreeEdgeData_isTreeEdgeSet_necSuf {n : ℕ} (T : FiniteSimpleGraphEdgeData n)
    (hT : FiniteTreeEdgeData T) : Ising2DLambda.NecSuf.Tools.IsTreeEdgeSet T.edges := by
  obtain ⟨⟨_, hpaths⟩, hcycles⟩ := hT
  refine ⟨?_, ?_⟩
  · intro u v
    obtain ⟨_, l, hpath, hu, hv⟩ := hpaths u v
    exact ⟨l, hpath.2.1, hpath.2.2, hu, hv⟩
  · intro u hcycle
    exact hcycles u hcycle

/-- The necessary and sufficient version, stated for an edge set on any finite vertex type,
specializes to the numbered vertices `Fin n` and the edge set of `G`. -/
theorem evenEdge_treeComplementBijection_from_necSuf (n : ℕ)
    (G T : FiniteSimpleGraphEdgeData n)
    (hTG : T.edges ⊆ G.edges) (hTree : FiniteTreeEdgeData T) (root : Fin n) :
    Function.Bijective
      (fun A : {A : Finset (Sym2 (Fin n)) // IsEvenEdgeSubsetOfData n G A} =>
        (⟨A.1 ∩ (G.edges \ T.edges), Finset.inter_subset_right⟩ :
          {C : Finset (Sym2 (Fin n)) // C ⊆ G.edges \ T.edges})) := by
  classical
  have h := Ising2DLambda.NecSuf.Tools.evenEdge_treeComplementBijection
    G.edges T.edges G.noLoops hTG (finiteTreeEdgeData_isTreeEdgeSet_necSuf T hTree) root
  -- The even edge subsets of `G` are the even-incidence subsets of its edge set.
  let eA : {A : Finset (Sym2 (Fin n)) // IsEvenEdgeSubsetOfData n G A} ≃
      {A : Finset (Sym2 (Fin n)) // A ⊆ G.edges ∧
        Ising2DLambda.NecSuf.Tools.IsEvenIncidence (fun v e => v ∈ e) A} :=
    Equiv.subtypeEquivRight (fun A => by
      simp only [IsEvenEdgeSubsetOfData, IsEvenEdgeSet, edgeParity,
        Ising2DLambda.NecSuf.Tools.IsEvenIncidence, Ising2DLambda.NecSuf.Tools.incidenceParity])
  have hcomp := h.comp eA.bijective
  convert hcomp using 1
  funext A
  rfl

end Ising2DLambda.Tools
