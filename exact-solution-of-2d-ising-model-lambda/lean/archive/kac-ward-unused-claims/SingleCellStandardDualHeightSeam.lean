/- 退避: 本文の主定理の閉包に入らない「辺長一の標準双対路の切断線一歩」を参照用ノート「不採用経路: 辺長一の標準双対路の切断線一歩」へ移したため、Ising2DLambda/KacWard/StandardDualHeight.lean から三つの定理を退避した。ビルドの対象ではない。 -/
import Ising2DLambda.KacWard.StandardDualHeight

namespace Ising2DLambda.KacWard

/-- At side length one, the horizontal seam parity is the sole horizontal edge parity. -/
theorem singleCell_horizontal_seam_edge_parity (m : ℕ)
    (γ : Fin (m + 1) → OrientedEdge 1) (hγ : closedNonbacktrackingWalk γ)
    (hseam : (∑ k : Fin (m + 1), horizontalSeamParity (γ k)) % 2 = 0) :
    walkBaseEdgeParity γ (edgeOfRow 1 false 0 0) = 0 := by
  -- 本文: 唯一の列での全行和の偶奇の零（`claim_closed_walk_horizontal_column_parity_zero`）の一項和。
  have hsum := closedWalk_horizontal_column_parity_zero γ hγ hseam 0
  rw [Fintype.sum_subsingleton _ 0] at hsum
  unfold walkBaseEdgeParity at hsum ⊢
  omega

/-- At side length one, the vertical seam parity is the sole vertical edge parity. -/
theorem singleCell_vertical_seam_edge_parity (m : ℕ)
    (γ : Fin (m + 1) → OrientedEdge 1) (hγ : closedNonbacktrackingWalk γ)
    (hseam : (∑ k : Fin (m + 1), verticalSeamParity (γ k)) % 2 = 0) :
    walkBaseEdgeParity γ (edgeOfRow 1 true 0 0) = 0 := by
  -- 本文: 唯一の行での全列和の偶奇の零（`claim_closed_walk_vertical_row_parity_zero`）の一項和。
  have hsum := closedWalk_vertical_row_parity_zero γ hγ hseam 0
  rw [Fintype.sum_subsingleton _ 0] at hsum
  unfold walkBaseEdgeParity at hsum ⊢
  omega

/-- The two endpoints of a seam step name the same cell when the side length is one. -/
theorem singleCell_standardDualHeight_seam (m : ℕ)
    (γ : Fin (m + 1) → OrientedEdge 1) (hγ : closedNonbacktrackingWalk γ)
    (hhor : (∑ k : Fin (m + 1), horizontalSeamParity (γ k)) % 2 = 0)
    (hver : (∑ k : Fin (m + 1), verticalSeamParity (γ k)) % 2 = 0) :
    standardDualHeight 1 m γ (0, 0) =
        (standardDualHeight 1 m γ (0, 0) +
          walkBaseEdgeParity γ (edgeOfRow 1 false 0 0)) % 2 ∧
      standardDualHeight 1 m γ (0, 0) =
        (standardDualHeight 1 m γ (0, 0) +
          walkBaseEdgeParity γ (edgeOfRow 1 true 0 0)) % 2 := by
  have hh := singleCell_horizontal_seam_edge_parity m γ hγ hhor
  have hv := singleCell_vertical_seam_edge_parity m γ hγ hver
  simp [hh, hv, standardDualHeight]

end Ising2DLambda.KacWard
