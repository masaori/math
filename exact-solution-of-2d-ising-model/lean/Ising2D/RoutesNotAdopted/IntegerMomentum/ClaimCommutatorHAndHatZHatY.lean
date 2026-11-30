/-
# `H_1^{(±)}, H_2` と `hat(Z)_μ^{(±)}, hat(Y)_μ` の交換関係（**具体版**）

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/integer_momentum_route_not_adopted.ts` へ
退避した次のものである（整数運動量の経路を本文から外したため）。本ファイルはその形式化の記録として残す。

* もと `TV1_hatZ_hatY_001_claim_commutator_H_Z_Y`（ラベル `commutator_of_H_and_Z_Y`）

**必要十分版**は `Ising2D/NecSuf/CommutatorClifford.lean`（名前空間 `Ising2D.NecSuf`、
同じラベル `<commutator_of_H_and_Z_Y>`）。本ファイルの 6 本は、参照用ノートの人手の鎖
（交換子の定義 → 有限和と積の分配 → `hat(Z)` と `hat(Y)` の反交換で並べ替え → 反交換子の値の代入）を
`Mat(2^M, ℂ)`（`TensorPow M`）の具体版の法則でたどる。必要十分版
`Ising2D.NecSuf.CliffordTriple.lie_sum_*` の系として得られることは導出
`ClaimCommutatorHAndHatZHatYFromNecSuf.lean` だけが述べ、本ファイルはそれも必要十分版も import しない。

## 原文の主張（`μ ∈ ℳ`、`θ_μ := 2πμ/M`）

  (1) `[H_1^{(±)}, hat(Z)_μ^{(±)}] = 2 e^{-iθ_μ} hat(Y)_μ`
  (2) `[H_1^{(±)}, hat(Z)_μ^{(∓)}] = 2 e^{-iθ_μ} hat(Y)_μ`
  (3) `[H_1^{(±)}, hat(Y)_μ]       = -2 e^{iθ_μ} hat(Z)_μ^{(±)}`
  (4) `[H_2, hat(Z)_μ^{(-)}]       = -2 hat(Y)_μ`
  (5) `[H_2, hat(Z)_μ^{(+)}]       = -2 hat(Y)_μ + (1/M) ∑_j (-2 e^{-i(2π/M)(-j+μ)} hat(Y)_j)`
  (6) `[H_2, hat(Y)_μ]             = 2 hat(Z)_μ^{(-)}`

## 形式化の過程で見つかった原文の誤り（**(2) と (5) は偽**）

`hat(Z)^{(±)}` どうしの反交換関係は符号が同じときと違うときで値が違う
（`<anticommutator_of_hat_Z_and_hat_Y>` の 1 と 2）:

  `[hat(Z)_μ^{(±)}, hat(Z)_ν^{(±)}]₊ = 2M δ^M_{μ+ν,0} I`
  `[hat(Z)_μ^{(±)}, hat(Z)_ν^{(∓)}]₊ = 2M δ^M_{μ+ν,0} I - 4 e^{-i2π(μ+ν)/M} I`

(2) と (5) はこの第 2 式を使う場合であり、余分な項 `-4 e^{-i2π(μ+ν)/M} I` が残る。
本ファイルの計算では次が正しい（`Y_1, Y_M` は Jordan–Wigner 文字列そのもの。
`hat(Y)` ではないことに注意）:

  (2') `[H_1^{(±)}, hat(Z)_μ^{(∓)}] = 2 e^{-iθ_μ} hat(Y)_μ - 4 e^{-iθ_μ} Y_M`
  (5') `[H_2, hat(Z)_μ^{(+)}]       = -2 hat(Y)_μ + 4 e^{-iθ_μ} Y_1`

* (2) について: 原文自身が最終段まで余分な項
  `-(4/M) e^{-iθ_μ} ∑_{k=1}^M Y_k M δ^M_{(k,0)}` を持っており、そこで**この項を `0` と置いて**
  結論している（`structured-latex` の当該ブロックの `conversion.notes` にもその旨が記録されている）。
  しかし `k ∈ {1,…,M}` の範囲で `δ^M_{(k,0)} = 1` になるのは `k = M` であって、この項は
  `-4 e^{-iθ_μ} Y_M` に等しく、消えない。
* (5) について: 原文は `-[hat(Z)_μ^{(+)}, hat(Z)_{-j}^{(-)}]₊` を展開するとき、
  マイナス符号を第 1 項にしか分配しておらず（第 2 項が `-4e` のまま符号が変わっていない）、
  さらに次の行で係数 `4` が `2` になっている。正しく分配すると `+4 e^{-i(2π/M)(-j+μ)}` で、
  和を実行すると `+4 e^{-iθ_μ} Y_1` になる。原文の値とは符号も係数も異なる。

いずれも Lean 側で**原文の主張が偽であること**を証明した
（`lie_H1_hatZ_opp_ne_orig`, `lie_H2_hatZPlus_ne_orig`。`Y_m` は `Y_m^2 = 1` より `0` でない）。

なお、後段（`<nesting_of_commutator_of_H_and_Z>` 以降）が使うのは (1)(3)(4)(6) の 4 本だけで
（当該ブロックの proof が (A)(B)(C)(D) として明示している）、誤っている (2)(5) は使われていない。
したがってこの誤りは後段の結論には波及しない。

## 添字の扱い

添字 `μ` は `ℤ` のまま扱う（既存の `hatZ`, `hatY` と同じ方針）。
原文は `δ^M_{-j+μ,0}` を満たす `j ∈ {1,…,M}` を 3 通りに場合分けして決定しているが、
Lean では「`M` を法として合同なら `hat(Z)`, `hat(Y)`, 位相因子はすべて等しい」
（`hatZ_congr`, `hatY_congr`, `expPhase_congr`）にまとめてある。
原文の 3 通りの場合分けは、この合同不変性を `μ` の範囲ごとに手で書き下したものにほかならない。
-/
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimH1H2ViaHatZHatY
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimAnticommutatorHatZHatY
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowMatMultAssociative
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowMatrixEqualsNegationIfSumIsZero
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimNegationFactorsOutOfTensorPowProduct
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowDifferenceIsSumWithNegation
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowDoubleNegation
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowMatMultDistributesOverSum
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimNegationDistributesOverTensorPowSum
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimIdentityAndScalarMultipleInTensorPowProduct
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowScalarMultipleDistributesOverMatrixDifference
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowScalarMultipleOfNegatedMatrix
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowZeroScalarMultipleAndMatrixSumCommutative

namespace Ising2D

variable {M : ℕ}

/-- 本文から退避した経路の記録の中だけで使う読み替え: `exp_sum` の具体版 `expPhase_sum` の和の添字（人手の添字 `finIndexToZZ M j`）を、
この経路の記録が書く Lean の添字の値 `j.val + 1` へ戻した形。 -/
private theorem expPhase_sum_valInCommutatorHAndHatZHatY {M : ℕ} (hM : M ≠ 0) (k : ℤ) :
    ∑ j : Fin M, expPhase M ((((j : ℕ) : ℤ) + 1) * k) = (M : ℂ) * deltaMod M k 0 := by
  have h := expPhase_sum hM k
  simp only [finIndexToZZ, inclusionNNtoZZ_eq_natCast] at h
  exact h

/-- 本文から退避した経路の記録の中だけで使う読み替え: `dvd_sub_iff_eq` の人手の添字の差を、Lean の添字の値の差へ戻した形。 -/
private theorem dvd_sub_iff_eq_valInCommutatorHAndHatZHatY {M : ℕ} (j m : Fin M) :
    ((M : ℤ) ∣ ((j : ℕ) : ℤ) - ((m : ℕ) : ℤ)) ↔ j = m := by
  have h := dvd_sub_iff_eq j m
  simp only [finIndexToZZ, inclusionNNtoZZ_eq_natCast, add_sub_add_right_eq_sub] at h
  exact h


/-! site 添字 `1` と `M` の `firstSite`・`lastSite` は
`PartitionFunction/ProjectionAndJordanWigner/DefinitionH1H2V1V2.lean` にある。 -/

/-! ## 補助: `δ^M` と位相因子 -/

theorem expPhase_ne_zero (M : ℕ) (k : ℤ) : expPhase M k ≠ 0 := Complex.exp_ne_zero _

theorem deltaMod_neg (M : ℕ) (x : ℤ) : deltaMod M (-x) 0 = deltaMod M x 0 := by
  simp only [deltaMod, sub_zero, dvd_neg]

/-- `j ∈ {1,…,M}` の範囲で `δ^M_{(j,0)} = 1` になるのは `j = M` だけ。 -/
theorem deltaMod_succ_eq (hM : M ≠ 0) (k : Fin M) :
    deltaMod M (((k : ℕ) : ℤ) + 1) 0 = if k = lastSite M hM then 1 else 0 := by
  have hcast : (((k : ℕ) : ℤ) + 1) = (((k : ℕ) + 1 : ℕ) : ℤ) := by push_cast; ring
  have hiff : ((M : ℤ) ∣ (((k : ℕ) : ℤ) + 1)) ↔ k = lastSite M hM := by
    rw [hcast, Int.natCast_dvd_natCast]
    constructor
    · intro h
      have := Nat.le_of_dvd (Nat.succ_pos _) h
      have hk : (k : ℕ) + 1 = M := Nat.le_antisymm k.isLt this
      exact Fin.val_injective (by simp [lastSite]; omega)
    · intro h
      have hk : (k : ℕ) = M - 1 := by rw [h]; rfl
      have : (k : ℕ) + 1 = M := by
        have := Nat.pos_of_ne_zero hM
        omega
      exact ⟨1, by omega⟩
  rw [deltaMod, sub_zero]
  by_cases h : k = lastSite M hM
  · rw [if_pos (hiff.2 h), if_pos h]
  · rw [if_neg (fun hd => h (hiff.1 hd)), if_neg h]

/-- `j ∈ {1,…,M}` の範囲（Lean では `0,…,M-1`）で `δ^M_{(j-1,0)} = 1` になるのは `j = 1` だけ。 -/
theorem deltaMod_val_eq (hM : M ≠ 0) (k : Fin M) :
    deltaMod M ((k : ℕ) : ℤ) 0 = if k = firstSite M hM then 1 else 0 := by
  have hiff : ((M : ℤ) ∣ ((k : ℕ) : ℤ)) ↔ k = firstSite M hM := by
    rw [Int.natCast_dvd_natCast]
    constructor
    · intro h
      have hk0 : (k : ℕ) = 0 := Nat.eq_zero_of_dvd_of_lt h k.isLt
      exact Fin.val_injective (by simp [firstSite, hk0])
    · intro h
      have : (k : ℕ) = 0 := by rw [h]; rfl
      exact ⟨0, by omega⟩
  rw [deltaMod, sub_zero]
  by_cases h : k = firstSite M hM
  · rw [if_pos (hiff.2 h), if_pos h]
  · rw [if_neg (fun hd => h (hiff.1 hd)), if_neg h]

/-! ## 補助: `δ^M` による添字の選択（原文の場合分けの代わり）

原文は `δ^M_{-j+μ,0}` を満たす `j ∈ {1,…,M}` を `μ` の範囲で 3 通りに分けて決定し、
そのあと `M` 周期性で 3 つの場合を 1 つにまとめている。ここでは
「`M` を法として合同なら値が等しい」関数 `F` に対して、和が `F(μ)` になることを一度に示す。 -/

theorem sum_deltaMod_select {A : Type*} [AddCommMonoid A] [Module ℂ A]
    (hM : M ≠ 0) (μ : ℤ) (F : ℤ → A)
    (hF : ∀ a b : ℤ, (M : ℤ) ∣ a - b → F a = F b) :
    ∑ j : Fin M, deltaMod M (μ - (((j : ℕ) : ℤ) + 1)) 0 • F (((j : ℕ) : ℤ) + 1) = F μ := by
  classical
  have hM0 : (0 : ℤ) < (M : ℤ) := by exact_mod_cast Nat.pos_of_ne_zero hM
  have hr0 : 0 ≤ (μ - 1) % (M : ℤ) := Int.emod_nonneg _ (ne_of_gt hM0)
  have hrM : (μ - 1) % (M : ℤ) < (M : ℤ) := Int.emod_lt_of_pos _ hM0
  have hrtoNat : (((μ - 1) % (M : ℤ)).toNat : ℤ) = (μ - 1) % (M : ℤ) := Int.toNat_of_nonneg hr0
  have hlt : ((μ - 1) % (M : ℤ)).toNat < M := by omega
  set j₀ : Fin M := ⟨((μ - 1) % (M : ℤ)).toNat, hlt⟩ with hj₀
  have hj₀val : ((j₀ : ℕ) : ℤ) = (μ - 1) % (M : ℤ) := hrtoNat
  have hdvd₀ : (M : ℤ) ∣ (μ - (((j₀ : ℕ) : ℤ) + 1)) := by
    rw [hj₀val,
      show μ - ((μ - 1) % (M : ℤ) + 1) = (μ - 1) - (μ - 1) % (M : ℤ) from by ring]
    exact dvd_sub_comm.mp Int.dvd_emod_sub_self
  rw [Finset.sum_eq_single_of_mem j₀ (Finset.mem_univ _)]
  · rw [deltaMod, sub_zero, if_pos hdvd₀, one_smul]
    exact hF _ _ (by
      have : (((j₀ : ℕ) : ℤ) + 1) - μ = -(μ - (((j₀ : ℕ) : ℤ) + 1)) := by ring
      rw [this]
      exact (dvd_neg).2 hdvd₀)
  · intro j _ hj
    rw [deltaMod, sub_zero, if_neg, zero_smul]
    intro hdvd
    apply hj
    have hsub : (M : ℤ) ∣ (((j₀ : ℕ) : ℤ) - ((j : ℕ) : ℤ)) := by
      have h := dvd_sub hdvd hdvd₀
      have heq : (μ - (((j : ℕ) : ℤ) + 1)) - (μ - (((j₀ : ℕ) : ℤ) + 1))
          = ((j₀ : ℕ) : ℤ) - ((j : ℕ) : ℤ) := by ring
      rwa [heq] at h
    exact ((dvd_sub_iff_eq_valInCommutatorHAndHatZHatY j₀ j).1 hsub).symm

/-! ## 合同不変性（`sum_deltaMod_select` に渡す `F` たち） -/

theorem congr_hatY (hM : M ≠ 0) : ∀ a b : ℤ, (M : ℤ) ∣ a - b → hatY M a = hatY M b :=
  fun _ _ h => hatY_congr hM h

theorem congr_expPhase_smul_hatY (hM : M ≠ 0) :
    ∀ a b : ℤ, (M : ℤ) ∣ a - b → expPhase M a • hatY M a = expPhase M b • hatY M b :=
  fun _ _ h => by rw [expPhase_congr hM h, hatY_congr hM h]

theorem congr_hatZ_neg (hM : M ≠ 0) (η : ℂ) :
    ∀ a b : ℤ, (M : ℤ) ∣ a - b → hatZ M η (-a) = hatZ M η (-b) :=
  fun a b h => hatZ_congr hM η (by rw [show -a - -b = -(a - b) from by ring]; exact (dvd_neg).2 h)

theorem congr_expPhase_smul_hatZ_neg (hM : M ≠ 0) (η : ℂ) :
    ∀ a b : ℤ, (M : ℤ) ∣ a - b →
      expPhase M a • hatZ M η (-a) = expPhase M b • hatZ M η (-b) :=
  fun a b h => by rw [expPhase_congr hM h, congr_hatZ_neg hM η a b h]

/-! ## 補助: `hat(Y)` の総和（原文が `0` と置いた項の正体） -/

/-- `∑_{j=1}^{M} hat(Y)_j = M Y_M`。

原文 (2) の最終段に現れる `∑_k Y_k M δ^M_{(k,0)}` がこれにあたる（`k = M` の項だけ残る）。 -/
theorem sum_hatY (hM : M ≠ 0) :
    ∑ j : Fin M, hatY M (((j : ℕ) : ℤ) + 1) = (M : ℂ) • Y (lastSite M hM) := by
  have hswap : ∑ j : Fin M, hatY M (((j : ℕ) : ℤ) + 1)
      = ∑ k : Fin M, (∑ j : Fin M,
          expPhase M ((((j : ℕ) : ℤ) + 1) * (((k : ℕ) : ℤ) + 1))) • Y k := by
    simp only [hatY]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Finset.sum_smul]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [show ((((k : ℕ) : ℤ) + 1) * (((j : ℕ) : ℤ) + 1))
        = ((((j : ℕ) : ℤ) + 1) * (((k : ℕ) : ℤ) + 1)) from by ring]
  rw [hswap]
  have : ∀ k : Fin M, (∑ j : Fin M,
      expPhase M ((((j : ℕ) : ℤ) + 1) * (((k : ℕ) : ℤ) + 1))) • Y k
      = ((M : ℂ) * (if k = lastSite M hM then 1 else 0)) • Y k := by
    intro k
    rw [expPhase_sum_valInCommutatorHAndHatZHatY hM, deltaMod_succ_eq hM]
  rw [Finset.sum_congr rfl fun k _ => this k,
    Finset.sum_eq_single_of_mem (lastSite M hM) (Finset.mem_univ _)]
  · rw [if_pos rfl, mul_one]
  · intro k _ hk
    rw [if_neg hk, mul_zero, zero_smul]

/-- `∑_{j=1}^{M} e^{i 2πj/M} hat(Y)_j = M Y_1`。

原文 (5) に現れる `∑_j e^{-i(2π/M)(-j+μ)} hat(Y)_j` の `e^{-iθ_μ}` を除いた部分。 -/
theorem sum_expPhase_neg_smul_hatY (hM : M ≠ 0) :
    ∑ j : Fin M, expPhase M (-(((j : ℕ) : ℤ) + 1)) • hatY M (((j : ℕ) : ℤ) + 1)
      = (M : ℂ) • Y (firstSite M hM) := by
  have hswap : ∑ j : Fin M, expPhase M (-(((j : ℕ) : ℤ) + 1)) • hatY M (((j : ℕ) : ℤ) + 1)
      = ∑ k : Fin M, (∑ j : Fin M,
          expPhase M ((((j : ℕ) : ℤ) + 1) * ((k : ℕ) : ℤ))) • Y k := by
    simp only [hatY, Finset.smul_sum, smul_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Finset.sum_smul]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← expPhase_add, show (-(((j : ℕ) : ℤ) + 1) + ((((k : ℕ) : ℤ) + 1) * (((j : ℕ) : ℤ) + 1)))
        = ((((j : ℕ) : ℤ) + 1) * ((k : ℕ) : ℤ)) from by ring]
  rw [hswap]
  have : ∀ k : Fin M, (∑ j : Fin M,
      expPhase M ((((j : ℕ) : ℤ) + 1) * ((k : ℕ) : ℤ))) • Y k
      = ((M : ℂ) * (if k = firstSite M hM then 1 else 0)) • Y k := by
    intro k
    rw [expPhase_sum_valInCommutatorHAndHatZHatY hM, deltaMod_val_eq hM]
  rw [Finset.sum_congr rfl fun k _ => this k,
    Finset.sum_eq_single_of_mem (firstSite M hM) (Finset.mem_univ _)]
  · rw [if_pos rfl, mul_one]
  · intro k _ hk
    rw [if_neg hk, mul_zero, zero_smul]

/-! ## 人手の鎖の共通部分（`Mat(2^M, ℂ)` の具体版の法則による）

ノートの証明 (1)・(2)・(3)・(4.1)・(4.2)・(5)（主張の (1)・(2)・(3)・(4)・(5)・(6) の順）は、どれも同じ形の 3 段からなる。

* 交換子の定義と有限和・スカラー倍の分配で、`[ (1/M) ∑ⱼ γⱼ (aⱼ bⱼ), w ]` を `(1/M) ∑ⱼ γⱼ [aⱼ bⱼ, w]` にする
  （`lie_smul_left_tensorPow`・`lie_sum_smul_left_tensorPow`）。
* 積の 2 つの因子のうち一方が `w` と反可換なので、`[aⱼ bⱼ, w]` を残りの因子と `w` の反交換子で書く
  （`lie_mul_of_acomm_left_eq_zero_tensorPow`・`lie_mul_of_acomm_right_eq_zero_tensorPow`）。
* 反交換子の値（`<anticommutator_of_hat_Z_and_hat_Y>`、スカラー倍の単位行列）を代入し、単位行列との積を整理する
  （`lie_sum_mul_of_acomm_left_eq_zero_tensorPow`・`lie_sum_mul_of_acomm_right_eq_zero_tensorPow`）。 -/

/-- 交換子はスカラー倍を外へ出す: `[c X, W] = c [X, W]`（`c ∈ ℂ`、`X, W ∈ Mat(2^M, ℂ)`）。 -/
theorem lie_smul_left_tensorPow (c : ℂ) (X W : TensorPow M) : ⁅c • X, W⁆ = c • ⁅X, W⁆ :=
  calc ⁅c • X, W⁆
      = (c • X) * W - W * (c • X) := Ring.lie_def _ _              -- 交換子の定義
    _ = c • (X * W) - c • (W * X) := by
          rw [smul_mul_matrix_tensorPow, mul_smul_matrix_tensorPow]
                                                                      -- スカラー倍は積の左右の因子から外へ出る
    _ = c • (X * W - W * X) := (smul_sub_tensorPow c _ _).symm       -- スカラー倍の差への分配（右辺から左辺へ）
    _ = c • ⁅X, W⁆ := by rw [Ring.lie_def]                          -- 交換子の定義

/-- 交換子は第 1 引数の有限線型結合を外へ出す: `[∑ⱼ γⱼ Xⱼ, W] = ∑ⱼ γⱼ [Xⱼ, W]`（`j ∈ {1,…,M}`）。
ノートの「有限和と行列の積の分配律」「有限和どうしの差は項ごとの差の和」「分配律」の 3 行に当たる。 -/
theorem lie_sum_smul_left_tensorPow (γ : Fin M → ℂ) (X : Fin M → TensorPow M) (W : TensorPow M) :
    ⁅∑ j, γ j • X j, W⁆ = ∑ j, γ j • ⁅X j, W⁆ :=
  calc ⁅∑ j, γ j • X j, W⁆
      = (∑ j, γ j • X j) * W - W * (∑ j, γ j • X j) := Ring.lie_def _ _
                                                                      -- 交換子の定義
    _ = (∑ j, (γ j • X j) * W) - ∑ j, W * (γ j • X j) := by
          rw [Finset.sum_mul, Finset.mul_sum]                        -- 有限和と行列の積の分配律
    _ = (∑ j, γ j • (X j * W)) - ∑ j, γ j • (W * X j) := by
          simp only [smul_mul_matrix_tensorPow, mul_smul_matrix_tensorPow]
                                                                      -- スカラー倍は積の左右の因子から外へ出る（各項）
    _ = ∑ j, (γ j • (X j * W) - γ j • (W * X j)) := (Finset.sum_sub_distrib _ _).symm
                                                                      -- 有限和どうしの差は項ごとの差の和
    _ = ∑ j, γ j • (X j * W - W * X j) := by
          simp only [← smul_sub_tensorPow]                           -- 分配律（各項）
    _ = ∑ j, γ j • ⁅X j, W⁆ := by simp only [Ring.lie_def]           -- 交換子の定義（各項）

/-- 左の因子が `W` と反可換なら `[A B, W] = A [B, W]₊`。ノートの証明 (1)・(2)・(5) の各項の鎖
（`W A = -A W` で `- W A B` を `+ A W B` に替え、`A` をくくり出す）に当たる。 -/
theorem lie_mul_of_acomm_left_eq_zero_tensorPow (A B W : TensorPow M) (h : acomm W A = 0) :
    ⁅A * B, W⁆ = A * acomm B W := by
  have hWA : W * A = -(A * W) := eq_neg_of_add_eq_zero_tensorPow _ _ h
                                                                      -- `[W, A]₊ = 0` を移項
  calc ⁅A * B, W⁆
      = A * B * W - W * (A * B) := Ring.lie_def _ _                 -- 交換子の定義
    _ = A * B * W - W * A * B := by rw [mat_mult_associative_tensorPow W A B]
                                                                      -- 行列の積の結合律
    _ = A * B * W - (-(A * W)) * B := by rw [hWA]                     -- `W A = -A W`
    _ = A * B * W - (-(A * W * B)) := by rw [neg_mul_matrix_tensorPow]
                                                                      -- 符号反転は左の因子から外へ出る
    _ = A * B * W + (-(-(A * W * B))) := sub_eq_add_neg_tensorPow _ _
                                                                      -- 行列の差は符号反転との和
    _ = A * B * W + A * W * B := by rw [neg_neg_tensorPow]            -- 二重の符号反転
    _ = A * (B * W) + A * (W * B) := by
          rw [mat_mult_associative_tensorPow A B W, mat_mult_associative_tensorPow A W B]
                                                                      -- 行列の積の結合律（2 か所）
    _ = A * (B * W + W * B) := (mul_add_matrix_tensorPow _ _ _).symm  -- 分配律（右辺から左辺へ）
    _ = A * acomm B W := rfl                                          -- 反交換子の定義

/-- 右の因子が `W` と反可換なら `[A B, W] = -([A, W]₊ B)`。ノートの証明 (3)・(4.1)・(4.2) の各項の鎖
（`B W = -W B` で `A B W` を `-A W B` に替え、`B` をくくり出す）に当たる。 -/
theorem lie_mul_of_acomm_right_eq_zero_tensorPow (A B W : TensorPow M) (h : acomm B W = 0) :
    ⁅A * B, W⁆ = -(acomm A W * B) := by
  have hBW : B * W = -(W * B) := eq_neg_of_add_eq_zero_tensorPow _ _ h
                                                                      -- `[B, W]₊ = 0` を移項
  calc ⁅A * B, W⁆
      = A * B * W - W * (A * B) := Ring.lie_def _ _                 -- 交換子の定義
    _ = A * (B * W) - W * A * B := by
          rw [mat_mult_associative_tensorPow A B W, mat_mult_associative_tensorPow W A B]
                                                                      -- 行列の積の結合律（2 か所）
    _ = A * (-(W * B)) - W * A * B := by rw [hBW]                     -- `B W = -W B`
    _ = -(A * (W * B)) - W * A * B := by rw [mul_neg_matrix_tensorPow]
                                                                      -- 符号反転は右の因子から外へ出る
    _ = -(A * W * B) - W * A * B := by rw [mat_mult_associative_tensorPow A W B]
                                                                      -- 行列の積の結合律（右辺から左辺へ）
    _ = -(A * W * B) + (-(W * A * B)) := sub_eq_add_neg_tensorPow _ _
                                                                      -- 行列の差は符号反転との和
    _ = -(A * W * B + W * A * B) := (neg_add_tensorPow _ _).symm      -- 符号反転の和への分配（右辺から左辺へ）
    _ = -((A * W + W * A) * B) := by rw [add_mul_matrix_tensorPow]    -- 分配律（右辺から左辺へ）
    _ = -(acomm A W * B) := rfl                                       -- 反交換子の定義

/-- 左の因子が `W` と反可換で、右の因子と `W` の反交換子がスカラー倍の単位行列 `Dⱼ I` なら
`[∑ⱼ γⱼ (Aⱼ Bⱼ), W] = ∑ⱼ (γⱼ Dⱼ) Aⱼ`。ノートの証明 (1)・(2)・(5) の鎖のうち、交換子の展開から
「単位行列との積とスカラーの整理」の行までに当たる。 -/
theorem lie_sum_mul_of_acomm_left_eq_zero_tensorPow (γ : Fin M → ℂ) (A B : Fin M → TensorPow M)
    (W : TensorPow M) (D : Fin M → ℂ) (hA : ∀ j, acomm W (A j) = 0)
    (hB : ∀ j, acomm (B j) W = D j • (1 : TensorPow M)) :
    ⁅∑ j, γ j • (A j * B j), W⁆ = ∑ j, (γ j * D j) • A j :=
  calc ⁅∑ j, γ j • (A j * B j), W⁆
      = ∑ j, γ j • ⁅A j * B j, W⁆ := lie_sum_smul_left_tensorPow _ _ _
                                                                      -- 交換子の展開（上の補題）
    _ = ∑ j, γ j • (A j * acomm (B j) W) := by
          simp only [lie_mul_of_acomm_left_eq_zero_tensorPow _ _ _ (hA _)]
                                                                      -- 左の因子の反可換性（各項）
    _ = ∑ j, γ j • (A j * (D j • (1 : TensorPow M))) := by simp only [hB]
                                                                      -- 反交換子の値（各項）
    _ = ∑ j, γ j • (D j • (A j * (1 : TensorPow M))) := by simp only [mul_smul_matrix_tensorPow]
                                                                      -- スカラー倍は右の因子から外へ出る
    _ = ∑ j, γ j • (D j • A j) := by simp only [mul_identity_matrix_tensorPow]
                                                                      -- 単位行列は右からの積の単位元
    _ = ∑ j, (γ j * D j) • A j := by simp only [smul_smul]           -- スカラー倍の結合律

/-- 右の因子が `W` と反可換で、左の因子と `W` の反交換子がスカラー倍の単位行列 `Dⱼ I` なら
`[∑ⱼ γⱼ (Aⱼ Bⱼ), W] = -∑ⱼ (γⱼ Dⱼ) Bⱼ`。ノートの証明 (3)・(4.1)・(4.2) の鎖のうち、交換子の展開から
「単位行列との積とスカラーの整理」の行までに当たる。 -/
theorem lie_sum_mul_of_acomm_right_eq_zero_tensorPow (γ : Fin M → ℂ) (A B : Fin M → TensorPow M)
    (W : TensorPow M) (D : Fin M → ℂ) (hA : ∀ j, acomm (A j) W = D j • (1 : TensorPow M))
    (hB : ∀ j, acomm (B j) W = 0) :
    ⁅∑ j, γ j • (A j * B j), W⁆ = -∑ j, (γ j * D j) • B j :=
  calc ⁅∑ j, γ j • (A j * B j), W⁆
      = ∑ j, γ j • ⁅A j * B j, W⁆ := lie_sum_smul_left_tensorPow _ _ _
                                                                      -- 交換子の展開（上の補題）
    _ = ∑ j, γ j • (-(acomm (A j) W * B j)) := by
          simp only [lie_mul_of_acomm_right_eq_zero_tensorPow _ _ _ (hB _)]
                                                                      -- 右の因子の反可換性（各項）
    _ = ∑ j, γ j • (-((D j • (1 : TensorPow M)) * B j)) := by simp only [hA]
                                                                      -- 反交換子の値（各項）
    _ = ∑ j, γ j • (-(D j • ((1 : TensorPow M) * B j))) := by simp only [smul_mul_matrix_tensorPow]
                                                                      -- スカラー倍は左の因子から外へ出る
    _ = ∑ j, γ j • (-(D j • B j)) := by simp only [identity_matrix_mul_tensorPow]
                                                                      -- 単位行列は左からの積の単位元
    _ = ∑ j, (-(γ j • (D j • B j))) := by simp only [smul_neg_matrix_tensorPow]
                                                                      -- 符号反転した行列のスカラー倍
    _ = ∑ j, (-((γ j * D j) • B j)) := by simp only [smul_smul]       -- スカラー倍の結合律
    _ = -∑ j, (γ j * D j) • B j := Finset.sum_neg_distrib _          -- 有限和の符号反転

/-! ## 原文 (1)〜(6) -/

/-- **原文 (1) の形式化**: `[H_1^{(±)}, hat(Z)_μ^{(±)}] = 2 e^{-iθ_μ} hat(Y)_μ`。 -/
theorem lie_H1_hatZ_same (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (μ : ℤ) :
    ⁅H1 M η, hatZ M η μ⁆ = (2 * expPhase M μ) • hatY M μ := by
  have hMC : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM
  have key := lie_sum_mul_of_acomm_left_eq_zero_tensorPow (fun j : Fin M => expPhase M (((j : ℕ) : ℤ) + 1))
      (fun j : Fin M => hatY M (((j : ℕ) : ℤ) + 1))
      (fun j : Fin M => hatZ M η (-(((j : ℕ) : ℤ) + 1)))
      (hatZ M η μ) (fun j => 2 * (M : ℂ) * deltaMod M (-(((j : ℕ) : ℤ) + 1) + μ) 0)
      (fun j => acomm_hatZ_hatY η μ _) (fun j => acomm_hatZ_hatZ_same hM hη _ μ)
                                              -- 交換子の展開・反可換性・反交換子の値（<anticommutator_of_hat_Z_and_hat_Y>）
  beta_reduce at key
  rw [H1_eq_hat_sum hM, lie_smul_left_tensorPow, key]
  have hterm : ∀ j : Fin M,
      (expPhase M (((j : ℕ) : ℤ) + 1) *
        (2 * (M : ℂ) * deltaMod M (-(((j : ℕ) : ℤ) + 1) + μ) 0)) • hatY M (((j : ℕ) : ℤ) + 1)
      = (2 * (M : ℂ)) • (deltaMod M (μ - (((j : ℕ) : ℤ) + 1)) 0 •
          (expPhase M (((j : ℕ) : ℤ) + 1) • hatY M (((j : ℕ) : ℤ) + 1))) := by
    intro j
    simp only [show -(((j : ℕ) : ℤ) + 1) + μ = μ - (((j : ℕ) : ℤ) + 1) from by ring, smul_smul]
    congr 1
    ring
  rw [Finset.sum_congr rfl fun j _ => hterm j, ← Finset.smul_sum,
    sum_deltaMod_select hM μ (fun k => expPhase M k • hatY M k) (congr_expPhase_smul_hatY hM)]
  simp only [smul_smul]
  congr 1
  field_simp

/-- **原文 (3) の形式化**: `[H_1^{(±)}, hat(Y)_μ] = -2 e^{iθ_μ} hat(Z)_μ^{(±)}`
（`e^{iθ_μ} = expPhase M (-μ)`）。 -/
theorem lie_H1_hatY (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (μ : ℤ) :
    ⁅H1 M η, hatY M μ⁆ = (-2 * expPhase M (-μ)) • hatZ M η μ := by
  have hMC : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM
  have key := lie_sum_mul_of_acomm_right_eq_zero_tensorPow (fun j : Fin M => expPhase M (((j : ℕ) : ℤ) + 1))
      (fun j : Fin M => hatY M (((j : ℕ) : ℤ) + 1))
      (fun j : Fin M => hatZ M η (-(((j : ℕ) : ℤ) + 1)))
      (hatY M μ) (fun j => 2 * (M : ℂ) * deltaMod M ((((j : ℕ) : ℤ) + 1) + μ) 0)
      (fun j => acomm_hatY_hatY hM _ μ) (fun j => acomm_hatZ_hatY η _ μ)
                                              -- 交換子の展開・反可換性・反交換子の値（<anticommutator_of_hat_Z_and_hat_Y>）
  beta_reduce at key
  rw [H1_eq_hat_sum hM, lie_smul_left_tensorPow, key]
  have hterm : ∀ j : Fin M,
      (expPhase M (((j : ℕ) : ℤ) + 1) *
        (2 * (M : ℂ) * deltaMod M ((((j : ℕ) : ℤ) + 1) + μ) 0)) •
          hatZ M η (-(((j : ℕ) : ℤ) + 1))
      = (2 * (M : ℂ)) • (deltaMod M (-μ - (((j : ℕ) : ℤ) + 1)) 0 •
          (expPhase M (((j : ℕ) : ℤ) + 1) • hatZ M η (-(((j : ℕ) : ℤ) + 1)))) := by
    intro j
    rw [show (((j : ℕ) : ℤ) + 1) + μ = -(-μ - (((j : ℕ) : ℤ) + 1)) from by ring, deltaMod_neg]
    simp only [smul_smul]
    congr 1
    ring
  rw [Finset.sum_congr rfl fun j _ => hterm j, ← Finset.smul_sum,
    sum_deltaMod_select hM (-μ) (fun k => expPhase M k • hatZ M η (-k))
      (congr_expPhase_smul_hatZ_neg hM η), neg_neg]
  simp only [smul_smul, ← neg_smul]
  congr 1
  field_simp

/-- **原文 (2) の訂正版**: `[H_1^{(±)}, hat(Z)_μ^{(∓)}] = 2 e^{-iθ_μ} hat(Y)_μ - 4 e^{-iθ_μ} Y_M`。

原文は右辺第 2 項を `0` と置いているが、消えない（冒頭コメント参照）。 -/
theorem lie_H1_hatZ_opp (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (μ : ℤ) :
    ⁅H1 M η, hatZ M (-η) μ⁆
      = (2 * expPhase M μ) • hatY M μ - (4 * expPhase M μ) • Y (lastSite M hM) := by
  have hMC : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM
  have key := lie_sum_mul_of_acomm_left_eq_zero_tensorPow (fun j : Fin M => expPhase M (((j : ℕ) : ℤ) + 1))
      (fun j : Fin M => hatY M (((j : ℕ) : ℤ) + 1))
      (fun j : Fin M => hatZ M η (-(((j : ℕ) : ℤ) + 1)))
      (hatZ M (-η) μ) (fun j => 2 * (M : ℂ) * deltaMod M (-(((j : ℕ) : ℤ) + 1) + μ) 0 - 4 * expPhase M (-(((j : ℕ) : ℤ) + 1) + μ))
      (fun j => acomm_hatZ_hatY (-η) μ _) (fun j => acomm_hatZ_hatZ_opp hM hη _ μ)
                                              -- 交換子の展開・反可換性・反交換子の値（<anticommutator_of_hat_Z_and_hat_Y>）
  beta_reduce at key
  rw [H1_eq_hat_sum hM, lie_smul_left_tensorPow, key]
  have hterm : ∀ j : Fin M,
      (expPhase M (((j : ℕ) : ℤ) + 1) *
        (2 * (M : ℂ) * deltaMod M (-(((j : ℕ) : ℤ) + 1) + μ) 0
          - 4 * expPhase M (-(((j : ℕ) : ℤ) + 1) + μ))) • hatY M (((j : ℕ) : ℤ) + 1)
      = (2 * (M : ℂ)) • (deltaMod M (μ - (((j : ℕ) : ℤ) + 1)) 0 •
          (expPhase M (((j : ℕ) : ℤ) + 1) • hatY M (((j : ℕ) : ℤ) + 1)))
        - (4 * expPhase M μ) • hatY M (((j : ℕ) : ℤ) + 1) := by
    intro j
    have hp : expPhase M (((j : ℕ) : ℤ) + 1) * expPhase M (-(((j : ℕ) : ℤ) + 1) + μ)
        = expPhase M μ := by
      rw [← expPhase_add]
      congr 1
      ring
    rw [show -(((j : ℕ) : ℤ) + 1) + μ = μ - (((j : ℕ) : ℤ) + 1) from by ring] at hp ⊢
    simp only [smul_smul]
    rw [← sub_smul]
    congr 1
    linear_combination (-4 : ℂ) * hp
  rw [Finset.sum_congr rfl fun j _ => hterm j, Finset.sum_sub_distrib, ← Finset.smul_sum,
    sum_deltaMod_select hM μ (fun k => expPhase M k • hatY M k) (congr_expPhase_smul_hatY hM),
    ← Finset.smul_sum, sum_hatY hM]
  simp only [smul_sub, smul_smul]
  congr 1
  · congr 1
    field_simp
  · congr 1
    field_simp

/-- **原文 (4) の形式化**: `[H_2, hat(Z)_μ^{(-)}] = -2 hat(Y)_μ`。 -/
theorem lie_H2_hatZMinus (hM : M ≠ 0) (μ : ℤ) :
    ⁅H2 M, hatZ M 1 μ⁆ = (-2 : ℂ) • hatY M μ := by
  have hMC : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM
  have key := lie_sum_mul_of_acomm_right_eq_zero_tensorPow (fun _ : Fin M => (1 : ℂ))
      (fun j : Fin M => hatZ M 1 (-(((j : ℕ) : ℤ) + 1)))
      (fun j : Fin M => hatY M (((j : ℕ) : ℤ) + 1))
      (hatZ M 1 μ) (fun j => 2 * (M : ℂ) * deltaMod M (-(((j : ℕ) : ℤ) + 1) + μ) 0)
      (fun j => by
        rw [acomm_comm, acomm_hatZ_hatZ_same hM (by norm_num) μ _, add_comm μ])
                                              -- 反交換子の引数の入れ替え（ノート (4)）と `[hat(Z)^{(-)}, hat(Z)^{(-)}]₊` の値と、δ の添字の和 `μ + (-j)` を `-j + μ` へ並べ直す ℤ の和の可換律
      (fun j => acomm_hatY_hatZ 1 _ μ)
                                              -- 交換子の展開・反可換性・反交換子の値（<anticommutator_of_hat_Z_and_hat_Y>）
  beta_reduce at key
  rw [H2_eq_hat_sum hM, lie_smul_left_tensorPow,
    Finset.sum_congr rfl fun j (_ : j ∈ Finset.univ) => (one_smul ℂ _).symm, key]
  have hterm : ∀ j : Fin M,
      ((1 : ℂ) * (2 * (M : ℂ) * deltaMod M (-(((j : ℕ) : ℤ) + 1) + μ) 0)) •
          hatY M (((j : ℕ) : ℤ) + 1)
      = (2 * (M : ℂ)) • (deltaMod M (μ - (((j : ℕ) : ℤ) + 1)) 0 •
          hatY M (((j : ℕ) : ℤ) + 1)) := by
    intro j
    rw [show -(((j : ℕ) : ℤ) + 1) + μ = μ - (((j : ℕ) : ℤ) + 1) from by ring]
    simp only [smul_smul]
    congr 1
    ring
  rw [Finset.sum_congr rfl fun j _ => hterm j, ← Finset.smul_sum,
    sum_deltaMod_select hM μ (fun k => hatY M k) (congr_hatY hM)]
  simp only [smul_smul, ← neg_smul]
  congr 1
  field_simp

/-- **原文 (6) の形式化**: `[H_2, hat(Y)_μ] = 2 hat(Z)_μ^{(-)}`。 -/
theorem lie_H2_hatY (hM : M ≠ 0) (μ : ℤ) :
    ⁅H2 M, hatY M μ⁆ = (2 : ℂ) • hatZ M 1 μ := by
  have hMC : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM
  have key := lie_sum_mul_of_acomm_left_eq_zero_tensorPow (fun _ : Fin M => (1 : ℂ))
      (fun j : Fin M => hatZ M 1 (-(((j : ℕ) : ℤ) + 1)))
      (fun j : Fin M => hatY M (((j : ℕ) : ℤ) + 1))
      (hatY M μ) (fun j => 2 * (M : ℂ) * deltaMod M ((((j : ℕ) : ℤ) + 1) + μ) 0)
      (fun j => acomm_hatY_hatZ 1 μ _) (fun j => acomm_hatY_hatY hM _ μ)
                                              -- 交換子の展開・反可換性・反交換子の値（<anticommutator_of_hat_Z_and_hat_Y>）
  beta_reduce at key
  rw [H2_eq_hat_sum hM, lie_smul_left_tensorPow,
    Finset.sum_congr rfl fun j (_ : j ∈ Finset.univ) => (one_smul ℂ _).symm, key]
  have hterm : ∀ j : Fin M,
      ((1 : ℂ) * (2 * (M : ℂ) * deltaMod M ((((j : ℕ) : ℤ) + 1) + μ) 0)) •
          hatZ M 1 (-(((j : ℕ) : ℤ) + 1))
      = (2 * (M : ℂ)) • (deltaMod M (-μ - (((j : ℕ) : ℤ) + 1)) 0 •
          hatZ M 1 (-(((j : ℕ) : ℤ) + 1))) := by
    intro j
    rw [show (((j : ℕ) : ℤ) + 1) + μ = -(-μ - (((j : ℕ) : ℤ) + 1)) from by ring, deltaMod_neg]
    simp only [smul_smul]
    congr 1
    ring
  rw [Finset.sum_congr rfl fun j _ => hterm j, ← Finset.smul_sum,
    sum_deltaMod_select hM (-μ) (fun k => hatZ M 1 (-k)) (congr_hatZ_neg hM 1), neg_neg]
  simp only [smul_smul]
  congr 1
  field_simp

/-- **原文 (5) の訂正版**: `[H_2, hat(Z)_μ^{(+)}] = -2 hat(Y)_μ + 4 e^{-iθ_μ} Y_1`。

原文は `-2 hat(Y)_μ + (1/M) ∑_j (-2 e^{-i(2π/M)(-j+μ)} hat(Y)_j)`（= `-2 hat(Y)_μ - 2 e^{-iθ_μ} Y_1`）
としているが、符号も係数も誤り（冒頭コメント参照）。 -/
theorem lie_H2_hatZPlus (hM : M ≠ 0) (μ : ℤ) :
    ⁅H2 M, hatZ M (-1) μ⁆
      = (-2 : ℂ) • hatY M μ + (4 * expPhase M μ) • Y (firstSite M hM) := by
  have hMC : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM
  have key := lie_sum_mul_of_acomm_right_eq_zero_tensorPow (fun _ : Fin M => (1 : ℂ))
      (fun j : Fin M => hatZ M 1 (-(((j : ℕ) : ℤ) + 1)))
      (fun j : Fin M => hatY M (((j : ℕ) : ℤ) + 1))
      (hatZ M (-1) μ) (fun j => 2 * (M : ℂ) * deltaMod M (-(((j : ℕ) : ℤ) + 1) + μ) 0 - 4 * expPhase M (-(((j : ℕ) : ℤ) + 1) + μ))
      (fun j => by
        have h := acomm_hatZ_hatZ_opp hM (η := -1) (by norm_num) μ (-(((j : ℕ) : ℤ) + 1))
        rw [neg_neg] at h
        rw [acomm_comm, h, add_comm μ])
                                              -- 反交換子の引数の入れ替え（ノート (4)）と `[hat(Z)^{(+)}, hat(Z)^{(-)}]₊` の値（`η = -1`、`ν = -j`。`-(-1) = 1` は ℂ の二重の符号反転）と、添字の和 `μ + (-j)` を `-j + μ` へ並べ直す ℤ の和の可換律
      (fun j => acomm_hatY_hatZ (-1) _ μ)
                                              -- 交換子の展開・反可換性・反交換子の値（<anticommutator_of_hat_Z_and_hat_Y>）
  beta_reduce at key
  rw [H2_eq_hat_sum hM, lie_smul_left_tensorPow,
    Finset.sum_congr rfl fun j (_ : j ∈ Finset.univ) => (one_smul ℂ _).symm, key]
  have hterm : ∀ j : Fin M,
      ((1 : ℂ) * (2 * (M : ℂ) * deltaMod M (-(((j : ℕ) : ℤ) + 1) + μ) 0
        - 4 * expPhase M (-(((j : ℕ) : ℤ) + 1) + μ))) • hatY M (((j : ℕ) : ℤ) + 1)
      = (2 * (M : ℂ)) • (deltaMod M (μ - (((j : ℕ) : ℤ) + 1)) 0 •
          hatY M (((j : ℕ) : ℤ) + 1))
        - (4 * expPhase M μ) •
            (expPhase M (-(((j : ℕ) : ℤ) + 1)) • hatY M (((j : ℕ) : ℤ) + 1)) := by
    intro j
    have hp : expPhase M (-(((j : ℕ) : ℤ) + 1) + μ)
        = expPhase M μ * expPhase M (-(((j : ℕ) : ℤ) + 1)) := by
      rw [← expPhase_add]
      congr 1
      ring
    rw [hp, show -(((j : ℕ) : ℤ) + 1) + μ = μ - (((j : ℕ) : ℤ) + 1) from by ring]
    simp only [smul_smul]
    rw [← sub_smul]
    congr 1
    ring
  rw [Finset.sum_congr rfl fun j _ => hterm j, Finset.sum_sub_distrib, ← Finset.smul_sum,
    sum_deltaMod_select hM μ (fun k => hatY M k) (congr_hatY hM), ← Finset.smul_sum,
    sum_expPhase_neg_smul_hatY hM]
  rw [neg_sub, smul_sub]
  simp only [smul_smul]
  rw [sub_eq_add_neg, ← neg_smul, add_comm]
  congr 1
  · congr 1
    field_simp
  · congr 1
    field_simp

/-! ## 原文 (2), (5) が偽であることの証明

`Y_m` は `Y_m^2 = I` を満たすので `0` でない。したがって原文の主張との差
（`4 e^{-iθ_μ} Y_M`、`6 e^{-iθ_μ} Y_1`）は `0` にならない。 -/

/-- `Y_m ≠ 0`（`Y_m^2 = I`（`Ising2D.Y_mul_self`）より）。 -/
theorem Y_ne_zero (m : Fin M) : Y m ≠ (0 : TensorPow M) := by
  intro h
  have h1 := Y_mul_self m
  rw [h, zero_mul] at h1
  exact zero_ne_one h1

/-- **原文 (2) は偽**: `[H_1^{(±)}, hat(Z)_μ^{(∓)}] ≠ 2 e^{-iθ_μ} hat(Y)_μ`。 -/
theorem lie_H1_hatZ_opp_ne_orig (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (μ : ℤ) :
    ⁅H1 M η, hatZ M (-η) μ⁆ ≠ (2 * expPhase M μ) • hatY M μ := by
  rw [lie_H1_hatZ_opp hM hη μ]
  intro h
  have hz : (4 * expPhase M μ) • Y (lastSite M hM) = 0 := sub_eq_self.1 h
  rcases smul_eq_zero.1 hz with hc | hy
  · exact (mul_ne_zero (by norm_num) (expPhase_ne_zero M μ)) hc
  · exact Y_ne_zero _ hy

/-- **原文 (5) は偽**:
`[H_2, hat(Z)_μ^{(+)}] ≠ -2 hat(Y)_μ + (1/M) ∑_j (-2 e^{-i(2π/M)(-j+μ)}) hat(Y)_j`。

右辺は原文の式そのもの。左辺との差は `6 e^{-iθ_μ} Y_1 ≠ 0`。 -/
theorem lie_H2_hatZPlus_ne_orig (hM : M ≠ 0) (μ : ℤ) :
    ⁅H2 M, hatZ M (-1) μ⁆
      ≠ (-2 : ℂ) • hatY M μ
        + ((M : ℂ))⁻¹ • ∑ j : Fin M,
            (-2 * expPhase M (-(((j : ℕ) : ℤ) + 1) + μ)) • hatY M (((j : ℕ) : ℤ) + 1) := by
  have hMC : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM
  have horig : ((M : ℂ))⁻¹ • ∑ j : Fin M,
      (-2 * expPhase M (-(((j : ℕ) : ℤ) + 1) + μ)) • hatY M (((j : ℕ) : ℤ) + 1)
      = (-2 * expPhase M μ) • Y (firstSite M hM) := by
    have hterm : ∀ j : Fin M,
        (-2 * expPhase M (-(((j : ℕ) : ℤ) + 1) + μ)) • hatY M (((j : ℕ) : ℤ) + 1)
        = (-2 * expPhase M μ) •
            (expPhase M (-(((j : ℕ) : ℤ) + 1)) • hatY M (((j : ℕ) : ℤ) + 1)) := by
      intro j
      have hp : expPhase M (-(((j : ℕ) : ℤ) + 1) + μ)
          = expPhase M μ * expPhase M (-(((j : ℕ) : ℤ) + 1)) := by
        rw [← expPhase_add]
        congr 1
        ring
      rw [smul_smul]
      congr 1
      rw [hp]
      ring
    rw [Finset.sum_congr rfl fun j _ => hterm j, ← Finset.smul_sum,
      sum_expPhase_neg_smul_hatY hM]
    simp only [smul_smul]
    congr 1
    field_simp
  rw [horig, lie_H2_hatZPlus hM μ]
  intro h
  have hz : (4 * expPhase M μ) • Y (firstSite M hM)
      = (-2 * expPhase M μ) • Y (firstSite M hM) := add_left_cancel h
  have hdiff : ((4 * expPhase M μ) - (-2 * expPhase M μ)) • Y (firstSite M hM) = 0 := by
    rw [sub_smul, hz, sub_self]
  rcases smul_eq_zero.1 hdiff with hc | hy
  · have : (6 : ℂ) * expPhase M μ = 0 := by linear_combination hc
    exact (mul_ne_zero (by norm_num) (expPhase_ne_zero M μ)) this
  · exact Y_ne_zero _ hy

/-! ## 原文の `(±)` 記法での言い換え -/

/-- (1) を `hat(Z)^{(+)}`（`η = -1`）で述べた形。 -/
theorem lie_H1Plus_hatZPlus (hM : M ≠ 0) (μ : ℤ) :
    ⁅H1 M (-1), hatZPlus M μ⁆ = (2 * expPhase M μ) • hatY M μ :=
  lie_H1_hatZ_same hM (by norm_num) μ

/-- (1) を `hat(Z)^{(-)}`（`η = 1`）で述べた形。 -/
theorem lie_H1Minus_hatZMinus (hM : M ≠ 0) (μ : ℤ) :
    ⁅H1 M 1, hatZMinus M μ⁆ = (2 * expPhase M μ) • hatY M μ :=
  lie_H1_hatZ_same hM (by norm_num) μ

/-- (3) を `hat(Z)^{(+)}` で述べた形。 -/
theorem lie_H1Plus_hatY (hM : M ≠ 0) (μ : ℤ) :
    ⁅H1 M (-1), hatY M μ⁆ = (-2 * expPhase M (-μ)) • hatZPlus M μ :=
  lie_H1_hatY hM (by norm_num) μ

/-- (3) を `hat(Z)^{(-)}` で述べた形。 -/
theorem lie_H1Minus_hatY (hM : M ≠ 0) (μ : ℤ) :
    ⁅H1 M 1, hatY M μ⁆ = (-2 * expPhase M (-μ)) • hatZMinus M μ :=
  lie_H1_hatY hM (by norm_num) μ

/-- (4) を `hat(Z)^{(-)}` の記法で述べた形。 -/
theorem lie_H2_hatZMinus' (hM : M ≠ 0) (μ : ℤ) :
    ⁅H2 M, hatZMinus M μ⁆ = (-2 : ℂ) • hatY M μ :=
  lie_H2_hatZMinus hM μ

/-- (6) を `hat(Z)^{(-)}` の記法で述べた形。 -/
theorem lie_H2_hatY' (hM : M ≠ 0) (μ : ℤ) :
    ⁅H2 M, hatY M μ⁆ = (2 : ℂ) • hatZMinus M μ :=
  lie_H2_hatY hM μ

/-- (5) の訂正版を `hat(Z)^{(+)}` の記法で述べた形。 -/
theorem lie_H2_hatZPlus' (hM : M ≠ 0) (μ : ℤ) :
    ⁅H2 M, hatZPlus M μ⁆
      = (-2 : ℂ) • hatY M μ + (4 * expPhase M μ) • Y (firstSite M hM) :=
  lie_H2_hatZPlus hM μ

end Ising2D
