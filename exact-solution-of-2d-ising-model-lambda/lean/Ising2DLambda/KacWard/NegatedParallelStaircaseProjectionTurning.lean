/-
`claim_negated_parallel_staircase_turning_zero` の具体版。符号反転した平行階段 `-G_0,…,-G_n` の
トーラス射影 `R_-` は閉じた非後退辺列で、その循環総回転数は零である。

  本文の段                                                    このファイル
  各歩 v_s は単位歩で、平行座標は負                           `negatedParallelStaircaseStep_unit_negative`
  v_t = -v_s なら平行座標の符号に反する（末歩と始歩を含む）    `hback`
  端点の差 -B_γ の両成分は L の倍数なので射影後は閉じる        `hclosed`（`windingParallelStaircase_zero`、
                                                              `windingParallelStaircase_end`、vt の周期性
                                                              `planeVertexProjection_add_mul`）
  照合を適用できる（R_- は閉じた非後退辺列）                   `latticeTurning_cyclicTotalTurning_agreement`
  t∘(R_-) = Σ τ + τ = Σ ϑ(v_s, v_{s+1}) + ϑ(v_{n-1}, v_0)      `cyclicTotalTurning_eq`、各項は `unitStep_stepTurning`
  二区間の長さの全場合で零                                    `negatedParallelStaircase_latticeTurning_zero`
-/
import Ising2DLambda.KacWard.OneSidedParallelReturn
import Ising2DLambda.KacWard.ProjectedWalkCyclicTotalTurning

namespace Ising2DLambda.KacWard

