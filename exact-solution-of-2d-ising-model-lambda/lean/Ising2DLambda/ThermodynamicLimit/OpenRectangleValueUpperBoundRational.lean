/-
章「熱力学極限」の「開境界長方形の正の有理点での値の上からの評価」
（`claim_open_rectangle_value_upper_bound_at_positive_rational`）の具体版（人手証明と 1 対 1 に対応させる）。

`a, b ≥ 1`、`q ∈ ℚ_{>0}` について `Z^op_{a,b}(q) ≤ 2^{ab}·(1+q)^{2ab}`。
準備の第一: 正の有理数の冪は正（`pow_pos_by_induction_rat`。指数についての帰納法）。
準備の第二: 底の単調性 `0 < u ≤ v → u^k ≤ v^k`（`pow_le_pow_of_pos_of_le_by_induction_rat`。指数についての帰納法）。
準備の第三: 指数の単調性 `1 ≤ w → m ≤ n → w^m ≤ w^n`（`one_le_pow_by_induction_rat`・`pow_le_pow_of_one_le_of_exp_le_by_induction_rat`）。
準備の第四: 定数の有限和 `Σ_{s∈S} c = |S|·c`（`Finset.sum_const`）。
準備の第五: `b^op_{a,b}(σ) ≤ |E^op_{a,b}| = a(b-1)+(a-1)b ≤ 2ab`（`openBrokenBondCount_le` と ℕ の計算）。
式変形は人手証明と同じ五段:
  Z^op_{a,b}(q) = Σ_σ q^{b^op(σ)}              （代入は環準同型。`openPartitionValueRat_eq_sum`）
              ≤ Σ_σ (1+q)^{b^op(σ)}            （底を 1+q へ上げる。準備の第二）
              ≤ Σ_σ (1+q)^{2ab}                （指数を 2ab へ上げる。準備の第五と第三）
              = |Σ^op_{a,b}|·(1+q)^{2ab}        （定数の有限和。準備の第四）
              = 2^{ab}·(1+q)^{2ab}              （`card_openConfig`）
住処は ℕ・ℚ のみで、ℝ / ℂ は現れない。
-/
import Ising2DLambda.ThermodynamicLimit.OpenRectanglePartitionValueRational

namespace Ising2DLambda.ThermodynamicLimit

open Finset

/-- 準備の第一: 正の有理数の自然数冪は正である。人手証明どおり指数について帰納する。 -/
lemma pow_pos_by_induction_rat {w : ℚ} (hw : 0 < w) : ∀ k : ℕ, 0 < w ^ k
  | 0 => by rw [pow_zero]; exact zero_lt_one                     -- w^0 = 1 と 0 < 1
  | k + 1 => by
      rw [pow_succ]                                              -- w^{k+1} = w^k·w
      exact mul_pos (pow_pos_by_induction_rat hw k) hw           -- 正の元どうしの積は正

/-- 準備の第二: 正の底を大きくすると自然数冪は減らない。人手証明どおり指数について帰納する。 -/
lemma pow_le_pow_of_pos_of_le_by_induction_rat {u v : ℚ} (hu : 0 < u) (huv : u ≤ v) :
    ∀ k : ℕ, u ^ k ≤ v ^ k
  | 0 => by rw [pow_zero, pow_zero]                              -- 両辺とも 1
  | k + 1 => by
      rw [pow_succ, pow_succ]
      -- u^k·u ≤ v^k·u（帰納法の仮定と 0 < u）、v^k·u ≤ v^k·v（u ≤ v と 0 < v^k）
      exact mul_le_mul (pow_le_pow_of_pos_of_le_by_induction_rat hu huv k) huv hu.le
        (pow_pos_by_induction_rat (lt_of_lt_of_le hu huv) k).le

