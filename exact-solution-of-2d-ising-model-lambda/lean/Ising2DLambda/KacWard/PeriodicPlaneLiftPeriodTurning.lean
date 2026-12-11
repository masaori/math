/-
周期持ち上げの一歩を元の辺の変位として読む補題と、巡回隣接和を剰余類の和へ書き換える補題。
一周期の回転和の同定は、実際の閉じた非後退辺列について `PeriodicPlaneLiftPeriodTurningOfWalk` が述べる。
-/
import Ising2DLambda.KacWard.PeriodicLiftStepRepetition
import Ising2DLambda.KacWard.PlaneProjectionCyclicTurning
import Ising2DLambda.KacWard.CyclicShiftAdjacentSum
import Ising2DLambda.KacWard.DirectionUnitVector

namespace Ising2DLambda.KacWard


/-- `def_plane_displacement` の行・列の二成分を、辺の種類と向きから読む。 -/
def orientedEdgeLatticeStep {L : ℕ} (e : OrientedEdge L) : ℤ × ℤ :=
  if e.1.val < L ^ 2 then (if e.2 then (0, -1) else (0, 1))
  else (if e.2 then (-1, 0) else (1, 0))

theorem orientedEdgeLatticeStep_eq_directionUnitVector {L : ℕ}
    (e : OrientedEdge L) :
    orientedEdgeLatticeStep e = directionUnitVector (directionNumber e) := by
  rcases e with ⟨edge, reverse⟩
  by_cases hh : edge.val < L ^ 2 <;> cases reverse <;>
    simp [orientedEdgeLatticeStep, directionUnitVector, directionNumber, hh] <;> decide

theorem orientedEdgeLatticeStep_unit {L : ℕ} (e : OrientedEdge L) :
    orientedEdgeLatticeStep e = (0, 1) ∨ orientedEdgeLatticeStep e = (1, 0) ∨
      orientedEdgeLatticeStep e = (0, -1) ∨ orientedEdgeLatticeStep e = (-1, 0) := by
  rcases e with ⟨edge, reverse⟩
  by_cases hh : edge.val < L ^ 2 <;> cases reverse <;>
    simp [orientedEdgeLatticeStep, hh]

theorem orientedEdgeLatticeStep_direction {L : ℕ} (e : OrientedEdge L) :
    unitStepDirection (orientedEdgeLatticeStep e) = directionNumber e := by
  rcases e with ⟨edge, reverse⟩
  by_cases hh : edge.val < L ^ 2 <;> cases reverse <;>
    norm_num [orientedEdgeLatticeStep, unitStepDirection, directionNumber, hh]

