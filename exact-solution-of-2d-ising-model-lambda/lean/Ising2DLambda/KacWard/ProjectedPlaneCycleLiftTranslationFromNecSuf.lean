/- 具体版が必要十分版の実際の射影辺列への特殊化として得られることの導出。 -/
import Ising2DLambda.KacWard.ProjectedPlaneCycleLiftOfWalk
import Ising2DLambda.NecSuf.KacWard.ProjectedPlaneCycleLiftTranslation

namespace Ising2DLambda.KacWard

open Ising2DLambda.NecSuf.KacWard

/-- `claim_projected_plane_cycle_lift_translation` を必要十分版から導いたもの。環を `ℤ`、
射影辺を `projectedUnitStep`、平面変位を `orientedEdgeLatticeStep`、持ち上げを `planeLift` に取る。
四つの場合の変位は `projectedUnitStep_latticeStep_of_unit`、漸化式は `planeLift_succ`、
終点の式は `planeLift_endpoint_winding` が与える。 -/
theorem projectedPlaneCycleLift_translation_and_winding_zero_from_necSuf
    (L m : ℕ) [NeZero L] (W : ℕ → ℤ × ℤ)
    (hclosed : W (m + 1) = W 0)
    (hunit : ∀ j < m + 1, W (j + 1) - W j = (0, 1) ∨
      W (j + 1) - W j = (1, 0) ∨ W (j + 1) - W j = (0, -1) ∨
      W (j + 1) - W j = (-1, 0))
    (hwalk : closedNonbacktrackingWalk
      (fun j : Fin (m + 1) =>
        projectedUnitStep L (W j.val) (W (j.val + 1) - W j.val))) :
    let Γ : Fin (m + 1) → OrientedEdge L := fun j =>
      projectedUnitStep L (W j.val) (W (j.val + 1) - W j.val)
    (∀ k : Fin (m + 2), planeLift Γ k = planeLift Γ 0 + W k.val - W 0) ∧
      planeLift Γ (Fin.last (m + 1)) = planeLift Γ 0 ∧
      verticalDirectedWindingNumber Γ = 0 ∧
      horizontalDirectedWindingNumber Γ = 0 := by
  intro Γ
  have hL : (L : ℤ) ≠ 0 := by exact_mod_cast (NeZero.ne L)
  exact projected_cycle_lift_translation_necSuf (m + 1) W (projectedUnitStep L)
    orientedEdgeLatticeStep (planeLift Γ) (L : ℤ)
    (verticalDirectedWindingNumber Γ) (horizontalDirectedWindingNumber Γ) hunit
    (fun x => projectedUnitStep_latticeStep_of_unit L x _ (Or.inl rfl))
    (fun x => projectedUnitStep_latticeStep_of_unit L x _ (Or.inr (Or.inl rfl)))
    (fun x => projectedUnitStep_latticeStep_of_unit L x _ (Or.inr (Or.inr (Or.inl rfl))))
    (fun x => projectedUnitStep_latticeStep_of_unit L x _ (Or.inr (Or.inr (Or.inr rfl))))
    (fun i => planeLift_succ Γ i) hclosed (planeLift_endpoint_winding Γ hwalk) hL

end Ising2DLambda.KacWard
