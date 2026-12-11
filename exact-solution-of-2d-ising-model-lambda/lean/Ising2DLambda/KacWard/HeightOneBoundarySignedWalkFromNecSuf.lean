import Ising2DLambda.KacWard.HeightOneBoundarySignedWalk
import Ising2DLambda.KacWard.VertexSimpleBaseInjective
import Ising2DLambda.KacWard.VertexSimpleBoundaryNonloopPropagationFromNecSuf
import Ising2DLambda.NecSuf.KacWard.SignedBoundaryOfInjectiveSupport

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial

/-- The abstract support-and-propagation argument specializes to the actual
height-one boundary and the actual walk coefficient. -/
theorem heightOneBoundary_signed_walk_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hcontact : contactPairCount γ hγ = 0)
    (hh : (∑ k : Fin (m + 1), horizontalSeamParity (γ k)) % 2 = 0)
    (hv : (∑ k : Fin (m + 1), verticalSeamParity (γ k)) % 2 = 0) :
    ∃ ε : ℤ, ε ∈ ({-1, 1} : Finset ℤ) ∧
      ∀ edge : Edge L,
        cellSetEdgeCoefficient L (heightOneCells L m γ) edge =
          ε * walkEdgeCoefficient γ edge := by
  by_cases hsingle : L = 1
  · subst L
    exact False.elim (single_cell_vertex_simple_zero_seam_impossible γ hγ hcontact hh hv)
  have hL : 2 ≤ L := by
    have hpos := Nat.pos_of_ne_zero (NeZero.ne L)
    omega
  let coeff : Edge L → ℤ := cellSetEdgeCoefficient L (heightOneCells L m γ)
  let sign : Fin (m + 1) → ℤ := fun k => 1 - 2 * ((γ k).2.toNat : ℤ)
  have hsign (k : Fin (m + 1)) : sign k ∈ ({-1, 1} : Finset ℤ) := by
    cases hd : (γ k).2 <;> simp [sign, hd]
  have hconstant (k : Fin (m + 1)) :
      coeff (γ k).1 * sign k = coeff (γ 0).1 * sign 0 :=
    vertexSimple_boundary_nonloop_propagation_from_necSuf hL γ hγ hcontact hh hv k
  obtain ⟨ε, hε, hcoeff⟩ :=
    Ising2DLambda.NecSuf.KacWard.signed_boundary_of_injective_support
      γ (fun e : OrientedEdge L => e.1) reversal orientedSource orientedTarget
      closedWalkSuccessor
      (fun a b h => by
        rcases a with ⟨x, da⟩
        rcases b with ⟨y, db⟩
        simp only at h
        subst h
        cases da <;> cases db <;> simp [reversal])
      (fun a => by cases a with | mk b d => cases d <;> rfl)
      ((contactPairCount_eq_zero_iff_pass_vertices_injective γ hγ).mp hcontact)
      (fun k => by
        cases k using Fin.cases with
        | zero => exact ⟨Fin.last m, by simp [closedWalkSuccessor]⟩
        | succ p => exact ⟨p.castSucc, by simp [closedWalkSuccessor, Fin.succ]⟩)
      (fun p => (Finset.mem_filter.mp (closedWalkPass_valid γ hγ p)).2.1)
      (fun p => closedWalk_nonloop_successor_distinct_base hL γ hγ p)
      sign coeff 0
      (heightOneBoundary_coefficient_values L m γ)
      (fun edge => by rw [heightOneBoundary_all_edges L m γ hγ hh hv edge]; rfl)
      hsign hconstant
  refine ⟨ε, hε, ?_⟩
  intro edge
  simpa [coeff, sign, walkEdgeCoefficient, orientedEdgeCoefficient] using hcoeff edge

end Ising2DLambda.KacWard
