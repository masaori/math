/-
章「Onsager 閉形式への接続」の
周期延長した持ち上げの整数横断平行移動（`def_transverse_translate_of_periodic_plane_lift`）の具体版と、
横断移動後の横断座標の等式。住処は ℤ だけである。
-/
import Ising2DLambda.KacWard.PeriodicPlaneLiftTransverseBounded
import Ising2DLambda.KacWard.PlaneLift
import Mathlib.Tactic

namespace Ising2DLambda.KacWard

/-- `def_transverse_translate_of_periodic_plane_lift`。 -/
def transverseTranslatedPeriodicPlaneLift
    (m L : ℕ) (base : ℤ → ℤ × ℤ) (wv wh u k : ℤ) : ℤ × ℤ :=
  periodicPlaneLift m base L wv wh k + u • (wh, -wv)

/-- 実際の閉じた辺列から定める周期持ち上げの整数横断平行移動。 -/
def transverseTranslatedPeriodicPlaneLiftFromWalk {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L) (u k : ℤ) : ℤ × ℤ :=
  periodicPlaneLiftFromWalk γ k +
    u • (horizontalDirectedWindingNumber γ, -verticalDirectedWindingNumber γ)

theorem transverseTranslatedPeriodicPlaneLiftFromWalk_eq {L m : ℕ}
    (γ : Fin (m + 1) → OrientedEdge L) (u k : ℤ) :
    transverseTranslatedPeriodicPlaneLiftFromWalk γ u k =
      transverseTranslatedPeriodicPlaneLift (m + 1) L
        (planeLiftIntegerBase γ) (verticalDirectedWindingNumber γ)
        (horizontalDirectedWindingNumber γ) u k := rfl

/-- 横断平行移動は横断座標を `u(wh²+wv²)` だけ変える。 -/
theorem transverseTranslatedPeriodicPlaneLift_coordinate
    (m L : ℕ) (base : ℤ → ℤ × ℤ) (wv wh u k : ℤ) :
    windingTransverseCoordinate wh wv
        (transverseTranslatedPeriodicPlaneLift m L base wv wh u k) =
      windingTransverseCoordinate wh wv (periodicPlaneLift m base L wv wh k) +
        u * (wh ^ 2 + wv ^ 2) := by
  calc
    _ = windingTransverseCoordinate wh wv
        (periodicPlaneLift m base L wv wh k + u • (wh, -wv)) := rfl
    _ = windingTransverseCoordinate wh wv (periodicPlaneLift m base L wv wh k) +
          windingTransverseCoordinate wh wv (u • (wh, -wv)) := by rw [map_add]
    _ = windingTransverseCoordinate wh wv (periodicPlaneLift m base L wv wh k) +
          u * windingTransverseCoordinate wh wv (wh, -wv) := by
      rw [map_zsmul]
      simp
    _ = _ := by
      have hshift : windingTransverseCoordinate wh wv (wh, -wv) =
          wh ^ 2 + wv ^ 2 := by
        simp [windingTransverseCoordinate]
        ring
      rw [hshift]

end Ising2DLambda.KacWard
