/-
単位格子路のトーラス射影（`def_plane_unit_path_torus_projection`）の循環総回転数
（`def_cyclic_total_turning`）を、歩ベクトルの回転の重み（`def_lattice_turning_weight`）の循環隣接和で読む
三つの主張の具体版。住処は ℤ と有限剰余類だけである。

  本文の主張                                                       このファイル
  方向差が二でない単位歩の対では一歩の回転数は整数の重みに等しい
    （claim_unit_step_direction_pair_turning）                     `unitStep_stepTurning`
  単位歩の閉じた非後退列では循環総回転数は回転の重みの循環隣接和に等しい
    （claim_lattice_turning_weight_step_turning_agreement）         `latticeTurning_cyclicTotalTurning_agreement`
  平面単位路の射影回転数と歩ベクトルの循環隣接和は一致する
    （claim_plane_projection_cyclic_turning）                      `planeProjection_cyclicTurning`
-/
import Ising2DLambda.KacWard.StepTurningDirectionPair
import Ising2DLambda.KacWard.CyclicTotalTurning
import Ising2DLambda.KacWard.PlaneSimpleCycleTorusProjection

open scoped BigOperators

namespace Ising2DLambda.KacWard

/-- `claim_unit_step_direction_pair_turning`。後続辺 `f ∈ Next(e)` の方向番号の差は二でないので、
一歩の回転数は方向番号の差の三場合で読め（`def_step_turning`）、方向番号を単位歩の番号 `d` で
置き換えると十二通りの表（`unitStepDirection_turning`）で整数の重みに一致する。 -/
theorem unitStep_stepTurning {L : ℕ} [NeZero L] (e f : OrientedEdge L)
    (hf : f ∈ nonbacktrackingSuccessors e) (u v : ℤ × ℤ)
    (hu : u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0))
    (hv : v = (0, 1) ∨ v = (1, 0) ∨ v = (0, -1) ∨ v = (-1, 0))
    (he : directionNumber e = unitStepDirection u)
    (hfd : directionNumber f = unitStepDirection v) :
    stepTurning e f = latticeStepTurning u v := by
  -- def_step_turning の三場合を方向番号の差で読む
  rw [stepTurning_eq_directionPairTurning e f hf]
  -- dir(e) = d(u)、dir(f) = d(v) を代入する
  rw [he, hfd]
  -- 十二通りの表
  exact unitStepDirection_turning u v hu hv

/-- 本文の「方向単位ベクトルの四つの値を見ると、二つの方向番号の方向単位ベクトルが互いの逆ベクトルで
あることは差が二であることと同値」の、単位歩の番号 `d` についての向き。 -/
theorem unitStepDirection_eq_add_two_imp_neg (u v : ℤ × ℤ)
    (hu : u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0))
    (hv : v = (0, 1) ∨ v = (1, 0) ∨ v = (0, -1) ∨ v = (-1, 0))
    (h : unitStepDirection v = unitStepDirection u + 2) : v = -u := by
  rcases hu with rfl | rfl | rfl | rfl <;>
    rcases hv with rfl | rfl | rfl | rfl <;>
    revert h <;> decide

/-- `def_nonbacktracking_successors` の集合の条件を満たす辺は後続辺の集合に属する。 -/
theorem mem_nonbacktrackingSuccessors_of {L : ℕ} (e f : OrientedEdge L)
    (hconn : orientedTarget e = orientedSource f) (hne : f ≠ reversal e) :
    f ∈ nonbacktrackingSuccessors e :=
  Finset.mem_filter.mpr ⟨Finset.mem_univ _, hconn, hne⟩


