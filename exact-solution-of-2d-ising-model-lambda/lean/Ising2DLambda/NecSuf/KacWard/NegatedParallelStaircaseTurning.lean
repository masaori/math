/-
「符号反転平行階段の循環総回転数は零である」（`claim_negated_parallel_staircase_turning_zero`）の必要十分版。

巻き付き数の住処 ℤ を線形順序可換環 `R` へ広げる。本文の段（隣接差の二区間の表、符号反転した歩、
単位歩と平行座標の負値、非後退、回転の重みとの照合の適用、二区間の相殺）を同じ順で示す。
-/
import Ising2DLambda.NecSuf.KacWard.ReversedParallelStaircaseTurning
import Ising2DLambda.NecSuf.KacWard.WindingParallelStaircase

namespace Ising2DLambda.NecSuf.KacWard

def negatedTwoPhaseStep {G : Type*} [AddCommGroup G]
    (p : ℕ) (a b : G) (s : ℕ) : G :=
  -(twoPhaseStaircase p a b (s + 1) - twoPhaseStaircase p a b s)

/-- 隣接差の符号を反転しても、二区間の順序は変わらない。 -/
theorem negatedTwoPhaseStep_eq_necSuf {G : Type*} [AddCommGroup G]
    (p : ℕ) (a b : G) (s : ℕ) :
    negatedTwoPhaseStep p a b s = twoBlockSequence p (-a) (-b) s := by
  unfold negatedTwoPhaseStep
  rw [twoPhaseStaircase_difference_necSuf]
  by_cases hs : s < p <;> simp [twoBlockSequence, hs]

/-- 二区間の相殺の段。重みには、現れる二値についての対角零と逆順の打ち消しだけを使う。 -/
theorem negatedTwoPhase_cyclicAdjacentSum_zero_necSuf
    {G M : Type*} [AddCommGroup G] [AddCommMonoid M]
    (weight : G → G → M) (p q : ℕ) (a b : G)
    (haa : weight (-a) (-a) = 0) (hbb : weight (-b) (-b) = 0)
    (hab : weight (-a) (-b) + weight (-b) (-a) = 0) :
    cyclicAdjacentSum weight (p + q) (negatedTwoPhaseStep p a b) = 0 := by
  have hsteps : negatedTwoPhaseStep p a b = twoBlockSequence p (-a) (-b) := by
    funext s
    exact negatedTwoPhaseStep_eq_necSuf p a b s
  calc
    cyclicAdjacentSum weight (p + q) (negatedTwoPhaseStep p a b) =
        cyclicAdjacentSum weight (p + q) (twoBlockSequence p (-a) (-b)) :=
      congrArg (cyclicAdjacentSum weight (p + q)) hsteps
    _ = 0 := twoBlock_cyclicAdjacentSum_zero_necSuf weight p q (-a) (-b) haa hbb hab

section Winding

/-- 四つの単位格子ベクトル。 -/
def IsUnitLatticeStep {R : Type*} [Ring R] (u : R × R) : Prop :=
  u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0)

/-- `def_lattice_turning_weight`: 回転の重み `ϑ(u,v) = u₂ v₁ - u₁ v₂`。 -/
def latticeStepTurningOf {R : Type*} [CommRing R] (u v : R × R) : R := u.2 * v.1 - u.1 * v.2

/-- `claim_negated_parallel_staircase_turning_zero` の必要十分版。

