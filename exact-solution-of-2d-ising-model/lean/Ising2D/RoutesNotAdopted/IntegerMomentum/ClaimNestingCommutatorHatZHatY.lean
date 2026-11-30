/-
# 具体版: `hat(Z)_μ^{(±)}, hat(Y)_μ` についての `n` 重交換子

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/integer_momentum_route_not_adopted.ts` へ
退避した次のものである。本ファイルはその形式化の記録である。

* もと `TV1_hatZ_hatY_002_claim_nesting_commutator`（ラベル `nesting_of_commutator_of_H_and_Z`）
  — (h1.z)・(h1.y)・(h2.z−)・(h2.y) の `n` 重の入れ子交換子の偶奇による閉じた形

ノートの証明は 4 式それぞれを `n ∈ ℤ_{≥0}` についての帰納法で示し、用いるのは
`commutator_of_H_and_Z_Y` の (A) = (1)・(B) = (3)・(C) = (4)・(D) = (6)
（`ClaimCommutatorHAndHatZHatY.lean` の `lie_H1_hatZ_same`・`lie_H1_hatY`・`lie_H2_hatZMinus`・`lie_H2_hatY`）と、
交換子の双線型性 `[αX, βW] = αβ[X, W]`（ノートの 4 行の鎖。本文の経路と同じ鎖なので
`EigenvalueProblem/ReductionToATheta/ClaimNestedCommutator.lean` の `comm_smul_smul` を引く）と、
位相の積 `exp(-iθ)exp(iθ) = 1` だけである。本ファイルはその鎖を `TensorPow M` の具体版でたどり、
必要十分版も導出も直接は import しない。
`check(Z), check(Y)`（半整数運動量）と `checkPhase` についての `ClaimNestedCommutator.lean` とは別に、
`hat(Z), hat(Y)` と `expPhase` について立てる。

## 必要十分版との対応

必要十分版は `Ising2D/NecSuf/NestedCommutatorTwoDim.lean`（本文の経路の `check(Z), check(Y)` と共通）で、
本ファイルの 8 本をその特殊化として導く定理は導出 `RoutesNotAdopted/IntegerMomentum/ClaimNestingCommutatorHatZHatYFromNecSuf.lean`
の `*_of_necSuf` にある。段の対応は次のとおり。

| 本ファイル | 必要十分版 |
| --- | --- |
| 帰納段階 1 `nesting_*_hatZ*_step_even_to_odd`・`nesting_*_hatY_step_even_to_odd` | `NecSuf.nested_z_step_even_to_odd`・`nested_y_step_even_to_odd` |
| 帰納段階 2 `*_step_odd_to_even` | `NecSuf.nested_z_step_odd_to_even`・`nested_y_step_odd_to_even` |
| 交換子の双線型性 `comm_smul_smul` | `NecSuf.comm_smul_smul_necSuf` |
| 偶数側・奇数側 `*_even`・`*_odd` | `NecSuf.nested_z_even`・`nested_z_odd`・`nested_y_even`・`nested_y_odd` |

## 記法の対応

* `n` 重の入れ子交換子は `Ising2D.adPow`（`EigenvalueProblem/ReductionToATheta/ClaimExpConjugation.lean`）。
  `adPow X (n+1) A = X (adPow X n A) - (adPow X n A) X` がノートの `C_{n+1} = [K_1H_1^{(±)}, C_n]` に当たる。
* ノートの `H_1^{(±)}, hat(Z)_μ^{(±)}`（複号同順）は `H1 M η`, `hatZ M η μ`（`η * η = 1`）。
  `hat(Z)_μ^{(-)}` は `hatZ M 1 μ`（`hatZMinus M μ` と定義上一致）。
* `θ := 2πμ/M` として、`exp(-iθ)` は `expPhase M μ`、`exp(iθ)` は `expPhase M (-μ)`。
* ノートは `K_1, K_2^* ∈ ℝ` と置くが、証明は実数であることを使わないので、本文の経路の手本と同じく
  `K1 K2star : ℂ` で立てる（実数の `K` には `((K : ℝ) : ℂ)` で当てる）。
* 右辺は `n` の偶奇で場合分けされているので、`n = 2k` と `n = 2k+1` を別の定理にし、ノートの符号の指数を
  `k` で書く（`(-1)^{n/2} = (-1)^k`、`(-1)^{(n-1)/2} = (-1)^k`、`(-1)^{(n+1)/2} = (-1)^{k+1}`）。
  ノートの最後の行（`((n+1)-1)/2 = n/2` などの指数の書き直し）は、`k` で書くと両辺が同じなので Lean に段は無い。
* ノートの「`2K_1·(2K_1)^n = (2K_1)^{n+1}` とスカラーの積の可換性」の 1 行は、行列のスカラー倍を一つにまとめる
  `smul_smul`（スカラー倍の結合律）と ℂ の積の等式（`ring`）の 1 段で受ける。
-/
import Ising2D.EigenvalueProblem.ReductionToATheta.ClaimNestedCommutator
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimCommutatorHAndHatZHatY

namespace Ising2D

variable {M : ℕ}

/-! ## ノート (h1.z): `C_n := [K_1H_1^{(±)}, …, [K_1H_1^{(±)}, hat(Z)_μ^{(±)}]…]` -/

/-- ノート (h1.z) の帰納段階 1（`n = 2k` 偶数 → `n+1` 奇数）。 -/
theorem nesting_H1_hatZ_step_even_to_odd (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ)
    (k : ℕ)
    (ih : adPow (K1 • H1 M η) (2 * k) (hatZ M η μ)
      = ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k)) • hatZ M η μ) :
    adPow (K1 • H1 M η) (2 * k + 1) (hatZ M η μ)
      = ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1) * expPhase M μ) • hatY M μ := by
  calc adPow (K1 • H1 M η) (2 * k + 1) (hatZ M η μ)
      -- `n` 重の交換子の定義（`C_{n+1} = [K_1H_1^{(±)}, C_n]`）
      = ⁅K1 • H1 M η, adPow (K1 • H1 M η) (2 * k) (hatZ M η μ)⁆ := by
        rw [adPow_succ, Ring.lie_def]
    -- 帰納法の仮定
    _ = ⁅K1 • H1 M η, ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k)) • hatZ M η μ⁆ := by rw [ih]
    -- 交換子の双線型性
    _ = (K1 * ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k))) • ⁅H1 M η, hatZ M η μ⁆ :=
        comm_smul_smul _ _ _ _
    -- (A)
    _ = (K1 * ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k))) • ((2 * expPhase M μ) • hatY M μ) := by
        rw [lie_H1_hatZ_same hM hη μ]
    -- `2K_1·(2K_1)^n = (2K_1)^{n+1}` とスカラーの積の可換性
    _ = ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1) * expPhase M μ) • hatY M μ := by
        rw [smul_smul]
        congr 1
        ring

/-- ノート (h1.z) の帰納段階 2（`n = 2k+1` 奇数 → `n+1` 偶数）。 -/
theorem nesting_H1_hatZ_step_odd_to_even (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ)
    (k : ℕ)
    (ih : adPow (K1 • H1 M η) (2 * k + 1) (hatZ M η μ)
      = ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1) * expPhase M μ) • hatY M μ) :
    adPow (K1 • H1 M η) (2 * (k + 1)) (hatZ M η μ)
      = ((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * (k + 1))) • hatZ M η μ := by
  calc adPow (K1 • H1 M η) (2 * (k + 1)) (hatZ M η μ)
      -- `n` 重の交換子の定義（`2(k+1) = (2k+1)+1`）
      = ⁅K1 • H1 M η, adPow (K1 • H1 M η) (2 * k + 1) (hatZ M η μ)⁆ := by
        rw [show 2 * (k + 1) = 2 * k + 1 + 1 by ring, adPow_succ, Ring.lie_def]
    -- 帰納法の仮定
    _ = ⁅K1 • H1 M η, ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1) * expPhase M μ) • hatY M μ⁆ := by
        rw [ih]
    -- 交換子の双線型性
    _ = (K1 * ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1) * expPhase M μ)) • ⁅H1 M η, hatY M μ⁆ :=
        comm_smul_smul _ _ _ _
    -- (B)
    _ = (K1 * ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1) * expPhase M μ))
          • ((-2 * expPhase M (-μ)) • hatZ M η μ) := by
        rw [lie_H1_hatY hM hη μ]
    -- `2K_1·(2K_1)^n = (2K_1)^{n+1}` とスカラーの積の可換性
    _ = ((-1 : ℂ) * (-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1 + 1)
          * (expPhase M μ * expPhase M (-μ))) • hatZ M η μ := by
        rw [smul_smul]
        congr 1
        ring
    -- 複素指数関数の積公式と `-iθ + iθ = 0`
    _ = ((-1 : ℂ) * (-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1 + 1) * expPhase M 0) • hatZ M η μ := by
        rw [← expPhase_add, add_neg_cancel]
    -- `exp(0) = 1`
    _ = ((-1 : ℂ) * (-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1 + 1)) • hatZ M η μ := by
        rw [expPhase_zero, mul_one]
    -- `(-1)·(-1)^k = (-1)^{k+1}`。続く `(n-1)/2+1 = (n+1)/2` は `n = 2k+1` で両辺とも `k+1`、
    -- `(2K_1)^{n+1}` の指数 `n+1` は `2(k+1)`
    _ = ((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * (k + 1))) • hatZ M η μ := by
        rw [← pow_succ', show 2 * k + 1 + 1 = 2 * (k + 1) by ring]

/-- **ノート (h1.z) の偶数側**: `n = 2k` のとき `(-1)^k (2K_1)^{2k} hat(Z)_μ^{(±)}`。 -/
theorem nesting_H1_hatZ_even (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (K1 • H1 M η) (2 * k) (hatZ M η μ)
      = ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k)) • hatZ M η μ := by
  induction k with
  | zero =>
    -- 基底段階
    calc adPow (K1 • H1 M η) (2 * 0) (hatZ M η μ)
        -- `0` 重の交換子の規約
        = hatZ M η μ := by rw [Nat.mul_zero, adPow_zero]
      -- `1` はスカラー倍の単位元
      _ = ((1 : ℂ) * 1) • hatZ M η μ := by rw [mul_one, one_smul]
      -- `α^0 = 1` を `α = -1` と `α = 2K_1` へ
      _ = ((-1 : ℂ) ^ 0 * (2 * K1) ^ (2 * 0)) • hatZ M η μ := by
          rw [pow_zero, Nat.mul_zero, pow_zero]
  | succ k ih =>
    exact nesting_H1_hatZ_step_odd_to_even hM hη K1 μ k
      (nesting_H1_hatZ_step_even_to_odd hM hη K1 μ k ih)

/-- **ノート (h1.z) の奇数側**: `n = 2k+1` のとき `(-1)^k (2K_1)^{2k+1} e^{-iθ} hat(Y)_μ`。 -/
theorem nesting_H1_hatZ_odd (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (K1 • H1 M η) (2 * k + 1) (hatZ M η μ)
      = ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1) * expPhase M μ) • hatY M μ :=
  nesting_H1_hatZ_step_even_to_odd hM hη K1 μ k (nesting_H1_hatZ_even hM hη K1 μ k)

/-! ## ノート (h1.y): `D_n := [K_1H_1^{(±)}, …, [K_1H_1^{(±)}, hat(Y)_μ]…]` -/

/-- ノート (h1.y) の帰納段階 1（`n = 2k` 偶数 → `n+1` 奇数）。 -/
theorem nesting_H1_hatY_step_even_to_odd (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ)
    (k : ℕ)
    (ih : adPow (K1 • H1 M η) (2 * k) (hatY M μ)
      = ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k)) • hatY M μ) :
    adPow (K1 • H1 M η) (2 * k + 1) (hatY M μ)
      = ((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * k + 1) * expPhase M (-μ)) • hatZ M η μ := by
  calc adPow (K1 • H1 M η) (2 * k + 1) (hatY M μ)
      -- `n` 重の交換子の定義（`D_{n+1} = [K_1H_1^{(±)}, D_n]`）
      = ⁅K1 • H1 M η, adPow (K1 • H1 M η) (2 * k) (hatY M μ)⁆ := by
        rw [adPow_succ, Ring.lie_def]
    -- 帰納法の仮定
    _ = ⁅K1 • H1 M η, ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k)) • hatY M μ⁆ := by rw [ih]
    -- 交換子の双線型性
    _ = (K1 * ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k))) • ⁅H1 M η, hatY M μ⁆ :=
        comm_smul_smul _ _ _ _
    -- (B)
    _ = (K1 * ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k))) • ((-2 * expPhase M (-μ)) • hatZ M η μ) := by
        rw [lie_H1_hatY hM hη μ]
    -- `2K_1·(2K_1)^n = (2K_1)^{n+1}` とスカラーの積の可換性
    _ = ((-1 : ℂ) * (-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1) * expPhase M (-μ)) • hatZ M η μ := by
        rw [smul_smul]
        congr 1
        ring
    -- `(-1)·(-1)^k = (-1)^{k+1}`。続く `((n+1)+1)/2 = n/2+1` は `n = 2k` で両辺とも `k+1`
    _ = ((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * k + 1) * expPhase M (-μ)) • hatZ M η μ := by
        rw [← pow_succ']

/-- ノート (h1.y) の帰納段階 2（`n = 2k+1` 奇数 → `n+1` 偶数）。 -/
theorem nesting_H1_hatY_step_odd_to_even (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ)
    (k : ℕ)
    (ih : adPow (K1 • H1 M η) (2 * k + 1) (hatY M μ)
      = ((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * k + 1) * expPhase M (-μ)) • hatZ M η μ) :
    adPow (K1 • H1 M η) (2 * (k + 1)) (hatY M μ)
      = ((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * (k + 1))) • hatY M μ := by
  calc adPow (K1 • H1 M η) (2 * (k + 1)) (hatY M μ)
      -- `n` 重の交換子の定義（`2(k+1) = (2k+1)+1`）
      = ⁅K1 • H1 M η, adPow (K1 • H1 M η) (2 * k + 1) (hatY M μ)⁆ := by
        rw [show 2 * (k + 1) = 2 * k + 1 + 1 by ring, adPow_succ, Ring.lie_def]
    -- 帰納法の仮定
    _ = ⁅K1 • H1 M η,
          ((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * k + 1) * expPhase M (-μ)) • hatZ M η μ⁆ := by
        rw [ih]
    -- 交換子の双線型性
    _ = (K1 * ((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * k + 1) * expPhase M (-μ)))
          • ⁅H1 M η, hatZ M η μ⁆ :=
        comm_smul_smul _ _ _ _
    -- (A)
    _ = (K1 * ((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * k + 1) * expPhase M (-μ)))
          • ((2 * expPhase M μ) • hatY M μ) := by
        rw [lie_H1_hatZ_same hM hη μ]
    -- `2K_1·(2K_1)^n = (2K_1)^{n+1}` とスカラーの積の可換性
    _ = ((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * k + 1 + 1)
          * (expPhase M (-μ) * expPhase M μ)) • hatY M μ := by
        rw [smul_smul]
        congr 1
        ring
    -- `exp(iθ)exp(-iθ) = exp(0) = 1`（複素指数関数の積公式、`iθ + (-iθ) = 0`、`exp(0) = 1`）。
    -- `(2K_1)^{n+1}` の指数 `n+1` は `n = 2k+1` で `2(k+1)`
    _ = ((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * (k + 1))) • hatY M μ := by
        rw [← expPhase_add, neg_add_cancel, expPhase_zero, mul_one,
          show 2 * k + 1 + 1 = 2 * (k + 1) by ring]

/-- **ノート (h1.y) の偶数側**: `n = 2k` のとき `(-1)^k (2K_1)^{2k} hat(Y)_μ`。 -/
theorem nesting_H1_hatY_even (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (K1 • H1 M η) (2 * k) (hatY M μ)
      = ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k)) • hatY M μ := by
  induction k with
  | zero =>
    -- 基底段階
    calc adPow (K1 • H1 M η) (2 * 0) (hatY M μ)
        -- `0` 重の交換子の規約
        = hatY M μ := by rw [Nat.mul_zero, adPow_zero]
      -- `1` はスカラー倍の単位元
      _ = ((1 : ℂ) * 1) • hatY M μ := by rw [mul_one, one_smul]
      -- `α^0 = 1` を `α = -1` と `α = 2K_1` へ
      _ = ((-1 : ℂ) ^ 0 * (2 * K1) ^ (2 * 0)) • hatY M μ := by
          rw [pow_zero, Nat.mul_zero, pow_zero]
  | succ k ih =>
    exact nesting_H1_hatY_step_odd_to_even hM hη K1 μ k
      (nesting_H1_hatY_step_even_to_odd hM hη K1 μ k ih)

/-- **ノート (h1.y) の奇数側**: `n = 2k+1` のとき `(-1)^{k+1} (2K_1)^{2k+1} e^{iθ} hat(Z)_μ^{(±)}`。 -/
theorem nesting_H1_hatY_odd (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (K1 • H1 M η) (2 * k + 1) (hatY M μ)
      = ((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * k + 1) * expPhase M (-μ)) • hatZ M η μ :=
  nesting_H1_hatY_step_even_to_odd hM hη K1 μ k (nesting_H1_hatY_even hM hη K1 μ k)

/-! ## ノート (h2.z−): `E_n := [K_2^*H_2, …, [K_2^*H_2, hat(Z)_μ^{(-)}]…]` -/

/-- ノート (h2.z−) の帰納段階 1（`n = 2k` 偶数 → `n+1` 奇数）。 -/
theorem nesting_H2_hatZMinus_step_even_to_odd (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ)
    (ih : adPow (K2star • H2 M) (2 * k) (hatZ M 1 μ)
      = ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k)) • hatZ M 1 μ) :
    adPow (K2star • H2 M) (2 * k + 1) (hatZ M 1 μ)
      = ((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * k + 1)) • hatY M μ := by
  calc adPow (K2star • H2 M) (2 * k + 1) (hatZ M 1 μ)
      -- `n` 重の交換子の定義（`E_{n+1} = [K_2^*H_2, E_n]`）
      = ⁅K2star • H2 M, adPow (K2star • H2 M) (2 * k) (hatZ M 1 μ)⁆ := by
        rw [adPow_succ, Ring.lie_def]
    -- 帰納法の仮定
    _ = ⁅K2star • H2 M, ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k)) • hatZ M 1 μ⁆ := by rw [ih]
    -- 交換子の双線型性
    _ = (K2star * ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k))) • ⁅H2 M, hatZ M 1 μ⁆ :=
        comm_smul_smul _ _ _ _
    -- (C)
    _ = (K2star * ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k))) • ((-2 : ℂ) • hatY M μ) := by
        rw [lie_H2_hatZMinus hM μ]
    -- `2K_2^*·(2K_2^*)^n = (2K_2^*)^{n+1}` とスカラーの積の可換性
    _ = ((-1 : ℂ) * (-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k + 1)) • hatY M μ := by
        rw [smul_smul]
        congr 1
        ring
    -- `(-1)·(-1)^k = (-1)^{k+1}`。続く `((n+1)+1)/2 = n/2+1` は `n = 2k` で両辺とも `k+1`
    _ = ((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * k + 1)) • hatY M μ := by
        rw [← pow_succ']

/-- ノート (h2.z−) の帰納段階 2（`n = 2k+1` 奇数 → `n+1` 偶数）。 -/
theorem nesting_H2_hatZMinus_step_odd_to_even (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ)
    (ih : adPow (K2star • H2 M) (2 * k + 1) (hatZ M 1 μ)
      = ((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * k + 1)) • hatY M μ) :
    adPow (K2star • H2 M) (2 * (k + 1)) (hatZ M 1 μ)
      = ((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * (k + 1))) • hatZ M 1 μ := by
  calc adPow (K2star • H2 M) (2 * (k + 1)) (hatZ M 1 μ)
      -- `n` 重の交換子の定義（`2(k+1) = (2k+1)+1`）
      = ⁅K2star • H2 M, adPow (K2star • H2 M) (2 * k + 1) (hatZ M 1 μ)⁆ := by
        rw [show 2 * (k + 1) = 2 * k + 1 + 1 by ring, adPow_succ, Ring.lie_def]
    -- 帰納法の仮定
    _ = ⁅K2star • H2 M, ((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * k + 1)) • hatY M μ⁆ := by
        rw [ih]
    -- 交換子の双線型性
    _ = (K2star * ((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * k + 1))) • ⁅H2 M, hatY M μ⁆ :=
        comm_smul_smul _ _ _ _
    -- (D)
    _ = (K2star * ((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * k + 1))) • ((2 : ℂ) • hatZ M 1 μ) := by
        rw [lie_H2_hatY hM μ]
    -- `2K_2^*·(2K_2^*)^n = (2K_2^*)^{n+1}` とスカラーの積の可換性。
    -- `(2K_2^*)^{n+1}` の指数 `n+1` は `n = 2k+1` で `2(k+1)`
    _ = ((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * (k + 1))) • hatZ M 1 μ := by
        rw [smul_smul]
        congr 1
        ring

/-- **ノート (h2.z−) の偶数側**: `n = 2k` のとき `(-1)^k (2K_2^*)^{2k} hat(Z)_μ^{(-)}`。 -/
theorem nesting_H2_hatZMinus_even (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (K2star • H2 M) (2 * k) (hatZ M 1 μ)
      = ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k)) • hatZ M 1 μ := by
  induction k with
  | zero =>
    -- 基底段階
    calc adPow (K2star • H2 M) (2 * 0) (hatZ M 1 μ)
        -- `0` 重の交換子の規約
        = hatZ M 1 μ := by rw [Nat.mul_zero, adPow_zero]
      -- `1` はスカラー倍の単位元
      _ = ((1 : ℂ) * 1) • hatZ M 1 μ := by rw [mul_one, one_smul]
      -- `α^0 = 1` を `α = -1` と `α = 2K_2^*` へ
      _ = ((-1 : ℂ) ^ 0 * (2 * K2star) ^ (2 * 0)) • hatZ M 1 μ := by
          rw [pow_zero, Nat.mul_zero, pow_zero]
  | succ k ih =>
    exact nesting_H2_hatZMinus_step_odd_to_even hM K2star μ k
      (nesting_H2_hatZMinus_step_even_to_odd hM K2star μ k ih)

/-- **ノート (h2.z−) の奇数側**: `n = 2k+1` のとき `(-1)^{k+1} (2K_2^*)^{2k+1} hat(Y)_μ`。 -/
theorem nesting_H2_hatZMinus_odd (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (K2star • H2 M) (2 * k + 1) (hatZ M 1 μ)
      = ((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * k + 1)) • hatY M μ :=
  nesting_H2_hatZMinus_step_even_to_odd hM K2star μ k (nesting_H2_hatZMinus_even hM K2star μ k)

/-! ## ノート (h2.y): `F_n := [K_2^*H_2, …, [K_2^*H_2, hat(Y)_μ]…]` -/

/-- ノート (h2.y) の帰納段階 1（`n = 2k` 偶数 → `n+1` 奇数）。 -/
theorem nesting_H2_hatY_step_even_to_odd (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ)
    (ih : adPow (K2star • H2 M) (2 * k) (hatY M μ)
      = ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k)) • hatY M μ) :
    adPow (K2star • H2 M) (2 * k + 1) (hatY M μ)
      = ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k + 1)) • hatZ M 1 μ := by
  calc adPow (K2star • H2 M) (2 * k + 1) (hatY M μ)
      -- `n` 重の交換子の定義（`F_{n+1} = [K_2^*H_2, F_n]`）
      = ⁅K2star • H2 M, adPow (K2star • H2 M) (2 * k) (hatY M μ)⁆ := by
        rw [adPow_succ, Ring.lie_def]
    -- 帰納法の仮定
    _ = ⁅K2star • H2 M, ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k)) • hatY M μ⁆ := by rw [ih]
    -- 交換子の双線型性
    _ = (K2star * ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k))) • ⁅H2 M, hatY M μ⁆ :=
        comm_smul_smul _ _ _ _
    -- (D)
    _ = (K2star * ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k))) • ((2 : ℂ) • hatZ M 1 μ) := by
        rw [lie_H2_hatY hM μ]
    -- `2K_2^*·(2K_2^*)^n = (2K_2^*)^{n+1}` とスカラーの積の可換性。
    -- 続く `((n+1)-1)/2 = n/2` は `n = 2k` で両辺とも `k`
    _ = ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k + 1)) • hatZ M 1 μ := by
        rw [smul_smul]
        congr 1
        ring

/-- ノート (h2.y) の帰納段階 2（`n = 2k+1` 奇数 → `n+1` 偶数）。 -/
theorem nesting_H2_hatY_step_odd_to_even (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ)
    (ih : adPow (K2star • H2 M) (2 * k + 1) (hatY M μ)
      = ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k + 1)) • hatZ M 1 μ) :
    adPow (K2star • H2 M) (2 * (k + 1)) (hatY M μ)
      = ((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * (k + 1))) • hatY M μ := by
  calc adPow (K2star • H2 M) (2 * (k + 1)) (hatY M μ)
      -- `n` 重の交換子の定義（`2(k+1) = (2k+1)+1`）
      = ⁅K2star • H2 M, adPow (K2star • H2 M) (2 * k + 1) (hatY M μ)⁆ := by
        rw [show 2 * (k + 1) = 2 * k + 1 + 1 by ring, adPow_succ, Ring.lie_def]
    -- 帰納法の仮定
    _ = ⁅K2star • H2 M, ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k + 1)) • hatZ M 1 μ⁆ := by rw [ih]
    -- 交換子の双線型性
    _ = (K2star * ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k + 1))) • ⁅H2 M, hatZ M 1 μ⁆ :=
        comm_smul_smul _ _ _ _
    -- (C)
    _ = (K2star * ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k + 1))) • ((-2 : ℂ) • hatY M μ) := by
        rw [lie_H2_hatZMinus hM μ]
    -- `2K_2^*·(2K_2^*)^n = (2K_2^*)^{n+1}` とスカラーの積の可換性
    _ = ((-1 : ℂ) * (-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k + 1 + 1)) • hatY M μ := by
        rw [smul_smul]
        congr 1
        ring
    -- `(-1)·(-1)^k = (-1)^{k+1}`。続く `(n-1)/2+1 = (n+1)/2` は `n = 2k+1` で両辺とも `k+1`、
    -- `(2K_2^*)^{n+1}` の指数 `n+1` は `2(k+1)`
    _ = ((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * (k + 1))) • hatY M μ := by
        rw [← pow_succ', show 2 * k + 1 + 1 = 2 * (k + 1) by ring]

/-- **ノート (h2.y) の偶数側**: `n = 2k` のとき `(-1)^k (2K_2^*)^{2k} hat(Y)_μ`。 -/
theorem nesting_H2_hatY_even (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (K2star • H2 M) (2 * k) (hatY M μ)
      = ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k)) • hatY M μ := by
  induction k with
  | zero =>
    -- 基底段階
    calc adPow (K2star • H2 M) (2 * 0) (hatY M μ)
        -- `0` 重の交換子の規約
        = hatY M μ := by rw [Nat.mul_zero, adPow_zero]
      -- `1` はスカラー倍の単位元
      _ = ((1 : ℂ) * 1) • hatY M μ := by rw [mul_one, one_smul]
      -- `α^0 = 1` を `α = -1` と `α = 2K_2^*` へ
      _ = ((-1 : ℂ) ^ 0 * (2 * K2star) ^ (2 * 0)) • hatY M μ := by
          rw [pow_zero, Nat.mul_zero, pow_zero]
  | succ k ih =>
    exact nesting_H2_hatY_step_odd_to_even hM K2star μ k
      (nesting_H2_hatY_step_even_to_odd hM K2star μ k ih)

/-- **ノート (h2.y) の奇数側**: `n = 2k+1` のとき `(-1)^k (2K_2^*)^{2k+1} hat(Z)_μ^{(-)}`。 -/
theorem nesting_H2_hatY_odd (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (K2star • H2 M) (2 * k + 1) (hatY M μ)
      = ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k + 1)) • hatZ M 1 μ :=
  nesting_H2_hatY_step_even_to_odd hM K2star μ k (nesting_H2_hatY_even hM K2star μ k)

end Ising2D
