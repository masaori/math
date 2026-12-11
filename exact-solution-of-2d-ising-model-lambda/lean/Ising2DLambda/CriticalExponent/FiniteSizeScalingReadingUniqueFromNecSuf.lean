/- `claim_finite_size_scaling_exponent_unique` の具体版が必要十分版の特殊化として得られること。
列を読みの列 a_ρ、ι を有理数から実数への包含、K を ℝ に取って必要十分版を適用する。 -/
import Ising2DLambda.CriticalExponent.FiniteSizeScalingReading
import Ising2DLambda.NecSuf.CriticalExponent.FiniteSizeScalingReadingUnique

namespace Ising2DLambda.CriticalExponent

open Ising2DLambda.AlgebraicEigenvalue
open Ising2DLambda.FisherZero

theorem finiteSizeScaling_reads_unique_from_necSuf (base : RealClosedSubfieldData)
    (real : RealClosedRealization base) (s : Qbar) (hs : s * s = 2)
    (nu : ℚ) (hnu : 0 < nu) (nu' : ℚ) (hnu' : 0 < nu')
    (hRead : FiniteSizeScalingReads base real s hs nu hnu)
    (hRead' : FiniteSizeScalingReads base real s hs nu' hnu') :
    nu = nu' :=
  Ising2DLambda.NecSuf.CriticalExponent.reads_target_unique_necSuf
    (fun x : ℚ => (x : ℝ))
    (fun x y => Rat.cast_add x y)
    (fun x y => Rat.cast_sub x y)
    (fun _ _ h => Rat.cast_lt.mp h)
    (fun L hL => scalingLogRatio base real s hs L hL) nu nu' hRead hRead'

end Ising2DLambda.CriticalExponent
