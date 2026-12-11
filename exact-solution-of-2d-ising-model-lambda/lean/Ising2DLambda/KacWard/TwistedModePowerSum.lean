/-
「ねじれた横・縦モードの冪和」（`claim_twisted_mode_power_sum`）の具体版。

本文の段とこのファイルの対応（横方向。縦方向は `𝒲_b`、`η_b`、`claim_vertical_twisted_modes_coset` で同じ）:
- `a = 0`: `𝒰_a = μ_L` で、`ξ_a ∈ μ_L` による乗法は `μ_L` の全単射である。Lean は `ξ^L = σ`（`σ ≠ 0`）を満たす
  `ξ` を掛ける全単射 `twistedModeRootEquiv` を `σ = 1` で使う（`twistedModes_powerSum_of_coset` の `false` の枝）。
- `a = 1`: `claim_horizontal_twisted_modes_coset`（`horizontalTwistedModes_eq_coset`）により `𝒰_a = ξ_a μ_L` であり、
  `ξ_a ≠ 0` なので乗法は像への全単射である（同じ補題の `true` の枝。剰余類の表示は仮定 `hcoset` で受け取る）。
- 冪和の三行: `Σ_{z∈𝒰_a} z^k = Σ_{y∈μ_L} (ξ_a y)^k`（再添字付け）`= ξ_a^k Σ_{y∈μ_L} y^k`（冪法則と有限和の分配律）
  `= ξ_a^k·(L∣k なら L、そうでなければ 0)`（`claim_root_of_unity_power_sum_value` の `powerSumValue`、`n = L`、`m = k`）。
  Lean は二行目を `mul_pow` と `Finset.mul_sum` の二つの段に分ける。
- 横方向の主張は `horizontalTwistedModes_powerSum`、縦方向の主張は `verticalTwistedModes_powerSum`。
  本文が固定する `ξ_a`、`η_b` は仮定 `hξ` で受け取る（存在は本文の主張文が `claim_antiperiodic_mode_exists` で述べる）。

`twistedMode_coordinateKernel` はこの主張の具体版ではなく、`claim_twisted_fourier_right_inverse` の証明の段
`z^{j_e}(z^{-1})^{j_f} = σ_a^{-1} z^k`（`k = j_e + L − j_f`）、`L ∣ k ⟺ j_e = j_f`、
`Σ_{z∈𝒰_a} z^{j_e}(z^{-1})^{j_f} = σ_a^{-1} Σ_{z∈𝒰_a} z^k = σ_a^{-1} ξ_a^k·(L または 0) = L·[j_e = j_f]` を、
冪和を仮定 `hsum` で受け取って示す（右逆の具体版が横・縦の二回呼ぶ）。

住処は Qbar。実数体・複素数体は使わない。
-/
import Ising2DLambda.AlgebraicEigenvalue.RootOfUnityPowerSumValue
import Ising2DLambda.KacWard.HorizontalTwistedModesCoset
import Ising2DLambda.KacWard.VerticalTwistedModesCoset
import Mathlib

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue
open BigOperators

