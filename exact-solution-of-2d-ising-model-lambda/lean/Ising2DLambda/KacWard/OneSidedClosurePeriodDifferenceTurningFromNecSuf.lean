/-
周期数差の合成を、実際の一側閉包へ特殊化する。
射影の単位性、四部分の同定、戻り周期は具体的な既存補題から得て、元周期の回転和は仮定で受ける。
-/
import Ising2DLambda.KacWard.OneSidedClosurePeriodDifferenceTurning
import Ising2DLambda.KacWard.OneSidedClosureCyclicSumFromNecSuf
import Ising2DLambda.NecSuf.KacWard.OneSidedClosurePeriodDifferenceTurning

namespace Ising2DLambda.KacWard

open Ising2DLambda.NecSuf.KacWard

/-- 本文の第一部分。周期持ち上げの一歩は、商と余りの読み替えにより平面持ち上げの一歩であり、
単位格子ベクトルである。余りが最後の添字なら端点の周期並進を代入する。 -/
theorem periodicPlaneLift_step_unit_of_remainder
    (m L : ℕ) [NeZero m] (base : ℤ → ℤ × ℤ) (wv wh : ℤ)
    (γ : ZMod m → OrientedEdge L)
    (hstep : ∀ j : ℕ, j < m →
      base ((j : ℤ) + 1) = base j + orientedEdgeLatticeStep (γ (j : ZMod m)))
    (hend : base m = base 0 + windingShift L wv wh) (k : ℤ) :
    let u := periodicPlaneLift m base L wv wh (k + 1) - periodicPlaneLift m base L wv wh k
    u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0) := by
  have hm : 0 < m := NeZero.pos m
  have hmz : (m : ℤ) ≠ 0 := by omega
  have hbase (j : ℕ) (hj : j < m) : periodicPlaneLift m base L wv wh j = base j := by
    simp [periodicPlaneLift,
      Int.emod_eq_of_lt (by omega : (0 : ℤ) ≤ j) (by omega : (j : ℤ) < m),
      Int.ediv_eq_zero_of_lt (by omega : (0 : ℤ) ≤ j) (by omega : (j : ℤ) < m)]
  have hterminal : periodicPlaneLift m base L wv wh m = base m := by
    simp [periodicPlaneLift, Int.ediv_self hmz, hend]
  -- 余り r の一歩: r + 1 < m なら P_{r+1} - P_r、r = m - 1 なら端点の並進で P_m - P_{m-1}
  have hfinite (j : ℕ) (hj : j < m) :
      periodicPlaneLift m base L wv wh ((j : ℤ) + 1) -
          periodicPlaneLift m base L wv wh j = orientedEdgeLatticeStep (γ (j : ZMod m)) := by
    have hnext : periodicPlaneLift m base L wv wh ((j : ℤ) + 1) = base ((j : ℤ) + 1) := by
      by_cases hlt : j + 1 < m
      · exact_mod_cast hbase (j + 1) hlt
      · have heq : (j : ℤ) + 1 = m := by omega
        rw [heq, hterminal]
    rw [hnext, hbase j hj, hstep j hj]
    abel
  -- 商と余りの読み替え k = (k mod m) + (k div m)·m
  have hdiv : k = k / (m : ℤ) * m + k % m := (Int.ediv_mul_add_emod k m).symm
  have hleft : k + 1 = (k % m + 1) + (k / m) * m := by omega
  have hright : k = k % m + (k / m) * m := by omega
  have hr0 : 0 ≤ k % (m : ℤ) := Int.emod_nonneg k hmz
  have hrm : k % (m : ℤ) < m := Int.emod_lt_of_pos k (by omega)
  have hrcast : ((k % (m : ℤ)).toNat : ℤ) = k % m := Int.toNat_of_nonneg hr0
  have hreduce :
      periodicPlaneLift m base L wv wh (k + 1) - periodicPlaneLift m base L wv wh k =
        periodicPlaneLift m base L wv wh (((k % (m : ℤ)).toNat : ℤ) + 1) -
          periodicPlaneLift m base L wv wh ((k % (m : ℤ)).toNat : ℤ) := by
    rw [hrcast]
    calc
      _ = periodicPlaneLift m base L wv wh ((k % m + 1) + (k / m) * m) -
          periodicPlaneLift m base L wv wh (k % m + (k / m) * m) := by
        rw [← hleft, ← hright]
      _ = _ := by
        rw [periodicPlaneLift_translate m L hm, periodicPlaneLift_translate m L hm]
        simp only [add_sub_add_right_eq_sub]
  dsimp only
  rw [hreduce, hfinite _ (by omega)]
  exact orientedEdgeLatticeStep_unit _

