/- 退避: 本文の主定理の閉包に入らない「辺長一の標準双対路の切断線一歩」を参照用ノートへ移したため、Ising2DLambda/NecSuf/KacWard/StandardDualHeight.lean から退避した。ビルドの対象ではない。 -/
import Ising2DLambda.NecSuf.KacWard.StandardDualHeight

namespace Ising2DLambda.NecSuf.KacWard

/-- A one-cell lattice has one crossing in each direction, and both ends name that cell. -/
theorem singleCell_standardDualHeight_seam
    (horizontalCross verticalCross : ZMod 1 → ZMod 1 → ℕ)
    (hhor : horizontalCross 0 0 % 2 = 0)
    (hver : verticalCross 0 0 % 2 = 0) :
    standardDualHeight 1 horizontalCross verticalCross (0, 0) =
        (standardDualHeight 1 horizontalCross verticalCross (0, 0) +
          horizontalCross 0 0 % 2) % 2 ∧
      standardDualHeight 1 horizontalCross verticalCross (0, 0) =
        (standardDualHeight 1 horizontalCross verticalCross (0, 0) +
          verticalCross 0 0 % 2) % 2 := by
  simp [hhor, hver, standardDualHeight]

end Ising2DLambda.NecSuf.KacWard