/-- ねじれたモード集合を、一の冪根への非零スカラーの乗法で添字付けする。 -/
noncomputable def twistedModeRootEquiv {L : ℕ} {σ ξ : Qbar}
    (hL : 1 ≤ L) (hσ : σ ≠ 0) (hξ : ξ ^ L = σ) :
    RootOfUnity L ≃ {z : Qbar // z ^ L = σ} := by
  have hξne : ξ ≠ 0 := by
    intro hzero
    apply hσ
    rw [← hξ, hzero]
    simp [Nat.ne_of_gt hL]
  exact {
    toFun := fun y => ⟨ξ * y.1, by
      rw [mul_pow, hξ, y.property, mul_one]⟩
    invFun := fun z => ⟨ξ⁻¹ * z.1, by
      change (ξ⁻¹ * z.1) ^ L = 1
      rw [mul_pow, inv_pow, hξ, z.property]
      simp [hσ]⟩
    left_inv := by
      intro y
      apply Subtype.ext
      change ξ⁻¹ * (ξ * y.1) = y.1
      simp [hξne]
    right_inv := by
      intro z
      apply Subtype.ext
      change ξ * (ξ⁻¹ * z.1) = z.1
      simp [hξne]
  }

/-- 横・縦のねじれたモードに共通する冪和。σ は各方向の境界符号である。 -/
theorem twistedMode_powerSum {L : ℕ} (hL : 1 ≤ L)
    [Fintype (RootOfUnity L)] {σ ξ : Qbar} (hσ : σ ≠ 0)
    (hξ : ξ ^ L = σ) (k : ℕ) :
    (letI : Fintype {z : Qbar // z ^ L = σ} :=
      Fintype.ofEquiv (RootOfUnity L) (twistedModeRootEquiv hL hσ hξ)
     ∑ z : {z : Qbar // z ^ L = σ}, z.1 ^ k) =
      ξ ^ k * (if L ∣ k then algebraMap ℚ Qbar (L : ℚ) else 0) := by
  classical
  let e := twistedModeRootEquiv hL hσ hξ
  letI : Fintype {z : Qbar // z ^ L = σ} := Fintype.ofEquiv (RootOfUnity L) e
  change (∑ z : {z : Qbar // z ^ L = σ}, z.1 ^ k) = _
  calc
    (∑ z : {z : Qbar // z ^ L = σ}, z.1 ^ k)
        = ∑ y : RootOfUnity L, (ξ * y.1) ^ k := by
          exact (Fintype.sum_equiv e _ _ (fun _ => rfl)).symm
    _ = ∑ y : RootOfUnity L, ξ ^ k * y.1 ^ k := by
      apply Finset.sum_congr rfl
      intro y _
      rw [mul_pow]
    _ = ξ ^ k * (∑ y : RootOfUnity L, y.1 ^ k) := by rw [Finset.mul_sum]
    _ = ξ ^ k * (if L ∣ k then algebraMap ℚ Qbar (L : ℚ) else 0) := by
      change ξ ^ k * powerSum L k = _
      rw [powerSumValue hL k]
      rfl

/-- 本文の冪和の証明の一方向分。境界符号が 1 なら冪根集合の上の乗法の全単射で、
-1 なら剰余類の表示 `hcoset` と乗法の単射で再添字付けする。 -/
theorem twistedModes_powerSum_of_coset {L : ℕ} (hL : 1 ≤ L)
    [Fintype (RootOfUnity L)] (U : Set Qbar) [Fintype U] (b : Bool) {ξ : Qbar}
    (hmem : ∀ z : Qbar, z ∈ U ↔ z ^ L = if b then -1 else 1)
    (hcoset : b = true → U = (fun y : Qbar => ξ * y) '' RootOfUnity L)
    (hξ : ξ ^ L = if b then -1 else 1) (k : ℕ) :
    (∑ z : U, z.1 ^ k) =
      ξ ^ k * (if L ∣ k then algebraMap ℚ Qbar (L : ℚ) else 0) := by
  classical
  cases b with
  | false =>
    have hξ1 : ξ ^ L = 1 := by simpa using hξ
    let e : U ≃ {z : Qbar // z ^ L = 1} :=
      Equiv.subtypeEquivRight (fun z => by simpa using hmem z)
    letI : Fintype {z : Qbar // z ^ L = 1} :=
      Fintype.ofEquiv (RootOfUnity L) (twistedModeRootEquiv hL one_ne_zero hξ1)
    calc
      (∑ z : U, z.1 ^ k) = ∑ z : {z : Qbar // z ^ L = 1}, z.1 ^ k :=
        Fintype.sum_equiv e _ _ (fun _ => rfl)
      _ = ξ ^ k * (if L ∣ k then algebraMap ℚ Qbar (L : ℚ) else 0) :=
        twistedMode_powerSum hL one_ne_zero hξ1 k
  | true =>
    have hξm : ξ ^ L = -1 := by simpa using hξ
    have hξne : ξ ≠ 0 := by
      intro hzero
      rw [hzero, zero_pow (Nat.ne_of_gt hL)] at hξm
      norm_num at hξm
    have hinj : Function.Injective (fun y : Qbar => ξ * y) :=
      fun y y' h => mul_left_cancel₀ hξne h
    let e : RootOfUnity L ≃ U :=
      (Equiv.Set.image (fun y : Qbar => ξ * y) (RootOfUnity L) hinj).trans
        (Equiv.setCongr (hcoset rfl).symm)
    calc
      (∑ z : U, z.1 ^ k) = ∑ y : RootOfUnity L, (ξ * y.1) ^ k :=
        (Fintype.sum_equiv e _ _ (fun _ => rfl)).symm
      _ = ∑ y : RootOfUnity L, ξ ^ k * y.1 ^ k := by
        apply Finset.sum_congr rfl
        intro y _
        rw [mul_pow]
      _ = ξ ^ k * (∑ y : RootOfUnity L, y.1 ^ k) := by rw [Finset.mul_sum]
      _ = ξ ^ k * (if L ∣ k then algebraMap ℚ Qbar (L : ℚ) else 0) := by
        change ξ ^ k * powerSum L k = _
        rw [powerSumValue hL k]
        rfl

/-- `claim_twisted_mode_power_sum` の横方向。`ξ` は本文の `ξ_a` である。 -/
theorem horizontalTwistedModes_powerSum {L : ℕ} (hL : 1 ≤ L)
    [Fintype (RootOfUnity L)] (s : SpinStructure)
    [Fintype (horizontalTwistedModes L s)] {ξ : Qbar}
    (hξ : ξ ^ L = if s.1 then -1 else 1) (k : ℕ) :
    (∑ z : horizontalTwistedModes L s, z.1 ^ k) =
      ξ ^ k * (if L ∣ k then algebraMap ℚ Qbar (L : ℚ) else 0) := by
  refine twistedModes_powerSum_of_coset hL (horizontalTwistedModes L s) s.1
    (fun z => Iff.rfl) (fun hs => ?_) hξ k
  have hset : horizontalTwistedModes L s = horizontalTwistedModes L (true, false) := by
    ext z
    simp [horizontalTwistedModes, hs]
  rw [hset]
  exact (horizontalTwistedModes_eq_coset L ξ (by simpa [hs] using hξ)).2

/-- `claim_twisted_mode_power_sum` の縦方向。`ξ` は本文の `η_b` である。 -/
theorem verticalTwistedModes_powerSum {L : ℕ} (hL : 1 ≤ L)
    [Fintype (RootOfUnity L)] (s : SpinStructure)
    [Fintype (verticalTwistedModes L s)] {ξ : Qbar}
    (hξ : ξ ^ L = if s.2 then -1 else 1) (k : ℕ) :
    (∑ z : verticalTwistedModes L s, z.1 ^ k) =
      ξ ^ k * (if L ∣ k then algebraMap ℚ Qbar (L : ℚ) else 0) := by
  refine twistedModes_powerSum_of_coset hL (verticalTwistedModes L s) s.2
    (fun z => Iff.rfl) (fun hs => ?_) hξ k
  have hset : verticalTwistedModes L s = verticalTwistedModes L (false, true) := by
    ext z
    simp [verticalTwistedModes, hs]
  rw [hset]
  exact (verticalTwistedModes_eq_coset L ξ (by simpa [hs] using hξ)).2

/-- `claim_twisted_fourier_right_inverse` の証明の段。ねじれたモード集合 `U` の冪和 `hsum` から、
座標の単項式の対の和 `Σ_{z∈U} z^i (z^{-1})^j = L·[i = j]`（`i, j < L`）を求める。 -/
theorem twistedMode_coordinateKernel {L : ℕ} (hL : 1 ≤ L)
    (U : Set Qbar) [Fintype U] {σ ξ : Qbar} (hσ : σ ≠ 0)
    (hmem : ∀ z : U, z.1 ^ L = σ) (hξ : ξ ^ L = σ)
    (hsum : ∀ k : ℕ, (∑ z : U, z.1 ^ k) =
      ξ ^ k * (if L ∣ k then algebraMap ℚ Qbar (L : ℚ) else 0))
    (i j : ℕ) (hi : i < L) (hj : j < L) :
    (∑ z : U, z.1 ^ i * (z.1⁻¹) ^ j) =
      if i = j then (L : Qbar) else 0 := by
  classical
  let k := i + L - j
  have hjle : j ≤ i + L := by omega
  have hkadd : k + j = i + L := Nat.sub_add_cancel hjle
  have hterm (z : U) :
      z.1 ^ i * (z.1⁻¹) ^ j = σ⁻¹ * z.1 ^ k := by
    have hz0 : z.1 ≠ 0 := by
      intro hzero
      apply hσ
      rw [← hmem z, hzero]
      simp [Nat.ne_of_gt hL]
    apply (mul_right_cancel₀ (pow_ne_zero j hz0))
    have hright : (σ⁻¹ * z.1 ^ k) * z.1 ^ j = z.1 ^ i := by
      calc
        (σ⁻¹ * z.1 ^ k) * z.1 ^ j = σ⁻¹ * z.1 ^ (k + j) := by
          rw [mul_assoc, pow_add]
        _ = σ⁻¹ * z.1 ^ (i + L) := by rw [hkadd]
        _ = σ⁻¹ * (z.1 ^ i * σ) := by rw [pow_add, hmem z]
        _ = z.1 ^ i := by field_simp
    calc
      (z.1 ^ i * (z.1⁻¹) ^ j) * z.1 ^ j = z.1 ^ i := by
        rw [inv_pow]
        simp [hz0]
      _ = (σ⁻¹ * z.1 ^ k) * z.1 ^ j := hright.symm
  have hdiv : L ∣ k ↔ i = j := by
    constructor
    · intro hd
      have hkpos : 0 < k := by dsimp [k]; omega
      have hklt : k < 2 * L := by dsimp [k]; omega
      have hk_eq : k = L := by
        by_contra hne
        rcases lt_or_gt_of_ne hne with hsmall | hlarge
        · exact (Nat.not_dvd_of_pos_of_lt hkpos hsmall) hd
        · have hdsub : L ∣ k - L := (Nat.dvd_sub_self_right).2 (Or.inl hd)
          exact (Nat.not_dvd_of_pos_of_lt (by omega) (by omega)) hdsub
      omega
    · intro heq
      subst j
      have hk_eq : k = L := by omega
      rw [hk_eq]
  calc
    (∑ z : U, z.1 ^ i * (z.1⁻¹) ^ j)
        = ∑ z : U, σ⁻¹ * z.1 ^ k := by
          apply Finset.sum_congr rfl
          intro z _
          exact hterm z
    _ = σ⁻¹ * (∑ z : U, z.1 ^ k) := by
      rw [Finset.mul_sum]
    _ = σ⁻¹ * (ξ ^ k * (if L ∣ k then algebraMap ℚ Qbar (L : ℚ) else 0)) := by
      rw [hsum k]
    _ = if i = j then (L : Qbar) else 0 := by
      simp only [hdiv]
      by_cases heq : i = j
      · subst j
        have hk_eq : k = L := by omega
        simp [hk_eq, hξ, hσ]
      · simp [heq]

end Ising2DLambda.KacWard
