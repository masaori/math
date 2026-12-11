import Ising2DLambda.NecSuf.Tools.EvenEdgeTreeExtension

namespace Ising2DLambda.NecSuf.Tools

/-- The steps of the concrete proof on any finite vertex type: injectivity from the tree
complement, surjectivity from the unique extension.  `noLoops` of `E` is used by the
extension. -/
theorem evenEdge_treeComplementBijection {V : Type*} [Fintype V] [DecidableEq V]
    (G T : Finset (Sym2 V)) (noLoops : ∀ v : V, s(v, v) ∉ G)
    (hTG : T ⊆ G) (hTree : IsTreeEdgeSet T) (root : V) :
    Function.Bijective
      (fun A : {A : Finset (Sym2 V) //
          A ⊆ G ∧ IsEvenIncidence (fun v e => v ∈ e) A} =>
        (⟨A.1 ∩ (G \ T), Finset.inter_subset_right⟩ :
          {C : Finset (Sym2 V) // C ⊆ G \ T})) := by
  classical
  have hnoLoopsT : ∀ v : V, s(v, v) ∉ T := fun v hv => noLoops v (hTG hv)
  constructor
  · -- The injectivity.
    intro A B h
    apply Subtype.ext
    exact evenIncidenceSubset_treeComplement_injective
      (fun v e => v ∈ e) G T A.1 B.1
      A.2 B.2 (treeEdgeSet_subset_leaf T hnoLoopsT hTree) (congrArg Subtype.val h)
  · -- The extension gives an even edge set `A` with `ρ(A) = C`.
    intro C
    obtain ⟨A, hA, _⟩ := evenEdge_treeExtension G T noLoops hTG hTree root C.1 C.2
    refine ⟨⟨A, hA.1⟩, ?_⟩
    apply Subtype.ext
    exact hA.2

end Ising2DLambda.NecSuf.Tools
