/- 具体版が必要十分版の整数格子点列への特殊化として得られることの導出。 -/
import Ising2DLambda.NecSuf.KacWard.ProjectedPlaneCycleLiftTranslation

namespace Ising2DLambda.KacWard

open Ising2DLambda.NecSuf.KacWard

/-- `claim_projected_plane_cycle_lift_translation` を必要十分版から導いたもの。点の群を `ℤ × ℤ`、
巻き付き対の像を `(L w_v, L w_h)` に取る。`L ≠ 0` なので像が零なら二つの巻き付き数は零である。 -/
theorem projectedPlaneCycleLift_translation_and_winding_zero_from_necSuf
    (L : ℕ) [NeZero L] (lift original : ℕ → ℤ × ℤ) (n : ℕ) (wv wh : ℤ)
    (hstep : ∀ k, lift (k + 1) = lift k + (original (k + 1) - original k))
    (hclosed : original n = original 0)
    (hendpoint : lift n - lift 0 = ((L : ℤ) * wv, (L : ℤ) * wh)) :
    (∀ k, lift k = lift 0 + original k - original 0) ∧
      lift n = lift 0 ∧ wv = 0 ∧ wh = 0 := by
  have hL : (L : ℤ) ≠ 0 := by exact_mod_cast (NeZero.ne L)
  exact projected_cycle_lift_translation_necSuf lift original n
    (fun v h => ((L : ℤ) * v, (L : ℤ) * h)) wv wh hstep hclosed hendpoint
    (fun v h hz => by
      have hv : (L : ℤ) * v = 0 := congrArg Prod.fst hz
      have hh : (L : ℤ) * h = 0 := congrArg Prod.snd hz
      exact ⟨(mul_eq_zero.mp hv).resolve_left hL, (mul_eq_zero.mp hh).resolve_left hL⟩)

end Ising2DLambda.KacWard