/-- 単位歩の列で隣接する歩（末歩と始歩の対を含む）が逆向きでなく、射影の終点と始点が一致するなら、
射影 `Π(W)` は閉じた非後退辺列である。接続は射影の端点（`projectedUnitStep_endpoints`）から、
反転でないことは反転が方向番号を二進めること（`claim_reversal_direction_shift`）と射影の方向が
歩の方向であること（`projectedUnitStep_direction`）から読む。 -/
theorem planeUnitPathTorusProjection_closedNonbacktracking_of_nonreversing
    (L : ℕ) [NeZero L] (m : ℕ) (W : ℕ → ℤ × ℤ)
    (hunit : ∀ j < m + 1, let u := W (j + 1) - W j
      u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0))
    (hadjacent : ∀ s, s + 1 < m + 1 →
      W (s + 1 + 1) - W (s + 1) ≠ -(W (s + 1) - W s))
    (hclose : W (0 + 1) - W 0 ≠ -(W (m + 1) - W m))
    (hclosed : planeVertexProjection L (W (m + 1)) = planeVertexProjection L (W 0)) :
    closedNonbacktrackingWalk
      (planeUnitPathTorusProjection L (m + 1) (fun i : Fin (m + 1 + 1) => W i.val)) := by
  let E : ℕ → OrientedEdge L := fun j => projectedUnitStep L (W j) (W (j + 1) - W j)
  -- 射影の端点: src(E_j) = vt(W_j)、tgt(E_j) = vt(W_{j+1})
  have hend (j : ℕ) (hj : j < m + 1) :
      orientedSource (E j) = planeVertexProjection L (W j) ∧
        orientedTarget (E j) = planeVertexProjection L (W (j + 1)) :=
    planeUnitPathTorusProjection_endpoints L (m + 1) (fun i : Fin (m + 1 + 1) => W i.val)
      ⟨j, hj⟩ (hunit j hj)
  -- 反転でないこと: E_k = ι(E_j) なら d(u_k) = d(u_j) + 2、従って u_k = -u_j
  have hnotrev (j k : ℕ) (hj : j < m + 1) (hk : k < m + 1)
      (hne : W (k + 1) - W k ≠ -(W (j + 1) - W j)) : E k ≠ reversal (E j) := by
    intro h
    have hd := congrArg directionNumber h
    rw [directionNumber_reversal] at hd
    simp only [E, projectedUnitStep_direction] at hd
    exact hne (unitStepDirection_eq_add_two_imp_neg _ _ (hunit j hj) (hunit k hk) hd)
  have hmem (j k : ℕ) (hj : j < m + 1) (hk : k < m + 1)
      (hconn : orientedTarget (E j) = orientedSource (E k))
      (hne : W (k + 1) - W k ≠ -(W (j + 1) - W j)) :
      E k ∈ nonbacktrackingSuccessors (E j) :=
    mem_nonbacktrackingSuccessors_of (E j) (E k) hconn (hnotrev j k hj hk hne)
  constructor
  · intro i
    change E (i.val + 1) ∈ nonbacktrackingSuccessors (E i.val)
    apply hmem i.val (i.val + 1) (by omega) (by omega)
    · rw [(hend i.val (by omega)).2, (hend (i.val + 1) (by omega)).1]
    · exact hadjacent i.val (by omega)
  · change E 0 ∈ nonbacktrackingSuccessors (E m)
    apply hmem m 0 (by omega) (by omega)
    · rw [(hend m (by omega)).2, (hend 0 (by omega)).1, hclosed]
    · exact hclose

/-- 本文「直進・左回転・右回転の三場合は一歩の回転数の三場合と一致する」。逆向きでない単位歩の対では、
方向番号の対の回転数は回転の型の値に等しい。 -/
private theorem unitStepDirection_pairTurning_turnValue (u v : ℤ × ℤ)
    (hu : u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0))
    (hv : v = (0, 1) ∨ v = (1, 0) ∨ v = (0, -1) ∨ v = (-1, 0)) (hback : v ≠ -u) :
    directionPairTurning (unitStepDirection u) (unitStepDirection v) =
      turnValue (latticeTurnOfSteps u v) := by
  rcases hu with rfl | rfl | rfl | rfl <;>
    rcases hv with rfl | rfl | rfl | rfl <;>
    revert hback <;> decide