/-- 漸化式の最後の一歩には、端点の周期並進を代入する。一周期の外の一歩は、周期の並進
（`periodicPlaneLift_translate`、周期持ち上げの定義と整数除法だけによる）で一周期内へ戻す。 -/
theorem periodicPlaneLift_step_edgeDisplacement
    (m L : ℕ) [NeZero m] (base : ℤ → ℤ × ℤ) (wv wh : ℤ)
    (γ : ZMod m → OrientedEdge L)
    (hstep : ∀ j : ℕ, j < m →
      base ((j : ℤ) + 1) = base j + orientedEdgeLatticeStep (γ (j : ZMod m)))
    (hend : base m = base 0 + windingShift L wv wh) (k : ℤ) :
    periodicPlaneLift m base L wv wh (k + 1) - periodicPlaneLift m base L wv wh k =
      orientedEdgeLatticeStep (γ (k : ZMod m)) := by
  have hm : 0 < m := NeZero.pos m
  have hmz : (m : ℤ) ≠ 0 := by omega
  have hbase (j : ℕ) (hj : j < m) : periodicPlaneLift m base L wv wh j = base j := by
    simp [periodicPlaneLift,
      Int.emod_eq_of_lt (by omega : (0 : ℤ) ≤ j) (by omega : (j : ℤ) < m),
      Int.ediv_eq_zero_of_lt (by omega : (0 : ℤ) ≤ j) (by omega : (j : ℤ) < m)]
  have hterminal : periodicPlaneLift m base L wv wh m = base m := by
    simp [periodicPlaneLift, Int.ediv_self hmz, hend]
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
  -- 整数除法 `k = (k mod m) + (k div m)·m` と周期の並進で一周期内の一歩へ戻す（負の `k` も含む）。
  have hdiv : k = k / (m : ℤ) * m + k % m := (Int.ediv_mul_add_emod k m).symm
  have hnext : periodicPlaneLift m base L wv wh (k + 1) =
      periodicPlaneLift m base L wv wh (k % m + 1) + (k / m) • windingShift L wv wh := by
    rw [← periodicPlaneLift_translate m L hm]
    congr 1
    omega
  have hcur : periodicPlaneLift m base L wv wh k =
      periodicPlaneLift m base L wv wh (k % m) + (k / m) • windingShift L wv wh := by
    rw [← periodicPlaneLift_translate m L hm]
    congr 1
    omega
  calc
    _ = periodicPlaneLift m base L wv wh (k % m + 1) -
        periodicPlaneLift m base L wv wh (k % m) := by
      rw [hnext, hcur]
      abel
    _ = periodicPlaneLift m base L wv wh (((k : ZMod m).val : ℤ) + 1) -
        periodicPlaneLift m base L wv wh ((k : ZMod m).val : ℤ) := by
      rw [ZMod.val_intCast]
    _ = orientedEdgeLatticeStep (γ ((k : ZMod m).val : ZMod m)) :=
      hfinite _ (ZMod.val_lt _)
    _ = orientedEdgeLatticeStep (γ (k : ZMod m)) := by rw [ZMod.natCast_zmod_val]

/-- 一周期内の最後の項を剰余類の零番目へ戻す。 -/
theorem cyclicAdjacentSum_zmod {α : Type*} (weight : α → α → ℤ)
    (m : ℕ) [NeZero m] (v : ZMod m → α) :
    cyclicAdjacentSum weight m (fun j => v (j : ZMod m)) =
      ∑ j : ZMod m, weight (v j) (v (j + 1)) := by
  let f : ℕ → ℤ := fun j => weight (v (j : ZMod m))
    (v ((j + 1 : ℕ) : ZMod m))
  have hcast (i : Fin m) : ZMod.finEquiv m i = (i.val : ZMod m) := by
    cases m with
    | zero => exact Fin.elim0 i
    | succ n => exact (ZMod.natCast_zmod_val (n := n + 1) i).symm
  have hsum : (∑ j : ZMod m, weight (v j) (v (j + 1))) =
      ∑ j ∈ Finset.range m, f j := by
    calc
      _ = ∑ i : Fin m, weight (v (ZMod.finEquiv m i))
          (v (ZMod.finEquiv m i + 1)) :=
        (Equiv.sum_comp (ZMod.finEquiv m).toEquiv
          (fun j => weight (v j) (v (j + 1)))).symm
      _ = ∑ i : Fin m, f i.val := by
        apply Finset.sum_congr rfl
        intro i _
        simp only [hcast, f, Nat.cast_add, Nat.cast_one]
      _ = ∑ j ∈ Finset.range m, f j := Fin.sum_univ_eq_sum_range f m
  have hm : m - 1 + 1 = m := Nat.sub_add_cancel (NeZero.one_le : 1 ≤ m)
  have hlast : f (m - 1) = weight (v ((m - 1 : ℕ) : ZMod m)) (v 0) := by
    dsimp only [f]
    rw [hm, ZMod.natCast_self]
  calc
    _ = (∑ j ∈ Finset.range (m - 1), f j) + f (m - 1) := by
      rw [hlast]
      simp only [cyclicAdjacentSum, f, Nat.cast_zero]
    _ = ∑ j ∈ Finset.range (m - 1 + 1), f j :=
      (Finset.sum_range_succ f (m - 1)).symm
    _ = ∑ j ∈ Finset.range m, f j := by rw [hm]
    _ = _ := hsum.symm

end Ising2DLambda.KacWard