theorem oneSidedClosure_periodDifferenceTurning_from_necSuf
    (m L : ℕ) [NeZero m] [NeZero L] (base : ℤ → ℤ × ℤ) (wv wh k₀ : ℤ) (t c : ℕ)
    (γ : ZMod m → OrientedEdge L)
    (hstep : ∀ j : ℕ, j < m →
      base ((j : ℤ) + 1) = base j + orientedEdgeLatticeStep (γ (j : ZMod m)))
    (hend : base m = base 0 + windingShift L wv wh)
    (hn : 0 < L * wh.natAbs + L * wv.natAbs)
    (hb : 0 < t * (wh.natAbs + wv.natAbs)) (hc : 0 < c) (original : ℤ)
    (hperiodTurning : cyclicAdjacentSum latticeStepTurning m
        (fun j => periodicPlaneLift m base L wv wh (k₀ + j + 1) -
          periodicPlaneLift m base L wv wh (k₀ + j)) = original)
    (hΓ' : closedNonbacktrackingWalk
      (planeUnitPathTorusProjection L (oneSidedClosureLength m L wv wh t (c + 1) - 1 + 1)
        (fun i : Fin (oneSidedClosureLength m L wv wh t (c + 1) - 1 + 1 + 1) =>
          oneSidedClosurePoint m L base wv wh k₀ t (c + 1) i.val)))
    (hΓ : closedNonbacktrackingWalk
      (planeUnitPathTorusProjection L (oneSidedClosureLength m L wv wh t c - 1 + 1)
        (fun i : Fin (oneSidedClosureLength m L wv wh t c - 1 + 1 + 1) =>
          oneSidedClosurePoint m L base wv wh k₀ t c i.val))) :
    cyclicTotalTurning _ hΓ' - cyclicTotalTurning _ hΓ = original := by
  classical
  let p := fun i : ℕ => periodicPlaneLift m base L wv wh (k₀ + i)
  let b := t * (wh.natAbs + wv.natAbs)
  let n := L * wh.natAbs + L * wv.natAbs
  let D := iteratedTransverseStaircase wh wv 0
  let u : Fin m → ℤ × ℤ := fun i => p (i.val + 1) - p i.val
  let v : Fin b → ℤ × ℤ := fun i => D (i.val + 1) - D i.val
  let r : Fin n → ℤ × ℤ := fun i => negatedParallelStaircaseStep L wh wv i.val
  let x : Fin b → ℤ × ℤ := fun i => D (b - (i.val + 1)) - D (b - i.val)
  let N := oneSidedClosureLength m L wv wh t
  let W := oneSidedClosurePoint m L base wv wh k₀ t
  let C := fun k => cyclicAdjacentSum latticeStepTurning (N k) (fun j => W k (j + 1) - W k j)
  -- 射影が閉じた非後退辺列である周期数では循環総回転数、そうでなければ C k を取る列
  let T : ℕ → ℤ := fun k =>
    if h : closedNonbacktrackingWalk
        (planeUnitPathTorusProjection L (N k - 1 + 1)
          (fun i : Fin (N k - 1 + 1 + 1) => W k i.val)) then cyclicTotalTurning _ h else C k
  have hm : 0 < m := NeZero.pos m
  have hT : T (c + 1) - T c = original := by
    apply oneSidedClosure_periodDifferenceTurning_necSuf latticeStepTurning
      (extendLatticeWord u) (extendLatticeWord v) (extendLatticeWord r) (extendLatticeWord x)
      T C _ m b n c hm hb hn hc
    · intro k hk
      by_cases h : closedNonbacktrackingWalk
          (planeUnitPathTorusProjection L (N k - 1 + 1)
            (fun i : Fin (N k - 1 + 1 + 1) => W k i.val))
      · simp only [T, dif_pos h]
        exact oneSidedClosureProjection_cyclicTurning_eq_lattice m L base wv wh k₀ t k hk
          (oneSidedClosurePoint_unit_steps m L base wv wh k₀ t k
            (periodicPlaneLift_step_unit_of_remainder m L base wv wh γ hstep hend) hn hb hk) h
      · simp only [T, dif_neg h]
    · intro k hk
      exact oneSidedClosure_cyclicTurning_identification_from_necSuf m L base wv wh k₀ t k hm hn hb hk
    · calc
        _ = cyclicAdjacentSum latticeStepTurning m (fun j => p (j + 1) - p j) :=
          cyclicTurning_extend_finite_word m hm _
        _ = _ := by
          simpa [p, Nat.cast_add, add_assoc] using hperiodTurning
    · calc
        _ = cyclicAdjacentSum latticeStepTurning n (negatedParallelStaircaseStep L wh wv) :=
          cyclicTurning_extend_finite_word n hn _
        _ = 0 := negatedParallelStaircase_turning_via_projection L wh wv hn
  have hT' : T (c + 1) = cyclicTotalTurning _ hΓ' := dif_pos hΓ'
  have hT0 : T c = cyclicTotalTurning _ hΓ := dif_pos hΓ
  rw [← hT', ← hT0]
  exact hT

end Ising2DLambda.KacWard
