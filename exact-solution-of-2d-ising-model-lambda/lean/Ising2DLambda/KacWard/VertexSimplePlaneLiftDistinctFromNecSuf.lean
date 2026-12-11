/-
具体版が必要十分版の特殊化として得られることの導出。

剰余類を `ZMod L`、代表写像を `residueRepresentative L`、持ち上げ点の座標表示を `planeLift_coordinates`、
通過の頂点を `orientedTarget ∘ γ`、時点から通過の添字への対応を `0 ↦ m`・`r+1 ↦ r` に取って必要十分版を適用する。
-/
import Ising2DLambda.KacWard.VertexSimplePlaneLiftDistinct
import Ising2DLambda.NecSuf.KacWard.VertexSimplePlaneLiftDistinct

namespace Ising2DLambda.KacWard

open Ising2DLambda.PartitionPolynomial

/-- `claim_vertex_simple_plane_lift_points_distinct` を必要十分版から導く。 -/
theorem vertexSimplePlaneLift_points_distinct_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hcontact : contactPairCount γ hγ = 0) :
    Function.Injective (fun i : Fin (m + 1) => planeLift γ i.castSucc) := by
  have hclose : orientedSource (γ 0) = orientedTarget (γ (Fin.last m)) :=
    (Finset.mem_filter.mp hγ.2).2.1.symm
  let σ : Fin (m + 1) → Fin (m + 1) := Fin.cases (Fin.last m) (fun i => i.castSucc)
  exact Ising2DLambda.NecSuf.KacWard.lift_points_injective_necSuf (L : ℤ)
    (residueRepresentative L) (residueRepresentative_nonneg L) (residueRepresentative_lt L)
    (fun x y h => ZMod.val_injective L (by unfold residueRepresentative at h; exact_mod_cast h))
    (fun i : Fin (m + 1) => planeLift γ i.castSucc)
    (fun i : Fin (m + 1) => planeLiftVertex γ i.castSucc)
    (fun i => verticalPrefix γ i.castSucc) (fun i => horizontalPrefix γ i.castSucc)
    (fun i => planeLift_coordinates γ hγ.1 i.castSucc)
    (fun k => (orientedTarget (γ k) : ZMod L × ZMod L)) σ
    (by
      intro i
      induction i using Fin.cases with
      | zero => simp [σ, planeLiftVertex, hclose]
      | succ i => simp [σ, planeLiftVertex])
    (by
      intro i j hij
      induction i using Fin.cases with
      | zero =>
        induction j using Fin.cases with
        | zero => rfl
        | succ j => exact False.elim (Fin.castSucc_ne_last j (by simpa [σ] using hij.symm))
      | succ i =>
        induction j using Fin.cases with
        | zero => exact False.elim (Fin.castSucc_ne_last i (by simpa [σ] using hij))
        | succ j => exact congrArg Fin.succ (by simpa [σ] using hij))
    ((contactPairCount_eq_zero_iff_pass_vertices_injective γ hγ).mp hcontact)

end Ising2DLambda.KacWard
