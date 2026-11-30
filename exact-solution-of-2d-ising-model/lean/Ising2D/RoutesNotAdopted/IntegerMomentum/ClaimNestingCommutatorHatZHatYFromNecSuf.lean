/-
# 必要十分版からの導出: `hat(Z)_μ^{(±)}, hat(Y)_μ` についての `n` 重交換子

対応する人手の主張は、参照用ノート `structured-latex/notes/integer_momentum_route_not_adopted.ts` へ退避した
`nesting_of_commutator_of_H_and_Z`（もと `TV1_hatZ_hatY_002_claim_nesting_commutator`）。
ノートの人手の鎖と 1 対 1 の具体版は `RoutesNotAdopted/IntegerMomentum/ClaimNestingCommutatorHatZHatY.lean` にある。

**必要十分版**は `Ising2D/NecSuf/NestedCommutatorTwoDim.lean` の `nested_z_even` / `nested_z_odd` /
`nested_y_even` / `nested_y_odd`（`[h, z] = 2p y`、`[h, y] = -2q z`、`pq = 1` のとき `ad_{Kh}^n` の偶奇の閉じた形。
具体版と同じ帰納段階 1・2 をたどる）。ここでは 8 本を、`y = hat(Y)_μ` と次の `(h, z, p, q)` で特殊化して得る。

| | `h` | `z` | `p` | `q` | `[h, z] = 2p y`・`[h, y] = -2q z` の根拠 | `pq = 1` の根拠 |
| --- | --- | --- | --- | --- | --- | --- |
| (h1.z)(h1.y) | `H_1^{(±)}` | `hat(Z)_μ^{(±)}` | `e^{-iθ}` | `e^{iθ}` | (A) = (1)・(B) = (3) | `e^{-iθ}e^{iθ} = 1`（`expPhase_add`） |
| (h2.z−)(h2.y) | `H_2` | `hat(Z)_μ^{(-)}` | `-1` | `-1` | (C) = (4)・(D) = (6) | `(-1)(-1) = 1` |

(h2.z−) の奇数側と (h2.y) の奇数側は、`p = q = -1` を代入した右辺の符号を具体版の形へ並べ直す 1 行を足す。
具体版のファイルは本ファイルも必要十分版も直接は import しない。
-/
import Ising2D.NecSuf.NestedCommutatorTwoDim
import Ising2D.EigenvalueProblem.ReductionToATheta.ClaimNestedCommutatorFromNecSuf
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimNestingCommutatorHatZHatY

namespace Ising2D

variable {M : ℕ}

/-! ## `[h, z] = 2p y`・`[h, y] = -2q z` と `pq = 1` を (A)〜(D) から読む -/

/-- (A) を `[h, z] = 2p y` の形で（`p = e^{-iθ}`）。 -/
private theorem comm_H1_hatZ (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (μ : ℤ) :
    H1 M η * hatZ M η μ - hatZ M η μ * H1 M η = (2 * expPhase M μ) • hatY M μ := by
  rw [← Ring.lie_def, lie_H1_hatZ_same hM hη μ]

/-- (B) を `[h, y] = -2q z` の形で（`q = e^{iθ}`）。 -/
private theorem comm_H1_hatY (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (μ : ℤ) :
    H1 M η * hatY M μ - hatY M μ * H1 M η = (-2 * expPhase M (-μ)) • hatZ M η μ := by
  rw [← Ring.lie_def, lie_H1_hatY hM hη μ]

/-- (C) を `[h, z] = 2p y` の形で（`p = -1`）。 -/
private theorem comm_H2_hatZMinus (hM : M ≠ 0) (μ : ℤ) :
    H2 M * hatZ M 1 μ - hatZ M 1 μ * H2 M = (2 * (-1 : ℂ)) • hatY M μ := by
  rw [← Ring.lie_def, lie_H2_hatZMinus hM μ]
  norm_num

/-- (D) を `[h, y] = -2q z` の形で（`q = -1`）。 -/
private theorem comm_H2_hatY (hM : M ≠ 0) (μ : ℤ) :
    H2 M * hatY M μ - hatY M μ * H2 M = (-2 * (-1 : ℂ)) • hatZ M 1 μ := by
  rw [← Ring.lie_def, lie_H2_hatY hM μ]
  norm_num

/-- `e^{-iθ}e^{iθ} = 1`。 -/
private theorem expPhase_mul_expPhase_neg (M : ℕ) (μ : ℤ) :
    expPhase M μ * expPhase M (-μ) = 1 := by
  rw [← expPhase_add, add_neg_cancel, expPhase_zero]

private theorem neg_one_mul_neg_one' : (-1 : ℂ) * (-1) = 1 := by norm_num

/-! ## 8 本の特殊化 -/

/-- ノート (h1.z) の偶数側を必要十分版の特殊化として得たもの。 -/
theorem nesting_H1_hatZ_even_of_necSuf (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ)
    (k : ℕ) :
    adPow (K1 • H1 M η) (2 * k) (hatZ M η μ)
      = ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k)) • hatZ M η μ := by
  rw [adPow_eq_iterComm]
  exact NecSuf.nested_z_even (comm_H1_hatZ hM hη μ) (comm_H1_hatY hM hη μ)
    (expPhase_mul_expPhase_neg M μ) K1 k

