/-
# `H_1^{(±)}, H_2` と `hat(Z)_μ^{(±)}, hat(Y)_μ` の交換関係（導出: 具体版は必要十分版の特殊化である）

具体版 `Ising2D/RoutesNotAdopted/IntegerMomentum/ClaimCommutatorHAndHatZHatY.lean`（参照用ノート
`structured-latex/notes/integer_momentum_route_not_adopted.ts` の `commutator_of_H_and_Z_Y` の形式化の記録）の 6 本が、
必要十分版 `Ising2D/NecSuf/CommutatorClifford.lean`（任意の環と、反交換子がスカラー倍の単位元になる 3 族だけを仮定する）の
`Ising2D.NecSuf.CliffordTriple.lie_sum_*` の特殊化として得られることを述べる。
具体版の証明はノートの人手の鎖をたどり、本ファイルを使わない。
-/
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimCommutatorHAndHatZHatY
import Ising2D.NecSuf.CommutatorClifford

namespace Ising2D

variable {M : ℕ}

/-! ## 必要十分版への橋渡し: `hat(Z)^{(±)}, hat(Y)` は Clifford 型の 3 族をなす -/

/-- `hat(Z)^{(η)}`, `hat(Z)^{(-η)}`, `hat(Y)` を必要十分版
`Ising2D.NecSuf.CliffordTriple` の 3 族として与える
（反交換関係は `<anticommutator_of_hat_Z_and_hat_Y>` の 4 式）。 -/
noncomputable def hatCliffordTriple (M : ℕ) (hM : M ≠ 0) (η : ℂ) (hη : η * η = 1) :
    NecSuf.CliffordTriple ℂ (TensorPow M) ℤ where
  z := fun μ => hatZ M η μ
  z' := fun μ => hatZ M (-η) μ
  y := fun μ => hatY M μ
  Dz := fun μ ν => 2 * (M : ℂ) * deltaMod M (μ + ν) 0
  Dz' := fun μ ν => 2 * (M : ℂ) * deltaMod M (μ + ν) 0 - 4 * expPhase M (μ + ν)
  Dy := fun μ ν => 2 * (M : ℂ) * deltaMod M (μ + ν) 0
  acomm_z_z := fun a b => acomm_hatZ_hatZ_same hM hη a b
  acomm_z_z' := fun a b => acomm_hatZ_hatZ_opp hM hη a b
  acomm_z_y := fun a b => acomm_hatZ_hatY η a b
  acomm_z'_y := fun a b => acomm_hatZ_hatY (-η) a b
  acomm_y_y := fun a b => acomm_hatY_hatY hM a b

@[simp] theorem hatCliffordTriple_z (hM : M ≠ 0) (η : ℂ) (hη : η * η = 1) :
    (hatCliffordTriple M hM η hη).z = fun μ => hatZ M η μ := rfl

@[simp] theorem hatCliffordTriple_z' (hM : M ≠ 0) (η : ℂ) (hη : η * η = 1) :
    (hatCliffordTriple M hM η hη).z' = fun μ => hatZ M (-η) μ := rfl

@[simp] theorem hatCliffordTriple_y (hM : M ≠ 0) (η : ℂ) (hη : η * η = 1) :
    (hatCliffordTriple M hM η hη).y = fun μ => hatY M μ := rfl

@[simp] theorem hatCliffordTriple_Dz (hM : M ≠ 0) (η : ℂ) (hη : η * η = 1) :
    (hatCliffordTriple M hM η hη).Dz
      = fun μ ν => 2 * (M : ℂ) * deltaMod M (μ + ν) 0 := rfl

@[simp] theorem hatCliffordTriple_Dz' (hM : M ≠ 0) (η : ℂ) (hη : η * η = 1) :
    (hatCliffordTriple M hM η hη).Dz'
      = fun μ ν => 2 * (M : ℂ) * deltaMod M (μ + ν) 0 - 4 * expPhase M (μ + ν) := rfl

@[simp] theorem hatCliffordTriple_Dy (hM : M ≠ 0) (η : ℂ) (hη : η * η = 1) :
    (hatCliffordTriple M hM η hη).Dy
      = fun μ ν => 2 * (M : ℂ) * deltaMod M (μ + ν) 0 := rfl

/-! ## 原文 (1)〜(6) を必要十分版の特殊化として得る -/

