/-
具体版が必要十分版の特殊化として得られることの導出。

辺の両側の二セルについて「高さ一のセル集合に入るか」を真偽値 `a`・`b` に取り、境界係数を
`(a の指示値) − (b の指示値)` に書き換える（`cellSetEdgeCoefficient_horizontal`・`_vertical`）。
高さは零か一なので、`a ≠ b` は二セルの高さが異なることと同値であり、これと高さの変化の補題を
合わせた跳びの条件を必要十分版 `heightOneBoundary_internal_parity` へ渡す。
-/
import Ising2DLambda.KacWard.HeightOneBoundarySupport
import Ising2DLambda.NecSuf.KacWard.HeightOneBoundarySupport

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial Ising2DLambda.TransferMatrix

/-- 二セルが高さ一のセル集合に入るかの真偽値が異なることは、二セルの高さが異なることと同値。 -/
theorem heightOneCells_decide_ne_iff (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (p q : ZMod L × ZMod L) :
    (decide (p ∈ heightOneCells L m γ) ≠ decide (q ∈ heightOneCells L m γ)) ↔
      standardDualHeight L m γ p ≠ standardDualHeight L m γ q := by
  have hp : standardDualHeight L m γ p < 2 := by
    unfold standardDualHeight
    omega
  have hq : standardDualHeight L m γ q < 2 := by
    unfold standardDualHeight
    omega
  simp only [heightOneCells, Finset.mem_filter, Finset.mem_univ, true_and, ne_eq,
    decide_eq_decide]
  omega

/-- 境界係数を、二つの真偽値の指示値の差として読む。 -/
private theorem indicator_sub_eq_decide (P Q : Prop) [Decidable P] [Decidable Q] :
    (if P then (1 : ℤ) else 0) - (if Q then (1 : ℤ) else 0) =
      (if decide P then (1 : ℤ) else 0) - (if decide Q then (1 : ℤ) else 0) := by
  by_cases hP : P <;> by_cases hQ : Q <;> simp [hP, hQ]

/-- `claim_height_one_boundary_horizontal_internal_parity` を必要十分版から導く。 -/
theorem heightOneBoundary_horizontal_internal_parity_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (i j : ℕ) (hi : i + 1 < L) (hj : j < L) :
    cellSetEdgeCoefficient L (heightOneCells L m γ)
        (edgeOfRow L false ((i + 1 : ℕ) : ZMod L) (j : ZMod L)) ≠ 0 ↔
      walkBaseEdgeParity γ
        (edgeOfRow L false ((i + 1 : ℕ) : ZMod L) (j : ZMod L)) = 1 := by
  have hprev : (((i + 1 : ℕ) : ZMod L) - 1) = (i : ZMod L) := by simp
  rw [cellSetEdgeCoefficient_horizontal, hprev, indicator_sub_eq_decide]
  exact Ising2DLambda.NecSuf.KacWard.heightOneBoundary_internal_parity _ _ _
    ((heightOneCells_decide_ne_iff L m γ _ _).trans
      (standardDualHeight_horizontal_internal_changes L m γ i j hi hj))

/-- `claim_height_one_boundary_vertical_internal_parity` を必要十分版から導く。 -/
theorem heightOneBoundary_vertical_internal_parity_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (i j : ℕ) (hi : i < L) (hj : j + 1 < L) :
    cellSetEdgeCoefficient L (heightOneCells L m γ)
        (edgeOfRow L true (i : ZMod L) ((j + 1 : ℕ) : ZMod L)) ≠ 0 ↔
      walkBaseEdgeParity γ
        (edgeOfRow L true (i : ZMod L) ((j + 1 : ℕ) : ZMod L)) = 1 := by
  have hprev : (((j + 1 : ℕ) : ZMod L) - 1) = (j : ZMod L) := by simp
  rw [cellSetEdgeCoefficient_vertical, hprev, indicator_sub_eq_decide]
  exact Ising2DLambda.NecSuf.KacWard.heightOneBoundary_internal_parity _ _ _
    ((heightOneCells_decide_ne_iff L m γ _ _).trans
      ((ne_comm).trans
        (closedWalk_standardDualHeight_vertical_internal_changes L m γ hγ i j hi hj)))

/-- `claim_height_one_boundary_horizontal_seam_parity` を必要十分版から導く。 -/
theorem heightOneBoundary_horizontal_seam_parity_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (hseam : (∑ k : Fin (m + 1), horizontalSeamParity (γ k)) % 2 = 0)
    (j : ℕ) (hL : 2 ≤ L) (hj : j < L) :
    cellSetEdgeCoefficient L (heightOneCells L m γ)
        (edgeOfRow L false 0 (j : ZMod L)) ≠ 0 ↔
      walkBaseEdgeParity γ (edgeOfRow L false 0 (j : ZMod L)) = 1 := by
  have hprev : (0 : ZMod L) - 1 = ((L - 1 : ℕ) : ZMod L) := by
    have hpositive : 1 ≤ L := by omega
    rw [Nat.cast_sub hpositive, ZMod.natCast_self]
    norm_num
  rw [cellSetEdgeCoefficient_horizontal, hprev, indicator_sub_eq_decide]
  exact Ising2DLambda.NecSuf.KacWard.heightOneBoundary_internal_parity _ _ _
    ((heightOneCells_decide_ne_iff L m γ _ _).trans
      (closedWalk_standardDualHeight_horizontal_seam_changes L m γ hγ hseam j hL hj))

/-- `claim_height_one_boundary_vertical_seam_parity` を必要十分版から導く。 -/
theorem heightOneBoundary_vertical_seam_parity_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (hseam : (∑ k : Fin (m + 1), verticalSeamParity (γ k)) % 2 = 0)
    (i : ℕ) (hL : 2 ≤ L) (hi : i < L) :
    cellSetEdgeCoefficient L (heightOneCells L m γ)
        (edgeOfRow L true (i : ZMod L) 0) ≠ 0 ↔
      walkBaseEdgeParity γ (edgeOfRow L true (i : ZMod L) 0) = 1 := by
  have hprev : (0 : ZMod L) - 1 = ((L - 1 : ℕ) : ZMod L) := by
    have hpositive : 1 ≤ L := by omega
    rw [Nat.cast_sub hpositive, ZMod.natCast_self]
    norm_num
  rw [cellSetEdgeCoefficient_vertical, hprev, indicator_sub_eq_decide]
  exact Ising2DLambda.NecSuf.KacWard.heightOneBoundary_internal_parity _ _ _
    ((heightOneCells_decide_ne_iff L m γ _ _).trans
      ((ne_comm).trans
        (closedWalk_standardDualHeight_vertical_seam_changes L m γ hγ hseam i hL hi)))

end Ising2DLambda.KacWard
