/-
参照用ノートへ移した「固定した虚数単位の四乗は一である」（旧 def_real_closed_subfield の帰結）の具体版。
もとは Ising2DLambda/FisherZero/RealClosedSubfield.lean に置いていた。
-/
import Ising2DLambda.FisherZero.RealClosedSubfield

namespace Ising2DLambda.FisherZero

/-- 本文どおり、固定した虚数単位は四乗すると一になる。 -/
theorem realClosedOmega_pow_four (data : RealClosedSubfieldData) :
    data.omega ^ 4 = 1 := by
  calc
    data.omega ^ 4 = (data.omega * data.omega) * (data.omega * data.omega) := by ring
    _ = (-1) * (-1) := by rw [data.omega_sq]
    _ = 1 := by ring

end Ising2DLambda.FisherZero