/-- 原文 (1) を必要十分版 `NecSuf.CliffordTriple` の特殊化として得る: `[H_1^{(±)}, hat(Z)_μ^{(±)}] = 2 e^{-iθ_μ} hat(Y)_μ`。 -/
theorem lie_H1_hatZ_same_of_necSuf (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (μ : ℤ) :
    ⁅H1 M η, hatZ M η μ⁆ = (2 * expPhase M μ) • hatY M μ := by
  have hMC : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM
  have key := (hatCliffordTriple M hM η hη).lie_sum_yz_z
      (fun j : Fin M => expPhase M (((j : ℕ) : ℤ) + 1))
      (fun j : Fin M => ((j : ℕ) : ℤ) + 1)
      (fun j : Fin M => -(((j : ℕ) : ℤ) + 1)) μ
  simp only [hatCliffordTriple_z, hatCliffordTriple_y, hatCliffordTriple_Dz] at key
  rw [H1_eq_hat_sum hM, NecSuf.lie_smul_left, key]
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

/-- 原文 (3) を必要十分版 `NecSuf.CliffordTriple` の特殊化として得る: `[H_1^{(±)}, hat(Y)_μ] = -2 e^{iθ_μ} hat(Z)_μ^{(±)}`
（`e^{iθ_μ} = expPhase M (-μ)`）。 -/
theorem lie_H1_hatY_of_necSuf (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (μ : ℤ) :
    ⁅H1 M η, hatY M μ⁆ = (-2 * expPhase M (-μ)) • hatZ M η μ := by
  have hMC : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM
  have key := (hatCliffordTriple M hM η hη).lie_sum_yz_y
      (fun j : Fin M => expPhase M (((j : ℕ) : ℤ) + 1))
      (fun j : Fin M => ((j : ℕ) : ℤ) + 1)
      (fun j : Fin M => -(((j : ℕ) : ℤ) + 1)) μ
  simp only [hatCliffordTriple_z, hatCliffordTriple_y, hatCliffordTriple_Dy] at key
  rw [H1_eq_hat_sum hM, NecSuf.lie_smul_left, key]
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

/-- 原文 (2) の訂正版を必要十分版 `NecSuf.CliffordTriple` の特殊化として得る: `[H_1^{(±)}, hat(Z)_μ^{(∓)}] = 2 e^{-iθ_μ} hat(Y)_μ - 4 e^{-iθ_μ} Y_M`。

原文は右辺第 2 項を `0` と置いているが、消えない（冒頭コメント参照）。 -/
theorem lie_H1_hatZ_opp_of_necSuf (hM : M ≠ 0) {η : ℂ} (hη : η * η = 1) (μ : ℤ) :
    ⁅H1 M η, hatZ M (-η) μ⁆
      = (2 * expPhase M μ) • hatY M μ - (4 * expPhase M μ) • Y (lastSite M hM) := by
  have hMC : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM
  have key := (hatCliffordTriple M hM η hη).lie_sum_yz_z'
      (fun j : Fin M => expPhase M (((j : ℕ) : ℤ) + 1))
      (fun j : Fin M => ((j : ℕ) : ℤ) + 1)
      (fun j : Fin M => -(((j : ℕ) : ℤ) + 1)) μ
  simp only [hatCliffordTriple_z, hatCliffordTriple_z', hatCliffordTriple_y,
    hatCliffordTriple_Dz'] at key
  rw [H1_eq_hat_sum hM, NecSuf.lie_smul_left, key]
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

/-- 原文 (4) を必要十分版 `NecSuf.CliffordTriple` の特殊化として得る: `[H_2, hat(Z)_μ^{(-)}] = -2 hat(Y)_μ`。 -/
theorem lie_H2_hatZMinus_of_necSuf (hM : M ≠ 0) (μ : ℤ) :
    ⁅H2 M, hatZ M 1 μ⁆ = (-2 : ℂ) • hatY M μ := by
  have hMC : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM
  have key := (hatCliffordTriple M hM 1 (by norm_num)).lie_sum_zy_z
      (fun _ : Fin M => (1 : ℂ))
      (fun j : Fin M => ((j : ℕ) : ℤ) + 1)
      (fun j : Fin M => -(((j : ℕ) : ℤ) + 1)) μ
  simp only [hatCliffordTriple_z, hatCliffordTriple_y, hatCliffordTriple_Dz] at key
  rw [H2_eq_hat_sum hM, NecSuf.lie_smul_left,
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

/-- 原文 (6) を必要十分版 `NecSuf.CliffordTriple` の特殊化として得る: `[H_2, hat(Y)_μ] = 2 hat(Z)_μ^{(-)}`。 -/
theorem lie_H2_hatY_of_necSuf (hM : M ≠ 0) (μ : ℤ) :
    ⁅H2 M, hatY M μ⁆ = (2 : ℂ) • hatZ M 1 μ := by
  have hMC : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM
  have key := (hatCliffordTriple M hM 1 (by norm_num)).lie_sum_zy_y
      (fun _ : Fin M => (1 : ℂ))
      (fun j : Fin M => ((j : ℕ) : ℤ) + 1)
      (fun j : Fin M => -(((j : ℕ) : ℤ) + 1)) μ
  simp only [hatCliffordTriple_z, hatCliffordTriple_y, hatCliffordTriple_Dy] at key
  rw [H2_eq_hat_sum hM, NecSuf.lie_smul_left,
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

/-- 原文 (5) の訂正版を必要十分版 `NecSuf.CliffordTriple` の特殊化として得る: `[H_2, hat(Z)_μ^{(+)}] = -2 hat(Y)_μ + 4 e^{-iθ_μ} Y_1`。

原文は `-2 hat(Y)_μ + (1/M) ∑_j (-2 e^{-i(2π/M)(-j+μ)} hat(Y)_j)`（= `-2 hat(Y)_μ - 2 e^{-iθ_μ} Y_1`）
としているが、符号も係数も誤り（冒頭コメント参照）。 -/
theorem lie_H2_hatZPlus_of_necSuf (hM : M ≠ 0) (μ : ℤ) :
    ⁅H2 M, hatZ M (-1) μ⁆
      = (-2 : ℂ) • hatY M μ + (4 * expPhase M μ) • Y (firstSite M hM) := by
  have hMC : (M : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hM
  have key := (hatCliffordTriple M hM 1 (by norm_num)).lie_sum_zy_z'
      (fun _ : Fin M => (1 : ℂ))
      (fun j : Fin M => ((j : ℕ) : ℤ) + 1)
      (fun j : Fin M => -(((j : ℕ) : ℤ) + 1)) μ
  simp only [hatCliffordTriple_z, hatCliffordTriple_z', hatCliffordTriple_y,
    hatCliffordTriple_Dz'] at key
  rw [H2_eq_hat_sum hM, NecSuf.lie_smul_left,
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

end Ising2D
