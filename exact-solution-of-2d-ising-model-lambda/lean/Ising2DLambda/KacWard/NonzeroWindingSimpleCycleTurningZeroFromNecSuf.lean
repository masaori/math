/-
「非零巻き付きの頂点単純な閉路の循環総回転数は零である」の導出版。
必要十分版 `nonzero_winding_cycle_turning_zero_necSuf` を、加法群 ℤ、二値 `4`・`-4`、
辺列を実際の閉歩道の一側閉包の射影の循環総回転数（周期数 `c` の射影が閉じた非後退辺列でなければ零を置く）として特殊化し、
具体版と同じ結論を得る。周期数差と正負四は具体版と同じ補題から得る。
-/
import Ising2DLambda.KacWard.NonzeroWindingSimpleCycleTurningZero
import Ising2DLambda.NecSuf.KacWard.NonzeroWindingSimpleCycleTurningZero

namespace Ising2DLambda.KacWard

theorem nonzeroWindingSimpleCycle_cyclicTotalTurning_zero_from_necSuf {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ)
    (hcontact : contactPairCount γ hγ = 0)
    (hwind : (horizontalDirectedWindingNumber γ,
      verticalDirectedWindingNumber γ) ≠ (0, 0)) :
    cyclicTotalTurning γ hγ = 0 := by
  -- 一周期の横断座標の最大を達成する添字を基点 k₀ に取る
  obtain ⟨k, hk, hkmax⟩ := Finset.exists_max_image (Finset.range (m + 1))
    (fun i : ℕ => windingTransverseCoordinateFromWalk γ (periodicPlaneLiftFromWalk γ i))
    ⟨0, Finset.mem_range.mpr (by omega)⟩
  let k₀ : ℤ := k
  have hmax : ∀ i : ℕ, i < m + 1 →
      windingTransverseCoordinateFromWalk γ (periodicPlaneLiftFromWalk γ i) ≤
        windingTransverseCoordinateFromWalk γ (periodicPlaneLiftFromWalk γ k₀) :=
    fun i hi => hkmax i (Finset.mem_range.mpr hi)
  have hpm := oneSidedClosureProjection_cyclicTurning γ hγ hcontact hwind k₀ hmax
  classical
  let W := fun c => oneSidedClosurePoint (m + 1) L (planeLiftIntegerBase γ)
    (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) k₀ 1 c
  let N := fun c => oneSidedClosureLength (m + 1) L
    (verticalDirectedWindingNumber γ) (horizontalDirectedWindingNumber γ) 1 c
  let T : ℕ → ℤ := fun c =>
    if h : closedNonbacktrackingWalk
        (planeUnitPathTorusProjection L (N c - 1 + 1)
          (fun i : Fin (N c - 1 + 1 + 1) => W c i.val)) then cyclicTotalTurning _ h else 0
  -- 回転数の関数: 元の辺列（none）と周期数 c の閉包（some c）
  let turn : Option ℕ → ℤ := fun w => w.elim (cyclicTotalTurning γ hγ) T
  have hT (c : ℕ) (hc : 0 < c) : T c = 4 ∨ T c = -4 := by
    obtain ⟨hΓ, hfour⟩ := hpm 1 c (by omega) hc
    have hTc : T c = cyclicTotalTurning _ hΓ := dif_pos hΓ
    rw [hTc]
    exact hfour
  have hdiff (c : ℕ) (hc : 0 < c) : T (c + 1) = T c + cyclicTotalTurning γ hγ := by
    obtain ⟨hΓ', hΓ, h⟩ :=
      oneSidedClosureFromWalk_periodDifferenceTurning γ hγ hwind k₀ hmax 1 c (by omega) hc
    have hT' : T (c + 1) = cyclicTotalTurning _ hΓ' := dif_pos hΓ'
    have hT0 : T c = cyclicTotalTurning _ hΓ := dif_pos hΓ
    rw [hT', hT0]
    omega
  exact Ising2DLambda.NecSuf.KacWard.nonzero_winding_cycle_turning_zero_necSuf
    turn none some 4 (-4) (by norm_num) hdiff hT

end Ising2DLambda.KacWard
