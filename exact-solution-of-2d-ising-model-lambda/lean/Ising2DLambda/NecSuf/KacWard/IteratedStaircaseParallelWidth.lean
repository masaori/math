/-
「反復横断階段の平行座標は基点から幅以内に収まる」の必要十分版。

本文と同じく、周期方向の座標が零であることから反復を一周期内へ戻し、一周期内は二段階の階段の
二場合（第一の歩を進む間と第二の歩を進む間）で座標を読む。整数格子から切り離すと、必要なのは
加法群・整数値の加法準同型・二つの歩と二つの長さだけである。
-/
import Ising2DLambda.NecSuf.KacWard.IteratedTransverseStaircase
import Ising2DLambda.NecSuf.KacWard.WindingTransverseStaircase

namespace Ising2DLambda.NecSuf.KacWard

/-- 周期方向の座標が零で、一周期内の経路が上下界に収まれば、反復後も同じ幅に収まる。 -/
theorem iteratedStaircase_coordinate_between_necSuf
    {G : Type*} [AddCommGroup G]
    (n : ℕ) (path : ℕ → G) (period base : G) (coordinate : G →+ ℤ)
    (lower upper : ℤ) (hn : 0 < n) (hperiod : coordinate period = 0)
    (hpath : ∀ r < n, lower ≤ coordinate (path r) ∧ coordinate (path r) ≤ upper)
    (s : ℕ) :
    lower ≤ coordinate (iteratedStaircase n path period base s) - coordinate base ∧
      coordinate (iteratedStaircase n path period base s) - coordinate base ≤ upper := by
  have hr := hpath (s % n) (Nat.mod_lt s hn)
  simpa [iteratedStaircase, map_add, map_nsmul, hperiod] using hr

/-- 二段階の階段の座標は、終点の座標が零なら、一周期内で `0` と `H·c(first)` の間に収まる。
第一の列 `r·c(first)`（`r ≤ H`）は `0` から `H·c(first)` へ、第二の列
`H·c(first) + (r - H)·c(second)` は `H·c(first)` から終点の `0` へ、一定符号の増分で進む。 -/
theorem twoPhaseStaircase_coordinate_between_necSuf
    {G : Type*} [AddCommGroup G]
    (H V : ℕ) (firstStep secondStep : G) (coordinate : G →+ ℤ)
    (hend : coordinate (twoPhaseStaircase H firstStep secondStep (H + V)) = 0)
    (r : ℕ) (hr : r < H + V) :
    min 0 ((H : ℤ) * coordinate firstStep) ≤
        coordinate (twoPhaseStaircase H firstStep secondStep r) ∧
      coordinate (twoPhaseStaircase H firstStep secondStep r) ≤
        max 0 ((H : ℤ) * coordinate firstStep) := by
  -- 終点の座標が零であることを二つの歩の座標の関係へ読む
  have hsum : (H : ℤ) * coordinate firstStep + (V : ℤ) * coordinate secondStep = 0 := by
    by_cases hV : V = 0
    · subst hV
      simpa [twoPhaseStaircase, map_nsmul] using hend
    · have hnotle : ¬ H + V ≤ H := by omega
      simpa [twoPhaseStaircase, hnotle, map_add, map_nsmul] using hend
  by_cases hphase : r ≤ H
  · -- 第一の列: `r·c(first)` は `0` と `H·c(first)` の間
    simp only [twoPhaseStaircase, if_pos hphase, map_nsmul, nsmul_eq_mul]
    have hr0 : (0 : ℤ) ≤ r := by positivity
    have hrH : (r : ℤ) ≤ H := by exact_mod_cast hphase
    rcases le_total 0 (coordinate firstStep) with hc | hc
    · have h1 : (0 : ℤ) ≤ r * coordinate firstStep := mul_nonneg hr0 hc
      have h2 : (r : ℤ) * coordinate firstStep ≤ H * coordinate firstStep :=
        mul_le_mul_of_nonneg_right hrH hc
      exact ⟨le_trans (min_le_left _ _) h1, le_trans h2 (le_max_right _ _)⟩
    · have h1 : (r : ℤ) * coordinate firstStep ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hr0 hc
      have h2 : (H : ℤ) * coordinate firstStep ≤ r * coordinate firstStep :=
        mul_le_mul_of_nonpos_right hrH hc
      exact ⟨le_trans (min_le_right _ _) h2, le_trans h1 (le_max_left _ _)⟩
  · -- 第二の列: `H·c(first) + (r - H)·c(second)` は `H·c(first)` と `0` の間
    simp only [twoPhaseStaircase, if_neg hphase, map_add, map_nsmul, nsmul_eq_mul]
    have hk0 : (0 : ℤ) ≤ ((r - H : ℕ) : ℤ) := by positivity
    have hkV : ((r - H : ℕ) : ℤ) ≤ V := by exact_mod_cast (show r - H ≤ V by omega)
    rcases le_total 0 (coordinate secondStep) with hc | hc
    · have h1 : (0 : ℤ) ≤ ((r - H : ℕ) : ℤ) * coordinate secondStep := mul_nonneg hk0 hc
      have h2 : ((r - H : ℕ) : ℤ) * coordinate secondStep ≤ V * coordinate secondStep :=
        mul_le_mul_of_nonneg_right hkV hc
      constructor
      · exact le_trans (min_le_right _ _) (by linarith)
      · exact le_trans (by linarith) (le_max_left _ _)
    · have h1 : ((r - H : ℕ) : ℤ) * coordinate secondStep ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hk0 hc
      have h2 : (V : ℤ) * coordinate secondStep ≤ ((r - H : ℕ) : ℤ) * coordinate secondStep :=
        mul_le_mul_of_nonpos_right hkV hc
      constructor
      · exact le_trans (min_le_left _ _) (by linarith)
      · exact le_trans (by linarith) (le_max_right _ _)

/-- 本文の全体の手順: 反復を一周期内へ戻し、一周期内は二段階の階段の二場合で読む。 -/
theorem iteratedTwoPhaseStaircase_coordinate_between_necSuf
    {G : Type*} [AddCommGroup G]
    (H V : ℕ) (firstStep secondStep base : G) (coordinate : G →+ ℤ)
    (hn : 0 < H + V)
    (hend : coordinate (twoPhaseStaircase H firstStep secondStep (H + V)) = 0)
    (s : ℕ) :
    min 0 ((H : ℤ) * coordinate firstStep) ≤
        coordinate (iteratedStaircase (H + V) (twoPhaseStaircase H firstStep secondStep)
          (twoPhaseStaircase H firstStep secondStep (H + V)) base s) - coordinate base ∧
      coordinate (iteratedStaircase (H + V) (twoPhaseStaircase H firstStep secondStep)
          (twoPhaseStaircase H firstStep secondStep (H + V)) base s) - coordinate base ≤
        max 0 ((H : ℤ) * coordinate firstStep) :=
  iteratedStaircase_coordinate_between_necSuf (H + V)
    (twoPhaseStaircase H firstStep secondStep)
    (twoPhaseStaircase H firstStep secondStep (H + V)) base coordinate _ _ hn hend
    (fun r hr => twoPhaseStaircase_coordinate_between_necSuf H V firstStep secondStep
      coordinate hend r hr) s

end Ising2DLambda.NecSuf.KacWard