`turning` は本文の循環総回転数の各項 `τ`、仮定 `hagree` は本文が引く
`claim_lattice_turning_weight_step_turning_agreement`（隣接する単位歩が逆向きでなければ `τ = ϑ`）である。
`τ` の具体の型（回転の型と方向）は必要十分版に持ち込めないので、照合の主張の結論を一般の形で受ける。
`hH`・`hV` は本文の `H := |w_h|`・`V := |w_v|` の定義（一般の `R` では `|w|` が自然数とは限らない）。
`hn` は本文の `n ≥ 1`（末歩と始歩の存在）。 -/
theorem negatedParallelStaircase_turning_zero_necSuf
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (turning : R × R → R × R → R)
    (hagree : ∀ u v, IsUnitLatticeStep u → IsUnitLatticeStep v → v ≠ -u →
      turning u v = latticeStepTurningOf u v)
    (L H V : ℕ) (wh wv : R) (hH : (H : R) = |wh|) (hV : (V : R) = |wv|)
    (hn : 0 < L * H + L * V) :
    let G := orderedTwoPhaseStaircase (0 < wh * wv) (L * H) (L * V)
      ((0 : R), threeCaseSign wh) (threeCaseSign wv, (0 : R))
    cyclicAdjacentSum turning (L * H + L * V) (fun s => -G (s + 1) - -G s) = 0 := by
  intro G
  let n := L * H + L * V
  let par := parallelCoordinateOf wv wh
  let v : ℕ → R × R := fun s => -G (s + 1) - -G s
  -- 符号反転した点列の歩 `v_s = -(G_{s+1} - G_s)`
  have hv (s : ℕ) : v s = -(G (s + 1) - G s) := by
    simp only [v]
    abel
  -- 各 `v_s` は単位歩で、平行座標は負（`claim_winding_parallel_staircase_step_increase` の符号反転）
  have hunitNeg (s : ℕ) (hs : s < n) : IsUnitLatticeStep (v s) ∧ par (v s) < 0 := by
    have hinc := windingParallelStaircase_step_increase_necSuf L H V wh wv hH hV s hs
    dsimp only at hinc
    constructor
    · rw [hv]
      unfold IsUnitLatticeStep
      rcases hinc.1 with h | h | h | h <;> rw [h] <;> simp
    · rw [hv, map_neg, map_sub]
      have := hinc.2
      change par (G s) < par (G (s + 1)) at this
      linarith
  -- 非後退: `v_t = -v_s` なら `par(v_t) = -par(v_s) > 0` で負値に反する
  have hback (s t : ℕ) (hs : s < n) (ht : t < n) : v t ≠ -v s := by
    intro hrev
    have hnegative := (hunitNeg t ht).2
    rw [hrev, map_neg] at hnegative
    have := (hunitNeg s hs).2
    linarith
  -- 回転の重みとの照合（`claim_lattice_turning_weight_step_turning_agreement`）を各項へ適用
  have hturning : cyclicAdjacentSum turning n v = cyclicAdjacentSum latticeStepTurningOf n v := by
    unfold cyclicAdjacentSum
    congr 1
    · apply Finset.sum_congr rfl
      intro s hs
      have hs' := Finset.mem_range.mp hs
      exact hagree _ _ (hunitNeg s (by omega)).1 (hunitNeg (s + 1) (by omega)).1
        (hback s (s + 1) (by omega) (by omega))
    · exact hagree _ _ (hunitNeg (n - 1) (by omega)).1 (hunitNeg 0 hn).1
        (hback (n - 1) 0 (by omega) hn)
  change cyclicAdjacentSum turning n v = 0
  rw [hturning]
  -- `ϑ(d,d) = 0` と `claim_lattice_turning_weight_reversal`
  have hself (d : R × R) : latticeStepTurningOf d d = 0 := by
    unfold latticeStepTurningOf
    ring
  have hreverse (d e : R × R) : latticeStepTurningOf d e + latticeStepTurningOf e d = 0 := by
    unfold latticeStepTurningOf
    ring
  -- 二区間の表 `(p,q,a,b)` の二場合と、二区間の相殺
  by_cases horder : 0 < wh * wv
  · have hsteps : v = negatedTwoPhaseStep (L * H) ((0 : R), threeCaseSign wh)
        (threeCaseSign wv, (0 : R)) := by
      funext s
      rw [hv]
      simp only [G, orderedTwoPhaseStaircase, if_pos horder, negatedTwoPhaseStep]
    rw [hsteps]
    exact negatedTwoPhase_cyclicAdjacentSum_zero_necSuf latticeStepTurningOf _ _ _ _
      (hself _) (hself _) (hreverse _ _)
  · have hsteps : v = negatedTwoPhaseStep (L * V) (threeCaseSign wv, (0 : R))
        ((0 : R), threeCaseSign wh) := by
      funext s
      rw [hv]
      simp only [G, orderedTwoPhaseStaircase, if_neg horder, negatedTwoPhaseStep]
    rw [hsteps]
    change cyclicAdjacentSum latticeStepTurningOf (L * H + L * V) _ = 0
    rw [Nat.add_comm (L * H) (L * V)]
    exact negatedTwoPhase_cyclicAdjacentSum_zero_necSuf latticeStepTurningOf _ _ _ _
      (hself _) (hself _) (hreverse _ _)

end Winding

end Ising2DLambda.NecSuf.KacWard
