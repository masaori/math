/-
具体版が必要十分版の特殊化として得られることの導出。

横方向では整数位置による有限和の分割を必要十分版へ渡す。上下方向では、三つの数を具体版の定義で、
水準横断数の恒等式を具体版 `integerSequence_levelCrossing` で、閉性と単位格子歩を具体版の仮定で供給し、
偶数性と三分割の段は必要十分版の中で示す。
-/
import Ising2DLambda.KacWard.AdjacentCellsBoundaryParity
import Ising2DLambda.NecSuf.KacWard.AdjacentCellsBoundaryParity

namespace Ising2DLambda.KacWard

open Ising2DLambda.Tools

/-- 横に隣り合うセルの交差数の等式を必要十分版から導く。 -/
theorem rightRayCrossingCount_adjacent_from_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (r c : ℤ) :
    rightRayCrossingCount n row col r c =
      rightRayCrossingCount n row col r (c + 1) +
        verticalEdgeTraversalCount n row col r (c + 1) := by
  unfold rightRayCrossingCount verticalEdgeTraversalCount
  simpa [add_comm] using
    (Ising2DLambda.NecSuf.KacWard.integer_tail_sum_split_necSuf
      n (crossesRowLevel row r) col c)

/-- 上下に隣り合うセルの境界奇偶を必要十分版から導く。 -/
theorem verticallyAdjacentCells_boundaryParity_from_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (r c : ℤ)
    (hclosedRow : row n = row 0) (hclosedCol : col n = col 0)
    (hunit : IsUnitGridWalk n row col) :
    (rightRayCrossingCount n row col r c +
      rightRayCrossingCount n row col (r + 1) c) % 2 =
        horizontalEdgeTraversalCount n row col (r + 1) c % 2 := by
  exact Ising2DLambda.NecSuf.KacWard.vertically_adjacent_cells_boundary_parity_necSuf
    n row col r c _ _ _
    (by unfold rightRayCrossingCount; rfl)
    (by unfold rightRayCrossingCount; rfl)
    (by unfold horizontalEdgeTraversalCount; rfl)
    (fun a v ha => integerSequence_levelCrossing n a v ha)
    hclosedRow hclosedCol hunit

end Ising2DLambda.KacWard
