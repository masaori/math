/-
具体版が必要十分版の特殊化として得られることの導出。

交差数を具体版の `rightRayCrossingCount` に、水準横断数の恒等式を具体版
`integerSequence_levelCrossing` に、行座標の閉性・隣接差・四端の性質を具体版の仮定にとる。
-/
import Ising2DLambda.KacWard.OddRayInteriorCellsBounded
import Ising2DLambda.NecSuf.KacWard.OddRayInteriorCellsBounded

namespace Ising2DLambda.KacWard

open Ising2DLambda.Tools

/-- `claim_odd_ray_interior_cells_bounded` を必要十分版から導く。 -/
theorem oddRayInteriorCells_finite_from_necSuf
    (n : ℕ) (row col : ℕ → ℤ) (rMin rMax cMin cMax : ℤ)
    (hrow : ∀ k ≤ n, rMin ≤ row k ∧ row k ≤ rMax)
    (hcol : ∀ k < n, cMin ≤ col k ∧ col k ≤ cMax)
    (hclosed : row n = row 0)
    (hstep : ∀ k < n, row (k + 1) - row k = -1 ∨
      row (k + 1) - row k = 0 ∨ row (k + 1) - row k = 1) :
    (oddRayInteriorCells n row col).Finite :=
  (Ising2DLambda.NecSuf.KacWard.odd_ray_interior_cells_bounded_necSuf
    n row col (fun r c => rightRayCrossingCount n row col r c)
    (fun r c => by unfold rightRayCrossingCount; rfl)
    (fun a r ha => integerSequence_levelCrossing n a r ha)
    hclosed hstep rMin rMax cMin cMax hrow hcol).2

end Ising2DLambda.KacWard
