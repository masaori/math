/- 整数ベクトルの組の回転の重み、その一歩の回転数との照合（`claim_lattice_turning_weight_step_turning_agreement`）と
逆順の対の打ち消し（`claim_lattice_turning_weight_reversal`）、二つの一定区間の循環和と二段階階段の隣接差。 -/
import Ising2DLambda.KacWard.WindingParallelStaircase
import Ising2DLambda.KacWard.Turn
import Ising2DLambda.KacWard.DirectionSequence

namespace Ising2DLambda.KacWard


/-- 単位非後退歩では `def_step_turning` に一致する整数の表。 -/
def latticeStepTurning (u v : ℤ × ℤ) : ℤ := u.2 * v.1 - u.1 * v.2

def turnedLatticeStep (u : ℤ × ℤ) : Turn → ℤ × ℤ
  | .straight => u
  | .left => (u.2, -u.1)
  | .right => (-u.2, u.1)

theorem latticeStepTurning_eq_turnValue (u : ℤ × ℤ)
    (hu : u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0))
    (turn : Turn) : latticeStepTurning u (turnedLatticeStep u turn) = turnValue turn := by
  rcases hu with rfl | rfl | rfl | rfl <;> cases turn <;>
    norm_num [latticeStepTurning, turnedLatticeStep, turnValue]

/-- 有効な単位歩対から、直進・左回転・右回転の型を読む。 -/
def latticeTurnOfSteps (u v : ℤ × ℤ) : Turn :=
  if v = u then .straight else if v = (u.2, -u.1) then .left else .right

theorem latticeTurnOfSteps_spec (u v : ℤ × ℤ)
    (hu : u = (0, 1) ∨ u = (1, 0) ∨ u = (0, -1) ∨ u = (-1, 0))
    (hv : v = (0, 1) ∨ v = (1, 0) ∨ v = (0, -1) ∨ v = (-1, 0))
    (hback : v ≠ -u) :
    turnedLatticeStep u (latticeTurnOfSteps u v) = v ∧
      turnValue (latticeTurnOfSteps u v) = latticeStepTurning u v := by
  have hturn : turnedLatticeStep u (latticeTurnOfSteps u v) = v := by
    rcases hu with rfl | rfl | rfl | rfl <;>
      rcases hv with rfl | rfl | rfl | rfl <;>
      norm_num [latticeTurnOfSteps, turnedLatticeStep] at *
  refine ⟨hturn, ?_⟩
  have hvalue := latticeStepTurning_eq_turnValue u hu (latticeTurnOfSteps u v)
  rw [hturn] at hvalue
  exact hvalue.symm

/-- `claim_lattice_turning_weight_step_turning_agreement`。単位歩の列で、隣接する歩（末歩と始歩の対を含む）が
逆向きでなければ、循環総回転数の各項は回転の重みの各項に等しい。 -/
theorem cyclicTurnValue_sum_eq_latticeTurning (n : ℕ) (u : ℕ → ℤ × ℤ) (hn : 0 < n)
    (hunit : ∀ s < n, u s = (0, 1) ∨ u s = (1, 0) ∨ u s = (0, -1) ∨ u s = (-1, 0))
    (hadjacent : ∀ s, s + 1 < n → u (s + 1) ≠ -u s)
    (hclose : u 0 ≠ -u (n - 1)) :
    cyclicAdjacentSum (fun u v => turnValue (latticeTurnOfSteps u v)) n u =
      cyclicAdjacentSum latticeStepTurning n u := by
  unfold cyclicAdjacentSum
  congr 1
  · apply Finset.sum_congr rfl
    intro s hs
    have hs' := Finset.mem_range.mp hs
    exact (latticeTurnOfSteps_spec _ _ (hunit s (by omega)) (hunit (s + 1) (by omega))
      (hadjacent s (by omega))).2
  · exact (latticeTurnOfSteps_spec _ _ (hunit (n - 1) (by omega)) (hunit 0 hn) hclose).2

theorem latticeStepTurning_self (u : ℤ × ℤ) : latticeStepTurning u u = 0 := by
  unfold latticeStepTurning
  ring

/-- `claim_lattice_turning_weight_reversal`。逆順の対の回転の重みは打ち消し合う。 -/
theorem latticeStepTurning_reverse_cancel (u v : ℤ × ℤ) :
    latticeStepTurning u v + latticeStepTurning v u = 0 := by
  unfold latticeStepTurning
  ring

/-- 本文と同じく、空の区間を先に除き、唯一の内部接合を有限和から取り出す。 -/
theorem twoBlock_latticeTurning_zero (p q : ℕ) (a b : ℤ × ℤ) :
    cyclicAdjacentSum latticeStepTurning (p + q) (twoBlockSequence p a b) = 0 := by
  by_cases hp : p = 0
  · simp [cyclicAdjacentSum, twoBlockSequence, hp, latticeStepTurning_self]
  by_cases hq : q = 0
  · have hinternal : (∑ s ∈ Finset.range (p - 1),
        latticeStepTurning (twoBlockSequence p a b s)
          (twoBlockSequence p a b (s + 1))) = 0 := by
      apply Finset.sum_eq_zero
      intro s hs
      have hs' := Finset.mem_range.mp hs
      simp [twoBlockSequence, show s < p by omega, show s + 1 < p by omega,
        latticeStepTurning_self]
    simp only [hq, Nat.add_zero, cyclicAdjacentSum]
    rw [hinternal]
    simp [twoBlockSequence, show p - 1 < p by omega, show 0 < p by omega,
      latticeStepTurning_self]
  · have hinternal : (∑ s ∈ Finset.range (p + q - 1),
        latticeStepTurning (twoBlockSequence p a b s)
          (twoBlockSequence p a b (s + 1))) = latticeStepTurning a b := by
      rw [Finset.sum_eq_single (p - 1)]
      · simp [twoBlockSequence, show p - 1 < p by omega,
          show ¬p - 1 + 1 < p by omega]
      · intro s _ hs
        by_cases hsp : s < p
        · simp [twoBlockSequence, hsp, show s + 1 < p by omega, latticeStepTurning_self]
        · simp [twoBlockSequence, hsp, show ¬s + 1 < p by omega, latticeStepTurning_self]
      · intro hnot
        exact False.elim (hnot (Finset.mem_range.mpr (by omega)))
    unfold cyclicAdjacentSum
    rw [hinternal]
    simpa [twoBlockSequence, show ¬p + q - 1 < p by omega, show 0 < p by omega]
      using latticeStepTurning_reverse_cancel a b

/-- 本文の二段階階段の座標式から、境界を含む隣接差を直接読む。 -/
theorem twoPhaseStaircase_difference_concrete (p : ℕ) (a b : ℤ × ℤ) (j : ℕ) :
    twoPhaseStaircase p a b (j + 1) - twoPhaseStaircase p a b j =
      twoBlockSequence p a b j := by
  by_cases hj : j < p
  · simp [twoPhaseStaircase, twoBlockSequence, hj, show j ≤ p by omega,
      show j + 1 ≤ p by omega, add_smul]
  · by_cases heq : j = p
    · subst j
      simp [twoPhaseStaircase, twoBlockSequence]
    · have hsub : j + 1 - p = (j - p) + 1 := by omega
      simp [twoPhaseStaircase, twoBlockSequence, hj, show ¬j ≤ p by omega,
        show ¬j + 1 ≤ p by omega, hsub, add_smul]

end Ising2DLambda.KacWard
