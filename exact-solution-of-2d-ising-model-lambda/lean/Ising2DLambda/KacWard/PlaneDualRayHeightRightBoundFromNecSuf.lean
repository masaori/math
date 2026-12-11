/-
具体版が必要十分版の特殊化として得られることの導出。

辺の列座標を `e.2.2`、重みを「縦辺で行が `r` なら一」に取ると、高さの和の各項は
「`c` が列座標より小さいときだけ重みを数える」形になり、必要十分版 `finiteRay_zero_right` が適用できる。
-/
import Ising2DLambda.KacWard.PlaneDualRayHeightRightBound
import Ising2DLambda.NecSuf.KacWard.FiniteRayRightBound

namespace Ising2DLambda.KacWard

/-- `claim_plane_dual_ray_height_zero_right` を必要十分版から導く。 -/
theorem planeDualRayHeight_zero_right_from_necSuf (edges : Finset GridEdge) (r c M : ℤ)
    (hmax : ∀ e ∈ edges, e.2.2 ≤ M) (hc : M ≤ c) :
    planeDualRayHeight edges r c = 0 := by
  have hterm (e : GridEdge) :
      (if e.1 = true ∧ e.2.1 = r ∧ c < e.2.2 then (1 : ZMod 2) else 0) =
        if c < e.2.2 then (if e.1 = true ∧ e.2.1 = r then 1 else 0) else 0 := by
    by_cases hcol : c < e.2.2 <;> by_cases hrow : e.1 = true ∧ e.2.1 = r <;>
      simp [hcol, hrow]
  simp only [planeDualRayHeight, hterm]
  exact Ising2DLambda.NecSuf.KacWard.finiteRay_zero_right edges (fun e => e.2.2)
    (fun e => if e.1 = true ∧ e.2.1 = r then 1 else 0) c M hmax hc

end Ising2DLambda.KacWard
