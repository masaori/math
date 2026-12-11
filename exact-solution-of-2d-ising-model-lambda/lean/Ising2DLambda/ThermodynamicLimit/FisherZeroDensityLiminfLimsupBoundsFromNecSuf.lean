/-
「格子点数あたりの Fisher 零点数の下極限と上極限は 0 以上 2 以下である」の具体版が、
必要十分版 `boundedSequence_liminf_limsup_bounds_necSuf` の特殊化として得られることの導出。
α を ℝ、列 u を L ↦ ι_{ℚ→ℝ}(ν_L(c,r))、a を 0、b を 2 に取る。
具体版の尾部・上極限・下極限は、必要十分版の定義をこの u で開いたものと定義から一致する。
-/
import Ising2DLambda.ThermodynamicLimit.FisherZeroDensityLiminfLimsupBounds
import Ising2DLambda.NecSuf.ThermodynamicLimit.FisherZeroDensityLiminfLimsupBounds

namespace Ising2DLambda.ThermodynamicLimit

open Ising2DLambda.AlgebraicEigenvalue Ising2DLambda.FisherZero

theorem fisherZeroDensityLiminf_limsup_bounds_from_necSuf
    (data : RealClosedSubfieldData) (c : ℚ × ℚ) (r : {r : ℚ // 0 < r}) :
    0 ≤ fisherZeroDensityLiminf data c r ∧
      fisherZeroDensityLiminf data c r ≤ fisherZeroDensityLimsup data c r ∧
      fisherZeroDensityLimsup data c r ≤ 2 := by
  have h := NecSuf.ThermodynamicLimit.boundedSequence_liminf_limsup_bounds_necSuf
    (fun L => ((fisherZeroDensitySequence data c r L : ℚ) : ℝ)) 0 2
    (fun L => by
      have h0 : ((0 : ℚ) : ℝ) ≤ ((fisherZeroDensitySequence data c r L : ℚ) : ℝ) :=
        Rat.cast_le.mpr (fisherZeroDensitySequence_nonneg data c r L)
      simpa using h0)
    (fun L => by
      have h2 : ((fisherZeroDensitySequence data c r L : ℚ) : ℝ) ≤ ((2 : ℚ) : ℝ) :=
        Rat.cast_le.mpr (fisherZeroDensitySequence_le_two data c r L)
      simpa using h2)
  exact h

end Ising2DLambda.ThermodynamicLimit