/-- ノート (h1.z) の奇数側を必要十分版の特殊化として得たもの。 -/
theorem nesting_H1_hatZ_odd_of_necSuf (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ)
    (k : ℕ) :
    adPow (K1 • H1 M η) (2 * k + 1) (hatZ M η μ)
      = ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k + 1) * expPhase M μ) • hatY M μ := by
  rw [adPow_eq_iterComm]
  exact NecSuf.nested_z_odd (comm_H1_hatZ hM hη μ) (comm_H1_hatY hM hη μ)
    (expPhase_mul_expPhase_neg M μ) K1 k

/-- ノート (h1.y) の偶数側を必要十分版の特殊化として得たもの。 -/
theorem nesting_H1_hatY_even_of_necSuf (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ)
    (k : ℕ) :
    adPow (K1 • H1 M η) (2 * k) (hatY M μ)
      = ((-1 : ℂ) ^ k * (2 * K1) ^ (2 * k)) • hatY M μ := by
  rw [adPow_eq_iterComm]
  exact NecSuf.nested_y_even (comm_H1_hatZ hM hη μ) (comm_H1_hatY hM hη μ)
    (expPhase_mul_expPhase_neg M μ) K1 k

/-- ノート (h1.y) の奇数側を必要十分版の特殊化として得たもの。 -/
theorem nesting_H1_hatY_odd_of_necSuf (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (K1 : ℂ) (μ : ℤ)
    (k : ℕ) :
    adPow (K1 • H1 M η) (2 * k + 1) (hatY M μ)
      = ((-1 : ℂ) ^ (k + 1) * (2 * K1) ^ (2 * k + 1) * expPhase M (-μ)) • hatZ M η μ := by
  rw [adPow_eq_iterComm]
  exact NecSuf.nested_y_odd (comm_H1_hatZ hM hη μ) (comm_H1_hatY hM hη μ)
    (expPhase_mul_expPhase_neg M μ) K1 k

/-- ノート (h2.z−) の偶数側を必要十分版の特殊化として得たもの。 -/
theorem nesting_H2_hatZMinus_even_of_necSuf (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (K2star • H2 M) (2 * k) (hatZ M 1 μ)
      = ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k)) • hatZ M 1 μ := by
  rw [adPow_eq_iterComm]
  exact NecSuf.nested_z_even (comm_H2_hatZMinus hM μ) (comm_H2_hatY hM μ)
    neg_one_mul_neg_one' K2star k

/-- ノート (h2.z−) の奇数側を必要十分版の特殊化として得たもの。 -/
theorem nesting_H2_hatZMinus_odd_of_necSuf (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (K2star • H2 M) (2 * k + 1) (hatZ M 1 μ)
      = ((-1 : ℂ) ^ (k + 1) * (2 * K2star) ^ (2 * k + 1)) • hatY M μ := by
  rw [adPow_eq_iterComm, NecSuf.nested_z_odd (comm_H2_hatZMinus hM μ) (comm_H2_hatY hM μ)
    neg_one_mul_neg_one' K2star k]
  -- `p = -1` を代入した `(-1)^k (2K_2^*)^{2k+1} (-1)` を具体版の `(-1)^{k+1} (2K_2^*)^{2k+1}` へ並べ直す
  congr 1
  ring

/-- ノート (h2.y) の偶数側を必要十分版の特殊化として得たもの。 -/
theorem nesting_H2_hatY_even_of_necSuf (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (K2star • H2 M) (2 * k) (hatY M μ)
      = ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k)) • hatY M μ := by
  rw [adPow_eq_iterComm]
  exact NecSuf.nested_y_even (comm_H2_hatZMinus hM μ) (comm_H2_hatY hM μ)
    neg_one_mul_neg_one' K2star k

/-- ノート (h2.y) の奇数側を必要十分版の特殊化として得たもの。 -/
theorem nesting_H2_hatY_odd_of_necSuf (hM : M ≠ 0) (K2star : ℂ) (μ : ℤ) (k : ℕ) :
    adPow (K2star • H2 M) (2 * k + 1) (hatY M μ)
      = ((-1 : ℂ) ^ k * (2 * K2star) ^ (2 * k + 1)) • hatZ M 1 μ := by
  rw [adPow_eq_iterComm, NecSuf.nested_y_odd (comm_H2_hatZMinus hM μ) (comm_H2_hatY hM μ)
    neg_one_mul_neg_one' K2star k]
  -- `q = -1` を代入した `(-1)^{k+1} (2K_2^*)^{2k+1} (-1)` を具体版の `(-1)^k (2K_2^*)^{2k+1}` へ並べ直す
  congr 1
  ring

end Ising2D
