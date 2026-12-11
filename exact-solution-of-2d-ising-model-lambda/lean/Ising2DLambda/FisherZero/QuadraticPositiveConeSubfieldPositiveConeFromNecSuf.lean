/-
必要十分版を二次体の台 `quadraticFieldSet s`、元の上の正錐、元の和と積へ当てる導出。
元の上の和と積の閉性と外側の三分法は、本文が引く三つの主張を渡す（この主張の具体版は使わない）。
-/
import Ising2DLambda.FisherZero.QuadraticPositiveConeSubfieldPositiveCone
import Ising2DLambda.FisherZero.SubfieldPositiveConeFromNecSuf
import Ising2DLambda.NecSuf.FisherZero.QuadraticPositiveConeSubfieldPositiveCone

namespace Ising2DLambda.FisherZero

open Ising2DLambda.AlgebraicEigenvalue

theorem quadraticPositiveCone_isSubfieldPositiveCone_from_necSuf
    (s : Qbar) (hs : s * s = algebraMap ℚ Qbar 2) :
    IsSubfieldPositiveCone (quadraticFieldSubfield s hs)
      (quadraticPositiveConeAmbient s) := by
  apply (isSubfieldPositiveCone_iff_from_necSuf
    (quadraticFieldSubfield s hs) (quadraticPositiveConeAmbient s)).mpr
  exact Ising2DLambda.NecSuf.FisherZero.ambient_positiveCone_of_element_closed_necSuf
    (quadraticFieldSet s) (quadraticPositiveCone s)
    (quadraticAddElement s) (quadraticMulElement s hs)
    (fun _ _ => rfl) (fun _ _ => rfl)
    (quadraticPositiveCone_add_mem s hs) (quadraticPositiveCone_mul_mem s hs)
    (quadraticPositiveCone_ambient_trichotomy s hs)

end Ising2DLambda.FisherZero
