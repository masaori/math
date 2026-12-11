import Ising2DLambda.NecSuf.Tools.EvenEdgeTreeLeafInduction
import Ising2DLambda.NecSuf.Tools.EvenEdgeRootParity
import Ising2DLambda.NecSuf.Tools.EvenEdgeTreeComplementInjective
import Ising2DLambda.NecSuf.Tools.NonemptyTreeEdgeSubsetLeaf

namespace Ising2DLambda.NecSuf.Tools

/-- The leaf of a nonempty set of tree edges, in the form the injectivity uses. -/
theorem treeEdgeSet_subset_leaf {V : Type*} [Fintype V] [DecidableEq V]
    (T : Finset (Sym2 V)) (noLoops : ∀ v : V, s(v, v) ∉ T) (hTree : IsTreeEdgeSet T) :
    ∀ D : Finset (Sym2 V), D ⊆ T → D.Nonempty →
      ∃ v : V, ∃ e : Sym2 V, e ∈ D ∧ v ∈ e ∧ ∀ f ∈ D, v ∈ f → f = e := by
  intro D hD hne
  obtain ⟨v, w, hvw, hunique⟩ :=
    nonemptyTreeEdgeData_has_leaf T noLoops hTree.2 D hD hne
  refine ⟨v, s(v, w), hvw, Sym2.mem_mk_left v w, ?_⟩
  intro f hf hvf
  obtain ⟨u, rfl⟩ := Sym2.mem_iff_exists.mp hvf
  exact congrArg (fun u => s(v, u)) (hunique u hf)

/-- The steps of the concrete proof on any finite vertex type: the leaf induction gives an edge
set even away from the root, the root parity makes it even at the root, and the injectivity
gives uniqueness.  `noLoops` of `E` is used: each edge has two distinct ends, so its total
incidence is even (and `F ⊆ E` inherits it for the leaf theorem). -/
theorem evenEdge_treeExtension {V : Type*} [Fintype V] [DecidableEq V]
    (G T : Finset (Sym2 V)) (noLoops : ∀ v : V, s(v, v) ∉ G)
    (hTG : T ⊆ G) (hTree : IsTreeEdgeSet T) (root : V)
    (C : Finset (Sym2 V)) (hC : C ⊆ G \ T) :
    ∃! A : Finset (Sym2 V),
      (A ⊆ G ∧ IsEvenIncidence (fun v e => v ∈ e) A) ∧ A ∩ (G \ T) = C := by
  classical
  have hnoLoopsT : ∀ v : V, s(v, v) ∉ T := fun v hv => noLoops v (hTG hv)
  -- The leaf induction: an edge set keeping `C` and even away from the root.
  obtain ⟨A, hAE, houtside, hother⟩ :=
    evenEdge_treeLeafInduction G T hnoLoopsT hTG hTree root C hC
  -- The root parity.
  have hedge : ∀ e ∈ A,
      (∑ v : V, if v ∈ e then (1 : ZMod 2) else 0) = 0 := by
    intro e he
    induction e using Sym2.ind with
    | _ a b =>
      have hab : a ≠ b := by
        intro h
        subst h
        exact noLoops a (hAE he)
      have hcard : (Finset.univ.filter (fun v : V => v = a ∨ v = b)).card = 2 := by
        have heq : Finset.univ.filter (fun v : V => v = a ∨ v = b) = {a, b} := by
          ext v
          simp [Finset.mem_filter]
        rw [heq]
        simp [hab]
      simpa [Sym2.mem_iff, hcard] using (show (2 : ZMod 2) = 0 by decide)
  have hroot := incidenceParity_root_of_other_even
    (fun v e => v ∈ e) A root hedge hother
  have hEven : A ⊆ G ∧ IsEvenIncidence (fun v e => v ∈ e) A := by
    refine ⟨hAE, ?_⟩
    intro w
    by_cases hw : w = root
    · simpa [hw] using hroot
    · exact hother w hw
  refine ⟨A, ⟨hEven, houtside⟩, ?_⟩
  -- The injectivity applied to `A` and `B`.
  intro B hB
  exact evenIncidenceSubset_treeComplement_injective
    (fun v e => v ∈ e) G T B A
    hB.1 hEven (treeEdgeSet_subset_leaf T hnoLoopsT hTree) (hB.2.trans houtside.symm)

end Ising2DLambda.NecSuf.Tools
