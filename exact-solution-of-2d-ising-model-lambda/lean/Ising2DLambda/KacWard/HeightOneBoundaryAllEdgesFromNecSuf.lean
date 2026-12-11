/-
具体版が必要十分版の特殊化として得られることの導出。

辺の番号を `edgeEquiv` で横向き・縦向きの (行, 列) へ分け、横向きは行 `0`（切断線）と
それ以外、縦向きは列 `0` とそれ以外の四つの類に分ける。必要十分版 `four_edge_classes_cover` に、
四つの類それぞれの局所計算（内部の辺と切断線の辺。一辺が一の格子では切断線の一セルの版）を渡す。
-/
import Ising2DLambda.KacWard.HeightOneBoundaryAllEdges
import Ising2DLambda.NecSuf.KacWard.HeightOneBoundaryAllEdges

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial Ising2DLambda.TransferMatrix

/-- `claim_height_one_boundary_all_edges_parity` を必要十分版から導く。 -/
theorem heightOneBoundary_all_edges_from_necSuf (L m : ℕ) [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (hh : (∑ k : Fin (m + 1), horizontalSeamParity (γ k)) % 2 = 0)
    (hv : (∑ k : Fin (m + 1), verticalSeamParity (γ k)) % 2 = 0)
    (edge : Edge L) :
    cellSetEdgeCoefficient L (heightOneCells L m γ) edge ≠ 0 ↔
      walkBaseEdgeParity γ edge = 1 := by
  obtain ⟨w, rfl⟩ := (edgeEquiv L).surjective edge
  refine Ising2DLambda.NecSuf.KacWard.four_edge_classes_cover (0 : ZMod L) (0 : ZMod L)
    (fun w => cellSetEdgeCoefficient L (heightOneCells L m γ) (edgeEquiv L w) ≠ 0)
    (fun w => walkBaseEdgeParity γ (edgeEquiv L w) = 1) ?_ ?_ ?_ ?_ w
  · -- 横向きで行が切断線 `0` の辺
    intro j
    by_cases hsingle : L = 1
    · subst L
      have hj : j = 0 := Subsingleton.elim _ _
      subst j
      simpa using heightOneBoundary_horizontal_seam_parity_singleCell m γ hγ hh
    · have hj : j.val < L := ZMod.val_lt j
      have hL : 2 ≤ L := by
        have := Nat.pos_of_ne_zero (NeZero.ne L)
        omega
      simpa [ZMod.natCast_zmod_val] using
        heightOneBoundary_horizontal_seam_parity L m γ hγ hh j.val hL hj
  · -- 横向きで行が切断線でない辺
    intro i j hi
    have hzero : i.val ≠ 0 := fun h => hi (ZMod.val_injective L (by simpa using h))
    have hi' : i.val - 1 + 1 < L := by
      have := ZMod.val_lt i
      omega
    have hj : j.val < L := ZMod.val_lt j
    have heq : ((i.val - 1 + 1 : ℕ) : ZMod L) = i := by
      simpa [Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.mpr hzero)] using
        (ZMod.natCast_zmod_val i).symm
    simpa [heq, ZMod.natCast_zmod_val] using
      heightOneBoundary_horizontal_internal_parity L m γ (i.val - 1) j.val hi' hj
  · -- 縦向きで列が切断線 `0` の辺
    intro i
    by_cases hsingle : L = 1
    · subst L
      have hi : i = 0 := Subsingleton.elim _ _
      subst i
      simpa using heightOneBoundary_vertical_seam_parity_singleCell m γ hγ hv
    · have hi : i.val < L := ZMod.val_lt i
      have hL : 2 ≤ L := by
        have := Nat.pos_of_ne_zero (NeZero.ne L)
        omega
      simpa [ZMod.natCast_zmod_val] using
        heightOneBoundary_vertical_seam_parity L m γ hγ hv i.val hL hi
  · -- 縦向きで列が切断線でない辺
    intro i j hj
    have hzero : j.val ≠ 0 := fun h => hj (ZMod.val_injective L (by simpa using h))
    have hj' : j.val - 1 + 1 < L := by
      have := ZMod.val_lt j
      omega
    have hi : i.val < L := ZMod.val_lt i
    have heq : ((j.val - 1 + 1 : ℕ) : ZMod L) = j := by
      simpa [Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.mpr hzero)] using
        (ZMod.natCast_zmod_val j).symm
    simpa [heq, ZMod.natCast_zmod_val] using
      heightOneBoundary_vertical_internal_parity L m γ hγ i.val (j.val - 1) hi hj'

end Ising2DLambda.KacWard