/-- `claim_negated_parallel_staircase_turning_zero`。 -/
theorem negatedParallelStaircase_turning_zero (L : ℕ) [NeZero L] (wh wv : ℤ)
    (hn : 0 < L * wh.natAbs + L * wv.natAbs) :
    ∃ hR : closedNonbacktrackingWalk
        (planeUnitPathTorusProjection L (L * wh.natAbs + L * wv.natAbs - 1 + 1)
          (fun i : Fin (L * wh.natAbs + L * wv.natAbs - 1 + 1 + 1) =>
            -windingParallelStaircase L wh wv i.val)),
      cyclicTotalTurning _ hR = 0 := by
  have hn1 : L * wh.natAbs + L * wv.natAbs - 1 + 1 = L * wh.natAbs + L * wv.natAbs :=
    Nat.sub_add_cancel hn
  let G : ℕ → ℤ × ℤ := fun i => -windingParallelStaircase L wh wv i
  -- 符号反転した点列の歩は negatedParallelStaircaseStep の値
  have hstep (s : ℕ) : G (s + 1) - G s = negatedParallelStaircaseStep L wh wv s := rfl
  -- 各歩は単位歩（claim_winding_parallel_staircase_step_increase の四つの単位歩の符号反転）
  have hunit : ∀ s < L * wh.natAbs + L * wv.natAbs - 1 + 1, let u := G (s + 1) - G s
      u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0) := by
    intro s hs
    dsimp only
    rw [hstep]
    exact (negatedParallelStaircaseStep_unit_negative L wh wv s (by omega)).1
  -- 平行座標がともに負の二歩は逆ベクトルでない
  have hback (s t : ℕ) (hs : s < L * wh.natAbs + L * wv.natAbs)
      (ht : t < L * wh.natAbs + L * wv.natAbs) :
      negatedParallelStaircaseStep L wh wv t ≠ -negatedParallelStaircaseStep L wh wv s := by
    intro hrev
    have hnegative := (negatedParallelStaircaseStep_unit_negative L wh wv t ht).2
    rw [hrev, map_neg] at hnegative
    have := (negatedParallelStaircaseStep_unit_negative L wh wv s hs).2
    omega
  have hadjacent : ∀ s, s + 1 < L * wh.natAbs + L * wv.natAbs - 1 + 1 →
      G (s + 1 + 1) - G (s + 1) ≠ -(G (s + 1) - G s) := by
    intro s hs
    rw [hstep, hstep]
    exact hback s (s + 1) (by omega) (by omega)
  have hclose : G (0 + 1) - G 0 ≠
      -(G (L * wh.natAbs + L * wv.natAbs - 1 + 1) - G (L * wh.natAbs + L * wv.natAbs - 1)) := by
    rw [hstep, hstep]
    exact hback _ 0 (by omega) hn
  -- 端点の差は -B_γ = (-L w_v, -L w_h) で、両成分は L の倍数なので射影後は閉じる
  have hclosed : planeVertexProjection L (G (L * wh.natAbs + L * wv.natAbs - 1 + 1)) =
      planeVertexProjection L (G 0) := by
    rw [hn1]
    have hend : G (L * wh.natAbs + L * wv.natAbs) =
        (0 : ℤ × ℤ) + ((L : ℤ) * -wv, (L : ℤ) * -wh) := by
      change -windingParallelStaircase L wh wv (L * wh.natAbs + L * wv.natAbs) = _
      rw [windingParallelStaircase_end, zero_add, mul_neg, mul_neg]
      rfl
    have hzero : G 0 = 0 := by
      change -windingParallelStaircase L wh wv 0 = 0
      rw [windingParallelStaircase_zero, neg_zero]
    rw [hend, hzero, planeVertexProjection_add_mul]
  -- 回転の重みと一歩の回転数の照合を適用できる: R_- は閉じた非後退辺列
  obtain ⟨hR, -⟩ := latticeTurning_cyclicTotalTurning_agreement L _ G hunit hadjacent
    hclose hclosed
  refine ⟨hR, ?_⟩
  let E : ℕ → OrientedEdge L := fun j => projectedUnitStep L (G j) (G (j + 1) - G j)
  -- 各項: 射影辺の方向番号は歩の方向（def_plane_unit_path_torus_projection）と
  -- claim_unit_step_direction_pair_turning
  have hterm (j k : ℕ) (hj : j < L * wh.natAbs + L * wv.natAbs - 1 + 1)
      (hk : k < L * wh.natAbs + L * wv.natAbs - 1 + 1)
      (hf : E k ∈ nonbacktrackingSuccessors (E j)) :
      stepTurning (E j) (E k) = latticeStepTurning (G (j + 1) - G j) (G (k + 1) - G k) :=
    unitStep_stepTurning (E j) (E k) hf _ _ (hunit j hj) (hunit k hk)
      (projectedUnitStep_direction L _ _) (projectedUnitStep_direction L _ _)
  have hsum : cyclicTotalTurning _ hR = cyclicAdjacentSum latticeStepTurning
      (L * wh.natAbs + L * wv.natAbs - 1 + 1) (fun s => G (s + 1) - G s) := by
    -- t∘(R_-) = Σ_{s≤n-2} τ(r_{s+1}, r_{s+2}) + τ(r_n, r_1)（def_cyclic_total_turning）
    rw [cyclicTotalTurning_eq]
    rw [show planeUnitPathTorusProjection L (L * wh.natAbs + L * wv.natAbs - 1 + 1)
        (fun i : Fin (L * wh.natAbs + L * wv.natAbs - 1 + 1 + 1) => G i.val) =
      fun j : Fin (L * wh.natAbs + L * wv.natAbs - 1 + 1) => E j.val from rfl,
      edgeSequenceTotalTurning_eq_sum_range _ E]
    unfold cyclicAdjacentSum
    simp only [Nat.add_sub_cancel]
    congr 1
    · refine Finset.sum_congr rfl (fun i hi => ?_)
      have hi' := Finset.mem_range.mp hi
      exact hterm i (i + 1) (by omega) (by omega) (hR.1 ⟨i, hi'⟩)
    · exact hterm _ 0 (by omega) (by omega) hR.2
  rw [hsum]
  have hsteps : (fun s => G (s + 1) - G s) = negatedParallelStaircaseStep L wh wv :=
    funext hstep
  rw [hsteps, hn1]
  -- 二区間の長さの全場合で零
  exact negatedParallelStaircase_latticeTurning_zero L wh wv

end Ising2DLambda.KacWard
