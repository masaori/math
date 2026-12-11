/-
具体版が必要十分版の特殊化として得られることの導出。

行 `r` と行 `r - 1` の高さを列の関数 `top`・`bottom`、行 `r` の横辺の指示値を `horizontal`、
行 `r` と行 `r - 1` の縦辺の指示値を `upper`・`lower` に取る。列を一つ左へずらす漸化式は
`planeDualRayHeight_horizontal`、四辺の偶数性は仮定 `heven`、全ての辺より右の列で三つの量が零に
なることは `planeDualRayHeight_zero_right` が与え、必要十分版 `finiteRayHeight_vertical` を適用する。
-/
import Ising2DLambda.KacWard.PlaneDualRayHeightVertical
import Ising2DLambda.KacWard.PlaneDualRayHeightRightBound
import Ising2DLambda.NecSuf.KacWard.PlaneDualRayHeightVertical

namespace Ising2DLambda.KacWard

/-- `claim_plane_dual_ray_height_vertical_difference` を必要十分版から導く。 -/
theorem planeDualRayHeight_vertical_from_necSuf (edges : Finset GridEdge)
    (heven : ∀ r c : ℤ,
      ((if (false, (r, c)) ∈ edges then (1 : ZMod 2) else 0) +
        (if (false, (r, c - 1)) ∈ edges then 1 else 0) +
        (if (true, (r, c)) ∈ edges then 1 else 0) +
        (if (true, (r - 1, c)) ∈ edges then 1 else 0)) = 0)
    (r c : ℤ) :
    planeDualRayHeight edges r c + planeDualRayHeight edges (r - 1) c =
      if (false, (r, c)) ∈ edges then 1 else 0 := by
  -- 全ての辺の列座標より大きい列 `M` を取る（辺の集合の有限性から存在する）。
  obtain ⟨M, hM⟩ : ∃ M : ℤ, ∀ x ∈ edges, x.2.2 < M := by
    refine ⟨(∑ y ∈ edges, |y.2.2|) + 1, fun x hx => ?_⟩
    have h1 : x.2.2 ≤ |x.2.2| := le_abs_self _
    have h2 : |x.2.2| ≤ ∑ y ∈ edges, |y.2.2| :=
      Finset.single_le_sum (f := fun y : GridEdge => |y.2.2|) (fun _ _ => abs_nonneg _) hx
    omega
  have hle : ∀ x ∈ edges, x.2.2 ≤ M := fun x hx => le_of_lt (hM x hx)
  have hend : (false, (r, M)) ∉ edges := by
    intro hx
    exact lt_irrefl _ (hM _ hx)
  exact Ising2DLambda.NecSuf.KacWard.finiteRayHeight_vertical
    (fun d => planeDualRayHeight edges r d) (fun d => planeDualRayHeight edges (r - 1) d)
    (fun d => if (false, (r, d)) ∈ edges then 1 else 0)
    (fun d => if (true, (r, d)) ∈ edges then 1 else 0)
    (fun d => if (true, (r - 1, d)) ∈ edges then 1 else 0)
    (fun d => planeDualRayHeight_horizontal edges r d)
    (fun d => planeDualRayHeight_horizontal edges (r - 1) d)
    (fun d => heven r d)
    ⟨M, planeDualRayHeight_zero_right edges r M M hle le_rfl,
      planeDualRayHeight_zero_right edges (r - 1) M M hle le_rfl, by simp [hend]⟩ c

end Ising2DLambda.KacWard
