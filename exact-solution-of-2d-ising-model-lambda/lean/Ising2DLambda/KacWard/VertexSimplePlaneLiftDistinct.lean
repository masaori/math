import Ising2DLambda.KacWard.PlaneLiftCoordinates
import Ising2DLambda.KacWard.ContactPairCount

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial

/-- The representative of each lift point projects to its passage vertex. -/
theorem planeLift_projection {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L) (hγ : closedNonbacktrackingWalk γ)
    (i : Fin (m + 1)) :
    (residueProjection L (planeLift γ i.castSucc).1,
      residueProjection L (planeLift γ i.castSucc).2) =
        planeLiftVertex γ i.castSucc := by
  have h := planeLift_coordinates γ hγ.1 i.castSucc
  apply Prod.ext
  · have hr := congrArg (fun p : ℤ × ℤ => residueProjection L p.1) h
    simpa [residueProjection, residueRepresentative] using hr
  · have hc := congrArg (fun p : ℤ × ℤ => residueProjection L p.2) h
    simpa [residueProjection, residueRepresentative] using hc

/-- The initial source and later targets list the passage vertices exactly once. -/
theorem planeLiftVertex_injective_of_no_contacts {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hcontact : contactPairCount γ hγ = 0) :
    Function.Injective (fun i : Fin (m + 1) => planeLiftVertex γ i.castSucc) := by
  -- 本文: 頂点 v_r は第 r 項の通過の頂点であり（def_closed_walk_passes）、零接触から通過の頂点は相異なる。
  have hinj : Function.Injective (closedWalkPassVertex γ hγ) :=
    (contactPairCount_eq_zero_iff_pass_vertices_injective γ hγ).mp hcontact
  have hclose : orientedSource (γ 0) = orientedTarget (γ (Fin.last m)) :=
    (Finset.mem_filter.mp hγ.2).2.1.symm
  intro i j hij
  induction i using Fin.cases with
  | zero =>
    induction j using Fin.cases with
    | zero => rfl
    | succ j =>
      have heq : closedWalkPassVertex γ hγ (Fin.last m) =
          closedWalkPassVertex γ hγ j.castSucc := by
        simpa [closedWalkPassVertex, planeLiftVertex, hclose, Vertex] using hij
      have hindex := hinj heq
      exact False.elim (Fin.castSucc_ne_last j hindex.symm)
  | succ i =>
    induction j using Fin.cases with
    | zero =>
      have heq : closedWalkPassVertex γ hγ i.castSucc =
          closedWalkPassVertex γ hγ (Fin.last m) := by
        simpa [closedWalkPassVertex, planeLiftVertex, hclose, Vertex] using hij
      have hindex := hinj heq
      exact False.elim (Fin.castSucc_ne_last i hindex)
    | succ j =>
      have heq : closedWalkPassVertex γ hγ i.castSucc =
          closedWalkPassVertex γ hγ j.castSucc := by
        simpa [closedWalkPassVertex, planeLiftVertex, Vertex] using hij
      exact congrArg Fin.succ (Fin.castSucc_inj.mp (hinj heq))

/-- 持ち上げ点の一成分 `s(x)+L a = s(y)+L b` から `x = y` を得る。
差 `s(x)-s(y) = L(b-a)` は `L` の倍数で、代表が `0` 以上 `L` 未満なので絶対値は `L` 未満であり零になる。
代表写像 `s` は剰余類ごとにただ一つの代表を取るので `x = y` である。 -/
theorem residueRepresentative_eq_of_add_mul_eq (L : ℕ) [NeZero L] (x y : ZMod L) (a b : ℤ)
    (h : residueRepresentative L x + (L : ℤ) * a = residueRepresentative L y + (L : ℤ) * b) :
    x = y := by
  have hdiff : residueRepresentative L x - residueRepresentative L y = (L : ℤ) * (b - a) := by
    rw [mul_sub]; linarith
  have hx0 := residueRepresentative_nonneg L x
  have hy0 := residueRepresentative_nonneg L y
  have hxL := residueRepresentative_lt L x
  have hyL := residueRepresentative_lt L y
  have hzero : residueRepresentative L x - residueRepresentative L y = 0 :=
    Int.eq_zero_of_abs_lt_dvd ⟨b - a, hdiff⟩ (abs_sub_lt_iff.mpr ⟨by omega, by omega⟩)
  apply ZMod.val_injective L
  unfold residueRepresentative at hzero
  omega

/-- `claim_vertex_simple_plane_lift_points_distinct` for the actual closed walk.
本文の段どおり、持ち上げ点の座標表示（`planeLift_coordinates`）の各成分から通過の頂点の一致を得て、
零接触から従う通過の頂点の相異（`planeLiftVertex_injective_of_no_contacts`）に帰着する。 -/
theorem vertexSimplePlaneLift_points_distinct {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hcontact : contactPairCount γ hγ = 0) :
    Function.Injective (fun i : Fin (m + 1) => planeLift γ i.castSucc) := by
  intro i j hij
  change planeLift γ i.castSucc = planeLift γ j.castSucc at hij
  apply planeLiftVertex_injective_of_no_contacts γ hγ hcontact
  rw [planeLift_coordinates γ hγ.1 i.castSucc, planeLift_coordinates γ hγ.1 j.castSucc,
    Prod.mk.injEq] at hij
  exact Prod.ext (residueRepresentative_eq_of_add_mul_eq L _ _ _ _ hij.1)
    (residueRepresentative_eq_of_add_mul_eq L _ _ _ _ hij.2)

end Ising2DLambda.KacWard