/-- `claim_lattice_turning_weight_step_turning_agreement`。単位歩の列で隣接する歩（末歩と始歩の対を含む）が
逆向きでなく、射影が閉じているなら、射影は閉じた非後退辺列で、その循環総回転数は回転の重みの循環隣接和に等しい。 -/
theorem latticeTurning_cyclicTotalTurning_agreement (L : ℕ) [NeZero L] (m : ℕ)
    (G : ℕ → ℤ × ℤ)
    (hunit : ∀ s < m + 1, let u := G (s + 1) - G s
      u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0))
    (hadjacent : ∀ s, s + 1 < m + 1 →
      G (s + 1 + 1) - G (s + 1) ≠ -(G (s + 1) - G s))
    (hclose : G (0 + 1) - G 0 ≠ -(G (m + 1) - G m))
    (hclosed : planeVertexProjection L (G (m + 1)) = planeVertexProjection L (G 0)) :
    ∃ hR : closedNonbacktrackingWalk
        (planeUnitPathTorusProjection L (m + 1) (fun i : Fin (m + 1 + 1) => G i.val)),
      cyclicTotalTurning _ hR =
        cyclicAdjacentSum latticeStepTurning (m + 1) (fun s => G (s + 1) - G s) := by
  have hR := planeUnitPathTorusProjection_closedNonbacktracking_of_nonreversing L m G
    hunit hadjacent hclose hclosed
  refine ⟨hR, ?_⟩
  let u : ℕ → ℤ × ℤ := fun s => G (s + 1) - G s
  let E : ℕ → OrientedEdge L := fun j => projectedUnitStep L (G j) (u j)
  -- 各隣接対の照合: τ(E_j, E_k) = ϑ(u_j, u_k)
  have hterm (j k : ℕ) (hj : j < m + 1) (hk : k < m + 1)
      (hf : E k ∈ nonbacktrackingSuccessors (E j)) (hback : u k ≠ -u j) :
      stepTurning (E j) (E k) = latticeStepTurning (u j) (u k) := by
    calc
      stepTurning (E j) (E k)
          = directionPairTurning (directionNumber (E j)) (directionNumber (E k)) :=
        stepTurning_eq_directionPairTurning _ _ hf    -- def_step_turning の三場合
      _ = directionPairTurning (unitStepDirection (u j)) (unitStepDirection (u k)) := by
        simp only [E, projectedUnitStep_direction]   -- 射影は歩の方向を保つ
      _ = turnValue (latticeTurnOfSteps (u j) (u k)) :=
        unitStepDirection_pairTurning_turnValue _ _ (hunit j hj) (hunit k hk) hback
      _ = latticeStepTurning (u j) (u k) :=
        (latticeTurnOfSteps_spec _ _ (hunit j hj) (hunit k hk) hback).2   -- ϑ の三場合
  rw [cyclicTotalTurning_eq]
  rw [show planeUnitPathTorusProjection L (m + 1) (fun i : Fin (m + 1 + 1) => G i.val) =
    fun j : Fin (m + 1) => E j.val from rfl, edgeSequenceTotalTurning_eq_sum_range m E]
  unfold cyclicAdjacentSum
  simp only [Nat.add_sub_cancel]
  congr 1
  · refine Finset.sum_congr rfl (fun i hi => ?_)
    have hi' := Finset.mem_range.mp hi
    have hf : E (i + 1) ∈ nonbacktrackingSuccessors (E i) := hR.1 ⟨i, hi'⟩
    exact hterm i (i + 1) (by omega) (by omega) hf (hadjacent i (by omega))
  · have hf : E 0 ∈ nonbacktrackingSuccessors (E m) := hR.2
    exact hterm m 0 (by omega) (by omega) hf hclose

/-- `claim_plane_projection_cyclic_turning`。平面単位路 `W_0,…,W_{m+1}` の射影 `Π(W)` が閉じた非後退辺列なら、
その循環総回転数は歩ベクトルの循環隣接和に等しい。各項は射影辺の方向が歩の方向であること
（`projectedUnitStep_direction`）と `claim_unit_step_direction_pair_turning` による。 -/
theorem planeProjection_cyclicTurning (L : ℕ) [NeZero L] (m : ℕ) (W : ℕ → ℤ × ℤ)
    (hunit : ∀ j < m + 1, let u := W (j + 1) - W j
      u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0))
    (hΓ : closedNonbacktrackingWalk
      (planeUnitPathTorusProjection L (m + 1) (fun i : Fin (m + 1 + 1) => W i.val))) :
    cyclicTotalTurning _ hΓ =
      cyclicAdjacentSum latticeStepTurning (m + 1) (fun j => W (j + 1) - W j) := by
  let u : ℕ → ℤ × ℤ := fun j => W (j + 1) - W j
  let E : ℕ → OrientedEdge L := fun j => projectedUnitStep L (W j) (u j)
  -- 隣接対ごとに claim_unit_step_direction_pair_turning を当てる
  have hterm (j k : ℕ) (hj : j < m + 1) (hk : k < m + 1)
      (hf : E k ∈ nonbacktrackingSuccessors (E j)) :
      stepTurning (E j) (E k) = latticeStepTurning (u j) (u k) :=
    unitStep_stepTurning (E j) (E k) hf (u j) (u k) (hunit j hj) (hunit k hk)
      (projectedUnitStep_direction L (W j) (u j)) (projectedUnitStep_direction L (W k) (u k))
  -- t∘(Π(W)) = t(Π(W)) + τ(p_m, p_0)、t(Π(W)) = Σ_{j<m} τ(p_j, p_{j+1})
  rw [cyclicTotalTurning_eq]
  rw [show planeUnitPathTorusProjection L (m + 1) (fun i : Fin (m + 1 + 1) => W i.val) =
    fun j : Fin (m + 1) => E j.val from rfl, edgeSequenceTotalTurning_eq_sum_range m E]
  -- C_{m+1}(u) = Σ_{j<m} ϑ(u_j, u_{j+1}) + ϑ(u_m, u_0)
  unfold cyclicAdjacentSum
  simp only [Nat.add_sub_cancel]
  congr 1
  · refine Finset.sum_congr rfl (fun i hi => ?_)
    have hi' := Finset.mem_range.mp hi
    have hf : E (i + 1) ∈ nonbacktrackingSuccessors (E i) := hΓ.1 ⟨i, hi'⟩
    exact hterm i (i + 1) (by omega) (by omega) hf
  · have hf : E 0 ∈ nonbacktrackingSuccessors (E m) := hΓ.2
    exact hterm m 0 (by omega) (by omega) hf

end Ising2DLambda.KacWard
