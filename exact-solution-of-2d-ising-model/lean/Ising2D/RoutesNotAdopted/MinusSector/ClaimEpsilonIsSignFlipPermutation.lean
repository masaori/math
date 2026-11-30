/-
# `ε` は不動点をもたない対合の置換行列（具体版。形式化の記録）

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/minus_sector_not_adopted.ts` へ
退避した次のものである（`(−)` セクターを本文から外したため。もとは最大固有値の所在を述べる章にあった）。

* もと `sector_001_claim_epsilon_is_permutation`（ラベル `epsilon_is_sign_flip_permutation`）

本ファイルはその形式化の記録として残し、ビルドは通し続ける。

本文の主張も使う部分（`π`（`flipConf`）、実行列 `epsilonR`、`ε` の成分表示 `epsilon_apply`、
`epsilon_eq_ofReal_epsilonR`、`epsilonR_isSymm`、`epsilonR_mul_self`、`epsilonR_mulVec_apply`）は
`Ising2D/ThermodynamicLimit/ColumnLimitAndClosedForm/ClaimEpsilonIsRealSymmetric.lean` へ移した。本ファイルに残したのは
「`π` は不動点をもたない」と奇セクターの単位ベクトル `x_0` など、`(−)` セクターにだけ効く部分である。

必要十分版は `Ising2D/NecSuf/PermSector.lean`（同じラベル）。本ファイルはそれを import しない。
(1) の成分の `0/1` と行の和は、実行列 `epsilonR` の成分表示 `epsilonR_apply` から直接示す。
`𝓡_- ≠ ∅` は (4) の `x_0`（`oddUnit`）から、`𝓡_+ ≠ ∅` はノート `c_minus_le_c_plus` Step 1 の
`v := e_1 + e_{π(1)}` を正規化した `y_0 := v/‖v‖` から、`epsilonR` の上で直接示す。

## 人手証明との対応

| 人手証明 | 本ファイル |
| --- | --- |
| `π(k) =`（スピン配置 `-s_k` の番号） | `Ising2D.flipConf`（`Conf M = Fin M → Fin 2` の全成分反転） |
| (1) `ε e_k = e_{π(k)}`、成分は `0/1` | `epsilon_apply` / `epsilon_mulVec_basisVec` / `epsilonR_entry_zero_or_one` |
| (2) `π∘π = id`、`π(k) ≠ k` | `flipConf_involutive` / `flipConf_ne_self` |
| (3) `(εx)_k = x_{π(k)}` | `epsilonR_mulVec_apply` |
| (4) `x_0 = (1/√2)(e_1 - e_{π(1)}) ∈ 𝓕^{(-)}∩ℝ^{2^M}`、`‖x_0‖ = 1` | `oddUnit` / `epsilonR_mulVec_oddUnit` / `vecNormSq_oddUnit` |
| `c_minus_le_c_plus` Step 1 の `𝓡_- ≠ ∅`（(4) の `x_0`） | `sectorSet_neg_nonempty_epsilonR` |
| `c_minus_le_c_plus` Step 1 の `𝓡_+ ≠ ∅`（`v := e_1 + e_{π(1)}`、`v ≠ 0`、`εv = v`、`y_0 := v/‖v‖`） | `evenVec` / `epsilonR_mulVec_evenVec` / `evenVec_ne_zero` / `sectorSet_pos_nonempty_epsilonR` |

## 実行列としての `ε`（`epsilonR`）を別に置く理由

章 011 の Rayleigh 商・セクター分解（`Ising2D.rayleighSup` / `sectorRayleighSup`）は
**実行列 `Matrix n n ℝ` と実ベクトル `n → ℝ`** の上で述べられている
（人手証明 `def_rayleigh_sup` が実ベクトルで上限を取っているため）。
一方、章 004 で定義した `Ising2D.epsilon M` は複素行列 `TensorPow M` の元である。
そこで本ファイルでは実行列版 `Ising2D.epsilonR M` を置き、
**両者の成分が一致すること**（`epsilon_eq_ofReal_epsilonR`）を証明して橋渡しする。
`ε` の成分が `0` と `1` しかない（人手証明 (1)）ので、この橋渡しは値の落ちない同一視である。
-/
import Ising2D.RoutesNotAdopted.MinusSector.ClaimRayleighSupSectorDecomposition
import Ising2D.ThermodynamicLimit.ColumnLimitAndClosedForm.ClaimEpsilonIsRealSymmetric

set_option linter.unusedSectionVars false

namespace Ising2D

open Matrix

variable {M : ℕ}

/-! ## スピン配置の符号反転 `π` -/

theorem flipIdx_ne_self (i : Fin 2) : flipIdx i ≠ i := by
  fin_cases i <;> decide

/-- **人手証明 (2) の後半 `π(k) ≠ k`**（`M ≥ 1` が要る。`M = 0` では配置が 1 つしかない）。 -/
theorem flipConf_ne_self (hM : 0 < M) (s : Conf M) : flipConf s ≠ s := by
  intro h
  exact flipIdx_ne_self (s ⟨0, hM⟩) (congrFun h ⟨0, hM⟩)

/-! ## 実行列としての `ε` の成分 -/

/-- **人手証明 (1) の「成分はすべて `0` か `1`」。** -/
theorem epsilonR_entry_zero_or_one (l k : Conf M) :
    epsilonR M l k = 0 ∨ epsilonR M l k = 1 := by
  rw [epsilonR_apply]
  by_cases h : k = flipConf l
  · exact Or.inr (if_pos h)
  · exact Or.inl (if_neg h)

/-- **人手証明 (1) の「各行にちょうど 1 個の `1`」。** -/
theorem epsilonR_row_sum (l : Conf M) : ∑ k, epsilonR M l k = 1 := by
  simp [epsilonR_apply]

/-- **人手証明 (1) の「各列にちょうど 1 個の `1`」。** -/
theorem epsilonR_col_sum (k : Conf M) : ∑ l, epsilonR M l k = 1 := by
  have h : ∀ l : Conf M, epsilonR M l k = if l = flipConf k then 1 else 0 := by
    intro l
    rw [epsilonR_apply]
    by_cases hlk : k = flipConf l
    · rw [if_pos hlk, if_pos (by rw [hlk, flipConf_involutive])]
    · rw [if_neg hlk, if_neg (fun hc => hlk (by rw [hc, flipConf_involutive]))]
  simp [h]

/-! ## (4) 奇セクターの単位ベクトル `x_0` -/

/-- 人手証明の `e_1` にあたる基準配置（全サイトで `+1`）。 -/
def refConf (M : ℕ) : Conf M := fun _ => 0

/-- **人手証明 (4) の `x_0 = (1/√2)(e_1 - e_{π(1)})`。** -/
noncomputable def oddUnit (M : ℕ) : Conf M → ℝ :=
  (Real.sqrt 2)⁻¹ • (Pi.single (refConf M) (1 : ℝ) - Pi.single (flipConf (refConf M)) 1)

/-- **人手証明 (4) の `ε x_0 = -x_0`**（すなわち `x_0 ∈ 𝓕^{(-)}`）。 -/
theorem epsilonR_mulVec_oddUnit : epsilonR M *ᵥ oddUnit M = (-1 : ℝ) • oddUnit M := by
  rw [oddUnit, Matrix.mulVec_smul, Matrix.mulVec_sub, epsilonR_mulVec_single,
    epsilonR_mulVec_single, flipConf_involutive]
  rw [smul_comm]
  congr 1
  rw [neg_one_smul]
  abel

/-- 相異なる 2 つの標準基底ベクトルの差のノルムの 2 乗は `2`。 -/
theorem vecNormSq_single_sub_single {a b : Conf M} (hab : a ≠ b) :
    vecNormSq (Pi.single a (1 : ℝ) - Pi.single b 1) = 2 := by
  rw [vecNormSq, sub_dotProduct, single_dotProduct, single_dotProduct]
  simp only [Pi.sub_apply, Pi.single_eq_same, Pi.single_eq_of_ne hab,
    Pi.single_eq_of_ne (Ne.symm hab)]
  norm_num

/-- **人手証明 (4) の `‖x_0‖ = 1`**（ここでは `‖x_0‖² = 1` の形）。 -/
theorem vecNormSq_oddUnit (hM : 0 < M) : vecNormSq (oddUnit M) = 1 := by
  have hne : refConf M ≠ flipConf (refConf M) :=
    fun h => flipConf_ne_self hM (refConf M) h.symm
  rw [oddUnit, vecNormSq_smul, vecNormSq_single_sub_single hne]
  rw [inv_pow, Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
  norm_num

/-- **人手証明 (4)**: `𝓕^{(-)} ∩ ℝ^{2^M}` は単位ベクトル `x_0` を含む。
したがってノート `c_minus_le_c_plus` Step 1 の `𝓡_- ≠ ∅` が言える（`x_0ᵀWx_0 ∈ 𝓡_-`）。 -/
theorem sectorSet_neg_nonempty_epsilonR (hM : 0 < M) (W : Matrix (Conf M) (Conf M) ℝ) :
    (sectorSet W (epsilonR M) (-1 : ℝ)).Nonempty :=
  ⟨_, oddUnit M, epsilonR_mulVec_oddUnit,
    vecNorm_eq_one_of_vecNormSq_eq_one (vecNormSq_oddUnit hM), rfl⟩

/-! ## ノート `c_minus_le_c_plus` Step 1 の偶セクターのベクトル `v := e_1 + e_{π(1)}` -/

/-- ノート `c_minus_le_c_plus` Step 1 の `v := e_1 + e_{π(1)}`。 -/
noncomputable def evenVec (M : ℕ) : Conf M → ℝ :=
  Pi.single (refConf M) (1 : ℝ) + Pi.single (flipConf (refConf M)) 1

/-- ノート Step 1 の `εv = e_{π(1)} + e_1 = v`（人手証明 (1) と `π(π(1)) = 1`（同 (2)））。 -/
theorem epsilonR_mulVec_evenVec : epsilonR M *ᵥ evenVec M = (1 : ℝ) • evenVec M := by
  rw [evenVec, Matrix.mulVec_add, epsilonR_mulVec_single, epsilonR_mulVec_single,
    flipConf_involutive, one_smul, add_comm]

/-- ノート Step 1 の「第 1 成分が `1` 以上なので `v ≠ 0`」。 -/
theorem evenVec_ne_zero : evenVec M ≠ 0 := by
  intro h
  have h1 : evenVec M (refConf M) = 0 := by rw [h]; rfl
  have h2 : 1 ≤ evenVec M (refConf M) := by
    rw [evenVec, Pi.add_apply, Pi.single_eq_same]
    have h3 : (0 : ℝ) ≤ (Pi.single (flipConf (refConf M)) (1 : ℝ) : Conf M → ℝ) (refConf M) := by
      rw [Pi.single_apply]
      split_ifs <;> norm_num
    linarith
  rw [h1] at h2
  norm_num at h2

/-- ノート `c_minus_le_c_plus` Step 1 の `𝓡_+ ≠ ∅`: `y_0 := v/‖v‖` は `𝓕^{(+)} ∩ ℝ^{2^M}` の単位ベクトル。
`π` が不動点をもたないこと（`M ≥ 1`）は使わない。 -/
theorem sectorSet_pos_nonempty_epsilonR (W : Matrix (Conf M) (Conf M) ℝ) :
    (sectorSet W (epsilonR M) (1 : ℝ)).Nonempty := by
  have ha : 0 < vecNormSq (evenVec M) := vecNormSq_pos evenVec_ne_zero
  set c : ℝ := (Real.sqrt (vecNormSq (evenVec M)))⁻¹ with hc
  have hc2 : c ^ 2 = (vecNormSq (evenVec M))⁻¹ := by
    rw [hc, inv_pow, Real.sq_sqrt ha.le]
  have hunit : vecNormSq (c • evenVec M) = 1 := by
    rw [vecNormSq_smul, hc2, inv_mul_cancel₀ ha.ne']
  have hsec : epsilonR M *ᵥ (c • evenVec M) = (1 : ℝ) • (c • evenVec M) := by
    rw [Matrix.mulVec_smul, epsilonR_mulVec_evenVec, smul_comm]
  exact ⟨_, c • evenVec M, hsec, vecNorm_eq_one_of_vecNormSq_eq_one hunit, rfl⟩

end Ising2D
