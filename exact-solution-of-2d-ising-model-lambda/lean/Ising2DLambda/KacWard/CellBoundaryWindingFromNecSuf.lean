/-
具体版が必要十分版の特殊化として得られることの導出。

一つのセルの四辺では、辺の評価を「向きを外した基底辺の切断線の指示子」に取る。
上下の横辺は同じ列にあり、左右の縦辺は同じ行にあるので、必要十分版の
「向かい合う二辺の評価が一致する」が満たされる。有限セル集合では、各セルの評価が零であることを
必要十分版の有限和へ渡す。
-/
import Ising2DLambda.KacWard.CellBoundaryWinding
import Ising2DLambda.NecSuf.KacWard.CellBoundaryWinding

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial Ising2DLambda.TransferMatrix

/-- 一つのセルの横切断線の寄与の和を、必要十分版の四辺の評価の打ち消しから得る。 -/
theorem cellBoundary_horizontalSeam_sum_zero_from_necSuf (L : ℕ) [NeZero L]
    (i j : ZMod L) :
    ((cellBoundaryEdges L i j).map horizontalSeamContribution).sum = 0 := by
  let weight : Edge L → ℤ := fun e => (horizontalSeamParity ((e, false) : OrientedEdge L) : ℤ)
  have hh (r : ZMod L) :
      horizontalSeamParity (edgeOfRow L false r j, false) =
        if j.val = L - 1 then 1 else 0 := by
    simp only [horizontalSeamParity, edgeColumn_edgeOfRow]
    simp [edgeOfRow, rowColumnIndex_lt]
  have hv (r c : ZMod L) :
      horizontalSeamParity (edgeOfRow L true r c, false) = 0 := by
    simp [horizontalSeamParity, edgeOfRow]
  have hlist : ((cellBoundaryEdges L i j).map horizontalSeamContribution).sum =
      weight (edgeOfRow L false i j) + weight (edgeOfRow L true i (j + 1)) -
        weight (edgeOfRow L false (i + 1) j) - weight (edgeOfRow L true i j) := by
    simp only [cellBoundaryEdges, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
      horizontalSeamContribution, weight]
    have ht (e : Edge L) : horizontalSeamParity ((e, true) : OrientedEdge L) =
        horizontalSeamParity ((e, false) : OrientedEdge L) := rfl
    rw [ht, ht]
    simp only [Bool.toNat_false, Bool.toNat_true]
    push_cast
    ring
  rw [hlist]
  exact Ising2DLambda.NecSuf.KacWard.fourSideBoundaryEvaluation_zero weight
    (edgeOfRow L false i j) (edgeOfRow L true i (j + 1))
    (edgeOfRow L false (i + 1) j) (edgeOfRow L true i j)
    (by simp only [weight, hh]) (by simp only [weight, hv])

/-- 一つのセルの縦切断線の寄与の和を、必要十分版の四辺の評価の打ち消しから得る。 -/
theorem cellBoundary_verticalSeam_sum_zero_from_necSuf (L : ℕ) [NeZero L]
    (i j : ZMod L) :
    ((cellBoundaryEdges L i j).map verticalSeamContribution).sum = 0 := by
  let weight : Edge L → ℤ := fun e => (verticalSeamParity ((e, false) : OrientedEdge L) : ℤ)
  have hv (r c : ZMod L) :
      verticalSeamParity (edgeOfRow L true r c, false) =
        if r.val = L - 1 then 1 else 0 := by
    simp only [verticalSeamParity, edgeRow_edgeOfRow]
    simp [edgeOfRow]
  have hh (r c : ZMod L) :
      verticalSeamParity (edgeOfRow L false r c, false) = 0 := by
    simp [verticalSeamParity, edgeOfRow, rowColumnIndex_lt]
  have hlist : ((cellBoundaryEdges L i j).map verticalSeamContribution).sum =
      weight (edgeOfRow L false i j) + weight (edgeOfRow L true i (j + 1)) -
        weight (edgeOfRow L false (i + 1) j) - weight (edgeOfRow L true i j) := by
    simp only [cellBoundaryEdges, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
      verticalSeamContribution, weight]
    have ht (e : Edge L) : verticalSeamParity ((e, true) : OrientedEdge L) =
        verticalSeamParity ((e, false) : OrientedEdge L) := rfl
    rw [ht, ht]
    simp only [Bool.toNat_false, Bool.toNat_true]
    push_cast
    ring
  rw [hlist]
  exact Ising2DLambda.NecSuf.KacWard.fourSideBoundaryEvaluation_zero weight
    (edgeOfRow L false i j) (edgeOfRow L true i (j + 1))
    (edgeOfRow L false (i + 1) j) (edgeOfRow L true i j)
    (by simp only [weight, hh]) (by simp only [weight, hv])

/-- 有限セル集合の横切断線の評価を、必要十分版の有限和の打ち消しから得る。 -/
theorem cellSetBoundary_horizontalSeam_sum_zero_from_necSuf (L : ℕ) [NeZero L]
    (S : Finset (ZMod L × ZMod L)) :
    cellSetBoundaryEvaluation L S horizontalSeamContribution = 0 :=
  Ising2DLambda.NecSuf.KacWard.finiteBoundaryEvaluation_zero S
    (fun p => ((cellBoundaryEdges L p.1 p.2).map horizontalSeamContribution).sum)
    (fun p _ => cellBoundary_horizontalSeam_sum_zero_from_necSuf L p.1 p.2)

/-- 有限セル集合の縦切断線の評価を、必要十分版の有限和の打ち消しから得る。 -/
theorem cellSetBoundary_verticalSeam_sum_zero_from_necSuf (L : ℕ) [NeZero L]
    (S : Finset (ZMod L × ZMod L)) :
    cellSetBoundaryEvaluation L S verticalSeamContribution = 0 :=
  Ising2DLambda.NecSuf.KacWard.finiteBoundaryEvaluation_zero S
    (fun p => ((cellBoundaryEdges L p.1 p.2).map verticalSeamContribution).sum)
    (fun p _ => cellBoundary_verticalSeam_sum_zero_from_necSuf L p.1 p.2)

end Ising2DLambda.KacWard
