import Ising2DLambda.Tools.EvenEdgeTreeComplementBijection
import Ising2DLambda.Tools.FiniteSimpleGraphFromNecSuf
import Ising2DLambda.NecSuf.Tools.EvenEdgeTreeComplementBijection

namespace Ising2DLambda.Tools

/-- The bridge used by the derivations: the paper's tree condition on the edge set gives
mathlib's tree condition for the adjacency graph, which the necessary-and-sufficient versions
assume. -/
theorem finiteTreeEdgeData_isTree_necSuf {n : ℕ} (T : FiniteSimpleGraphEdgeData n)
    (hT : FiniteTreeEdgeData T) : T.toSimpleGraph.IsTree := by
  obtain ⟨⟨hne, hpaths⟩, hcycles⟩ := (finiteTreeEdgeData_iff T).mp hT
  refine { connected := ?_, isAcyclic := ?_ }
  · refine { preconnected := ?_, nonempty := hne }
    intro u v
    exact (hpaths u v).some.1.reachable
  · intro u p hp
    exact hcycles u ⟨⟨p, hp⟩⟩

/-- The necessary and sufficient version, stated for an adjacency relation on any finite vertex
type, specializes to the graph on `Fin n` whose adjacency is membership in the edge set. -/
theorem evenEdge_treeComplementBijection_from_necSuf (n : ℕ)
    (G T : FiniteSimpleGraphEdgeData n)
    (hTG : T.edges ⊆ G.edges) (hTree : FiniteTreeEdgeData T) (root : Fin n) :
    Function.Bijective
      (fun A : {A : Finset (Sym2 (Fin n)) // IsEvenEdgeSubsetOfData n G A} =>
        (⟨A.1 ∩ (G.edges \ T.edges), Finset.inter_subset_right⟩ :
          {C : Finset (Sym2 (Fin n)) // C ⊆ G.edges \ T.edges})) := by
  classical
  have hle : T.toSimpleGraph ≤ G.toSimpleGraph :=
    (FiniteSimpleGraphEdgeData.toSimpleGraph_le_iff T G).mpr hTG
  have hIsTree : T.toSimpleGraph.IsTree := finiteTreeEdgeData_isTree_necSuf T hTree
  have h := Ising2DLambda.NecSuf.Tools.evenEdge_treeComplementBijection
    G.toSimpleGraph T.toSimpleGraph hle hIsTree root
  have hG : G.toSimpleGraph.edgeFinset = G.edges := G.edgeFinset_toSimpleGraph
  have hT : T.toSimpleGraph.edgeFinset = T.edges := T.edgeFinset_toSimpleGraph
  -- The even edge subsets of `G` are those of the adjacency graph, with the same edges.
  let eA : {A : Finset (Sym2 (Fin n)) // IsEvenEdgeSubsetOfData n G A} ≃
      {A : Finset (Sym2 (Fin n)) // A ⊆ G.toSimpleGraph.edgeFinset ∧
        Ising2DLambda.NecSuf.Tools.IsEvenIncidence (fun v e => v ∈ e) A} :=
    Equiv.subtypeEquivRight (fun A => by
      simp only [IsEvenEdgeSubsetOfData, IsEvenEdgeSet, edgeParity,
        Ising2DLambda.NecSuf.Tools.IsEvenIncidence, Ising2DLambda.NecSuf.Tools.incidenceParity, hG])
  let eC : {C : Finset (Sym2 (Fin n)) //
        C ⊆ G.toSimpleGraph.edgeFinset \ T.toSimpleGraph.edgeFinset} ≃
      {C : Finset (Sym2 (Fin n)) // C ⊆ G.edges \ T.edges} :=
    Equiv.subtypeEquivRight (fun C => by rw [hG, hT])
  have hcomp := eC.bijective.comp (h.comp eA.bijective)
  convert hcomp using 1
  funext A
  apply Subtype.ext
  simp [eA, eC, hG, hT]

end Ising2DLambda.Tools
