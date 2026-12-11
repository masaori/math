/-
章「Onsager 閉形式への接続」の
「非零巻き付きの頂点単純な閉路の循環総回転数は零である」
（`claim_nonzero_winding_simple_cycle_turning_zero`）の具体版。

人手証明と同じ順に組む。一側閉包の基点 `k₀`（一周期の横断座標の最大を達成する添字）と反復回数 `t = 1` を取り、
周期数 `c = 1, 2, 3` の一側閉包の射影 `Γ_c` を作る。整数 `a := t∘(Γ_1) - t∘(γ)`、`b := t∘(γ)` について
`a + c b = t∘(Γ_c)` を周期数差の等式（`claim_one_sided_closure_period_difference_turning` の具体版）で示し、
`t∘(Γ_c) ∈ {4, -4}`（`claim_one_sided_closure_projection_cyclic_turning` の具体版）と合わせて
三項の補題（`claim_three_term_pm_four_difference_zero` の具体版）へ渡す。

住処は ℤ だけである。
-/
import Ising2DLambda.KacWard.OneSidedClosureProjectionCyclicTurning
import Ising2DLambda.KacWard.OneSidedClosurePeriodDifferenceTurningFromWalk
import Ising2DLambda.KacWard.ThreeTermPmFourDifferenceZero
import Ising2DLambda.KacWard.StepTurningDirectionPair
import Ising2DLambda.KacWard.WalkBoundaryVertexTurnSum

open scoped BigOperators

namespace Ising2DLambda.KacWard

/-- `claim_nonzero_winding_simple_cycle_turning_zero` の具体版。 -/
theorem nonzeroWindingSimpleCycle_cyclicTotalTurning_zero {L m : ℕ} [NeZero L]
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
  -- 射影の循環総回転数が正負四であること
  have hpm := oneSidedClosureProjection_cyclicTurning γ hγ hcontact hwind k₀ hmax
  -- 反復回数 t = 1 の周期数差（c = 1, 2）: Γ_1, Γ_2, Γ_3 は閉じた非後退辺列で、隣り合う差は t∘(γ)
  obtain ⟨hΓ2, hΓ1, hd1⟩ :=
    oneSidedClosureFromWalk_periodDifferenceTurning γ hγ hwind k₀ hmax 1 1 (by omega) (by omega)
  obtain ⟨hΓ3, hΓ2', hd2⟩ :=
    oneSidedClosureFromWalk_periodDifferenceTurning γ hγ hwind k₀ hmax 1 2 (by omega) (by omega)
  let T1 := cyclicTotalTurning _ hΓ1
  let T2 := cyclicTotalTurning _ hΓ2
  let T3 := cyclicTotalTurning _ hΓ3
  have hT1 : T1 = 4 ∨ T1 = -4 := by
    obtain ⟨_, h⟩ := hpm 1 1 (by omega) (by omega)
    exact h
  have hT2 : T2 = 4 ∨ T2 = -4 := by
    obtain ⟨_, h⟩ := hpm 1 2 (by omega) (by omega)
    exact h
  have hT3 : T3 = 4 ∨ T3 = -4 := by
    obtain ⟨_, h⟩ := hpm 1 3 (by omega) (by omega)
    exact h
  -- 本文の a, b
  let b : ℤ := cyclicTotalTurning γ hγ
  let a : ℤ := T1 - b
  have h12 : T2 - T1 = b := hd1
  have h23 : T3 - T2 = b := hd2
  have h1 : a + 1 * b = T1 := by
    calc a + 1 * b = T1 - b + b := by simp [a]   -- a, b の定義
      _ = T1 := by ring                          -- ℤ の四則
  have h2 : a + 2 * b = T2 := by
    calc a + 2 * b = T1 + b := by simp only [a]; ring   -- a, b の定義と ℤ の四則
      _ = T2 := by omega                                -- 周期数差 c = 1
  have h3 : a + 3 * b = T3 := by
    calc a + 3 * b = T2 + b := by rw [← h2]; ring       -- 上の a + 2b = T_2 と ℤ の四則
      _ = T3 := by omega                                -- 周期数差 c = 2
  have hthree := threeTermPmFour_difference_zero a b
    (by rw [one_mul] at h1; rw [h1]; exact hT1)
    (by rw [h2]; exact hT2)
    (by rw [h3]; exact hT3)
  exact hthree.1

end Ising2DLambda.KacWard