/-- 準備の第三の前半: 一以上の底の自然数冪は一以上である。指数について帰納する。 -/
lemma one_le_pow_by_induction_rat {w : ℚ} (hw : 1 ≤ w) : ∀ k : ℕ, 1 ≤ w ^ k
  | 0 => by rw [pow_zero]                                        -- w^0 = 1
  | k + 1 => by
      rw [pow_succ]
      -- 1 = 1·1 ≤ w^k·1 ≤ w^k·w
      calc
        (1 : ℚ) = 1 * 1 := (mul_one 1).symm
        _ ≤ w ^ k * 1 := by
          rw [mul_one, mul_one]; exact one_le_pow_by_induction_rat hw k
        _ ≤ w ^ k * w :=
          mul_le_mul_of_nonneg_left hw
            (pow_pos_by_induction_rat (lt_of_lt_of_le zero_lt_one hw) k).le

/-- 準備の第三の後半: 一以上の底では指数を大きくすると冪は減らない。 -/
lemma pow_le_pow_of_one_le_of_exp_le_by_induction_rat {w : ℚ} (hw : 1 ≤ w) :
    ∀ {m n : ℕ}, m ≤ n → w ^ m ≤ w ^ n := by
  intro m n hmn
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hmn                 -- n = m + d
  calc
    w ^ m = w ^ m * 1 := (mul_one _).symm
    _ ≤ w ^ m * w ^ d :=
      mul_le_mul_of_nonneg_left (one_le_pow_by_induction_rat hw d)
        (pow_pos_by_induction_rat (lt_of_lt_of_le zero_lt_one hw) m).le
    _ = w ^ (m + d) := (pow_add w m d).symm                        -- 冪の指数法則

variable (a b : ℕ)

/-- 準備の第五: 開境界長方形の破れボンド数は辺数 `a(b-1)+(a-1)b` 以下で、辺数は `2ab` 以下。 -/
lemma openBrokenBondCount_le_two_mul (σ : OpenConfig a b) :
    openBrokenBondCount a b σ ≤ 2 * (a * b) := by
  have hedgeCap : a * (b - 1) + (a - 1) * b ≤ 2 * (a * b) := by
    have h₁ := Nat.mul_le_mul_left a (Nat.sub_le b 1)             -- a(b-1) ≤ ab
    have h₂ := Nat.mul_le_mul_right b (Nat.sub_le a 1)            -- (a-1)b ≤ ab
    calc
      a * (b - 1) + (a - 1) * b ≤ a * b + a * b := Nat.add_le_add h₁ h₂
      _ = 2 * (a * b) := (two_mul (a * b)).symm
  exact le_trans (openBrokenBondCount_le a b σ) hedgeCap

/-- `claim_open_rectangle_value_upper_bound_at_positive_rational`。人手証明の五段の鎖を同じ順序で辿る。 -/
theorem openPartitionValueRat_le_upperBound {q : ℚ} (hq : 0 < q) :
    openPartitionValueRat a b q ≤ ((2 ^ (a * b) : ℕ) : ℚ) * (1 + q) ^ (2 * (a * b)) := by
  have hqBase : q ≤ 1 + q := by linarith                          -- 0 < 1 を q へ足す
  have hOneBase : 1 ≤ 1 + q := by linarith                        -- 0 < q を 1 へ足す
  rw [openPartitionValueRat_eq_sum]                               -- 代入は環準同型
  calc
    ∑ σ : OpenConfig a b, q ^ openBrokenBondCount a b σ
        ≤ ∑ σ : OpenConfig a b, (1 + q) ^ openBrokenBondCount a b σ := by
          exact sum_le_sum fun σ _ =>
            pow_le_pow_of_pos_of_le_by_induction_rat hq hqBase _  -- 底を 1+q へ上げる
    _ ≤ ∑ _σ : OpenConfig a b, (1 + q) ^ (2 * (a * b)) := by
          exact sum_le_sum fun σ _ =>
            pow_le_pow_of_one_le_of_exp_le_by_induction_rat hOneBase
              (openBrokenBondCount_le_two_mul a b σ)              -- 指数を 2ab へ上げる
    _ = ((2 ^ (a * b) : ℕ) : ℚ) * (1 + q) ^ (2 * (a * b)) := by
          rw [sum_const, card_univ, card_openConfig, nsmul_eq_mul]  -- 定数の有限和・|Σ^op| = 2^{ab}

end Ising2DLambda.ThermodynamicLimit
