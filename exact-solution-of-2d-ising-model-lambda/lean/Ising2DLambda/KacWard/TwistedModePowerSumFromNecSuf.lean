/-
具体版が必要十分版の特殊化として得られることの導出。

ねじれたモードの冪和 `twistedMode_powerSum` を、必要十分版 `twistedMode_powerSum_necSuf` に
全単射 `twistedModeRootEquiv`（一の冪根に `ξ` を掛ける）、根の値 `Subtype.val` と、
一の冪根の冪和の値（`powerSumValue`）を代入して得る。
-/
import Ising2DLambda.KacWard.TwistedModePowerSum
import Ising2DLambda.NecSuf.KacWard.TwistedModePowerSum

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
open BigOperators

theorem twistedMode_powerSum_from_necSuf {L : ℕ} (hL : 1 ≤ L)
    [Fintype (RootOfUnity L)] {σ ξ : Qbar} (hσ : σ ≠ 0)
    (hξ : ξ ^ L = σ) (k : ℕ) :
    (letI : Fintype {z : Qbar // z ^ L = σ} :=
      Fintype.ofEquiv (RootOfUnity L) (twistedModeRootEquiv hL hσ hξ)
     ∑ z : {z : Qbar // z ^ L = σ}, z.1 ^ k) =
      ξ ^ k * (if L ∣ k then algebraMap ℚ Qbar (L : ℚ) else 0) := by
  classical
  let e := twistedModeRootEquiv hL hσ hξ
  letI : Fintype {z : Qbar // z ^ L = σ} := Fintype.ofEquiv (RootOfUnity L) e
  change (∑ z : {z : Qbar // z ^ L = σ}, z.1 ^ k) = _
  have hroot : (∑ y : RootOfUnity L, (y.1 : Qbar) ^ k) =
      (if L ∣ k then algebraMap ℚ Qbar (L : ℚ) else 0) := by
    change powerSum L k = _
    rw [powerSumValue hL k]
    rfl
  have hval (z : {z : Qbar // z ^ L = σ}) : z.1 = ξ * (e.symm z).1 := by
    have h := congrArg Subtype.val (e.apply_symm_apply z)
    exact h.symm
  calc
    (∑ z : {z : Qbar // z ^ L = σ}, z.1 ^ k)
        = ∑ z : {z : Qbar // z ^ L = σ}, (ξ * (e.symm z).1) ^ k := by
          apply Finset.sum_congr rfl
          intro z _
          rw [← hval z]
    _ = ξ ^ k * (if L ∣ k then algebraMap ℚ Qbar (L : ℚ) else 0) :=
      Ising2DLambda.NecSuf.KacWard.twistedMode_powerSum_necSuf e
        (fun y : RootOfUnity L => (y.1 : Qbar)) ξ k _ hroot

end Ising2DLambda.KacWard
