import Ising2DLambda.KacWard.CellGraphEvenEdgeBijection
import Ising2DLambda.Tools.EvenEdgeSymmDiff
import Mathlib.Tactic

namespace Ising2DLambda.KacWard

open Ising2DLambda.Tools

/-- A selected set of graph edges has the same incidence counts when its edges are
viewed as elements of the ambient edge type `Sym2 (Fin |𝒱□(S)|)`. -/
theorem cellGraphEdgeSubset_incidence_count (cells : Finset GridCell)
    (B : Finset (cellVertexGraph cells).edges)
    (i : Fin (cellVertices cells).card) :
    (B.filter (fun e => i ∈ e.1)).card =
      ((B.map ⟨Subtype.val, Subtype.val_injective⟩).filter (fun e => i ∈ e)).card := by
  have hmap :
      (B.filter (fun e => i ∈ e.1)).map ⟨Subtype.val, Subtype.val_injective⟩ =
        (B.map ⟨Subtype.val, Subtype.val_injective⟩).filter (fun e => i ∈ e) := by
    simp only [Finset.filter_map]
    rfl
  rw [← hmap]
  exact (Finset.card_map _).symm

/-- The number of selected edges containing a vertex, read modulo two, is the parity
`edgeParity` of the finite-graph chapter. -/
theorem even_incidence_iff_edgeParity (n : ℕ)
    (A : Finset (Sym2 (Fin n))) (v : Fin n) :
    Even (A.filter (fun edge => v ∈ edge)).card ↔ edgeParity n A v = 0 := by
  have hsum : edgeParity n A v = ((A.filter (fun edge => v ∈ edge)).card : ZMod 2) := by
    unfold edgeParity
    calc
      (∑ edge : Sym2 (Fin n), if edge ∈ A ∧ v ∈ edge then (1 : ZMod 2) else 0) =
          ∑ edge ∈ A, if v ∈ edge then (1 : ZMod 2) else 0 := by
            have hset : (Finset.univ.filter (fun edge : Sym2 (Fin n) =>
                v ∈ edge ∧ edge ∈ A)) = A.filter (fun edge => v ∈ edge) := by
              ext edge
              simp [and_comm]
            simpa [Finset.sum_ite, Finset.sum_filter, hset, and_comm]
      _ = ((A.filter (fun edge => v ∈ edge)).card : ZMod 2) := by
            rw [Finset.card_filter]
            norm_cast
  rw [hsum, CharP.cast_eq_zero_iff (ZMod 2) 2]
  exact even_iff_two_dvd

/-- The even subsets of the edge set of `G_S`, written as subsets of the edge set and as
edge subsets of the finite simple graph `G_S` in the sense of the finite-graph chapter,
are equinumerous. -/
theorem cellGraphEdgeSubset_even_card (cells : Finset GridCell) :
    Nat.card {B : Finset (cellVertexGraph cells).edges //
      IsEvenCellGraphEdgeSet cells B} =
    Nat.card {A : Finset (Sym2 (Fin (cellVertices cells).card)) //
      IsEvenEdgeSubsetOfData (cellVertices cells).card (cellVertexGraph cells) A} := by
  classical
  let e := Equiv.finsetSubtypeComm
    (fun a : Sym2 (Fin (cellVertices cells).card) => a ∈ (cellVertexGraph cells).edges)
  have hparity (B : Finset (cellVertexGraph cells).edges) :
      IsEvenCellGraphEdgeSet cells B ↔
        IsEvenEdgeSet (cellVertices cells).card (e B).1 := by
    have hval : (e B).1 = B.map ⟨Subtype.val, Subtype.val_injective⟩ := rfl
    rw [hval]
    constructor
    · intro h i
      have hv := h ((cellVertexIndex cells).symm i)
      rw [Equiv.apply_symm_apply, cellGraphEdgeSubset_incidence_count] at hv
      exact (even_incidence_iff_edgeParity _ _ i).mp hv
    · intro h v
      rw [cellGraphEdgeSubset_incidence_count]
      exact (even_incidence_iff_edgeParity _ _ (cellVertexIndex cells v)).mpr
        (h (cellVertexIndex cells v))
  let f : {B : Finset (cellVertexGraph cells).edges //
      IsEvenCellGraphEdgeSet cells B} →
      {A : Finset (Sym2 (Fin (cellVertices cells).card)) //
        IsEvenEdgeSubsetOfData (cellVertices cells).card (cellVertexGraph cells) A} :=
    fun B => ⟨(e B.1).1, (e B.1).2, (hparity B.1).mp B.2⟩
  have hf : Function.Bijective f := by
    constructor
    · intro A B h
      apply Subtype.ext
      apply e.injective
      apply Subtype.ext
      have hv := congrArg Subtype.val h
      change (e A.1).1 = (e B.1).1 at hv
      exact hv
    · intro A
      obtain ⟨B, hB⟩ := e.surjective ⟨A.1, A.2.1⟩
      have hEven : IsEvenCellGraphEdgeSet cells B := by
        apply (hparity B).mpr
        rw [hB]
        exact A.2.2
      refine ⟨⟨B, hEven⟩, ?_⟩
      apply Subtype.ext
      change (e B).1 = A.1
      exact congrArg Subtype.val hB
  exact Nat.card_congr (Equiv.ofBijective f hf)

end Ising2DLambda.KacWard
