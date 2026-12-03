/-
# `c_-(M) ≤ c_+(M)`（具体版。形式化の記録）

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/minus_sector_not_adopted.ts` へ
退避した次のものである（`(−)` セクターを本文から外したため。もとは最大固有値の所在を述べる章にあった）。

* もと `sector_003_theorem_c_minus_le_c_plus`（ラベル `c_minus_le_c_plus`）

本ファイルはその形式化の記録として残し、ビルドは通し続ける。本文の主張の Lean は本ファイルに依存しない。

必要十分版は `Ising2D/NecSuf/PermSector.lean`（同じラベル）の
`Ising2D.NecSuf.sectorRayleighSup_neg_le_pos`。本ファイルはそれを import せず、ノートの Step 2・3 を
`epsilonR` の上で直接たどる。Step 1 の `𝓡_- ≠ ∅` は主定理では使わず、代わりに `𝓡_-` が空か否かで場合を分ける（下の注）。
特殊化としての導出は `TheoremCMinusLeCPlusFromNecSuf.lean` に置く。

## 人手証明との対応

| 人手証明 | 本ファイル |
| --- | --- |
| Step 1（`𝓡_±` が空でなく上に有界、`c_±(M) ∈ ℝ`） | `sectorSet_neg_nonempty_epsilonR` / `sectorSet_pos_nonempty_epsilonR`（`ClaimEpsilonIsSignFlipPermutation.lean`）＋ `Ising2D.sectorSet_bddAbove`（`RoutesNotAdopted/MinusSector/ClaimRayleighSupSectorDecomposition.lean`） |
| Step 2（各点での比較 `xᵀWx ≤ uᵀWu ≤ c_+(M)`） | `quad_le_sectorRayleighSup_pos` |
| Step 3（上限を取る） | `c_minus_le_c_plus` |

`c_minus_le_c_plus` は `M` を仮定しないので、`M = 0` で `𝓡_- = ∅` となる場合も含む。その場合は
`c_-(M) = sup ∅ = 0`（Lean の `sSup ∅ = 0`）で、`0 ≤ c_+(M)` を `𝓡_+ ≠ ∅` と半正定値性から示す
（ノートの範囲 `M_col ≥ 2` の外の枝）。

## 人手証明の仮定の過剰さ

人手証明 `epsilon_is_sign_flip_permutation` (2) の「`π` は不動点をもたない」（`M ≥ 2` の仮定）は、
**不等式 `c_-(M) ≤ c_+(M)` そのものには効いていない**。本ファイルの `c_minus_le_c_plus` は
`M` について何も仮定していない。`M ≥ 1` が要るのは「`𝓡_-` が空でない」
（＝ `c_-(M)` が上限として意味をもつ）ことを言う `sectorSet_neg_nonempty_epsilonR` だけである。

また、`W_{kl} > 0` の**狭義**の正値性も不等式には不要である（`0 ≤ W_{kl}` で足りる。
`c_minus_le_c_plus_of_nonneg` 参照）。
-/
import Ising2D.RoutesNotAdopted.MinusSector.ClaimAbsVectorMovesToEvenSector
import Ising2D.PartitionFunction.ProjectionAndJordanWigner.DefinitionSymmetrizedTransferMatrix

set_option linter.unusedSectionVars false

namespace Ising2D

open Matrix

variable {M : ℕ}

/-! ## Step 1: `c_±(M)` が実数として定まること -/

/-- 人手証明 Step 1: `𝓡_±` は上に有界（章 011 の `sectorSet_bddAbove` の言い換え）。 -/
theorem sectorSet_bddAbove_epsilonR (W : Matrix (Conf M) (Conf M) ℝ) (s : ℝ) :
    BddAbove (sectorSet W (epsilonR M) s) :=
  sectorSet_bddAbove W (epsilonR M) s

/-- 人手証明 Step 1 のまとめ: `𝓡_-` は空でなく上に有界（`M ≥ 1` が要る）。 -/
theorem sectorSet_neg_nonempty_bddAbove (hM : 0 < M) (W : Matrix (Conf M) (Conf M) ℝ) :
    (sectorSet W (epsilonR M) (-1 : ℝ)).Nonempty ∧
      BddAbove (sectorSet W (epsilonR M) (-1 : ℝ)) :=
  ⟨sectorSet_neg_nonempty_epsilonR hM W, sectorSet_bddAbove_epsilonR W _⟩

/-- 人手証明 Step 1 のまとめ: `𝓡_+` は空でなく上に有界。 -/
theorem sectorSet_pos_nonempty_bddAbove (W : Matrix (Conf M) (Conf M) ℝ) :
    (sectorSet W (epsilonR M) (1 : ℝ)).Nonempty ∧
      BddAbove (sectorSet W (epsilonR M) (1 : ℝ)) :=
  ⟨sectorSet_pos_nonempty_epsilonR W, sectorSet_bddAbove_epsilonR W _⟩

/-! ## Step 2: 各点での比較 -/

/-- **人手証明 Step 2** `x ∈ 𝓕^{(-)}, ‖x‖ = 1 ⇒ xᵀWx ≤ c_+(M)`。 -/
theorem quad_le_sectorRayleighSup_pos {W : Matrix (Conf M) (Conf M) ℝ} (hpos : ∀ k l, 0 < W k l)
    {x : Conf M → ℝ} (hx : epsilonR M *ᵥ x = (-1 : ℝ) • x) (hx1 : vecNormSq x = 1) :
    x ⬝ᵥ W *ᵥ x ≤ sectorRayleighSup W (epsilonR M) 1 := by
  obtain ⟨u, hu, hu1, hle⟩ := exists_even_sector_unit_ge hpos hx hx1
  exact le_trans hle
    (le_csSup (sectorSet_bddAbove_epsilonR W _) ⟨u, hu, vecNorm_eq_one_of_vecNormSq_eq_one hu1, rfl⟩)

/-- 人手証明 Step 2 の**非負版**（`0 ≤ W_{kl}` だけを仮定する）。 -/
theorem quad_le_sectorRayleighSup_pos_of_nonneg {W : Matrix (Conf M) (Conf M) ℝ}
    (hnn : ∀ k l, 0 ≤ W k l)
    {x : Conf M → ℝ} (hx : epsilonR M *ᵥ x = (-1 : ℝ) • x) (hx1 : vecNormSq x = 1) :
    x ⬝ᵥ W *ᵥ x ≤ sectorRayleighSup W (epsilonR M) 1 := by
  obtain ⟨u, hu, hu1, hle⟩ := exists_even_sector_unit_ge_of_nonneg hnn hx hx1
  exact le_trans hle
    (le_csSup (sectorSet_bddAbove_epsilonR W _) ⟨u, hu, vecNorm_eq_one_of_vecNormSq_eq_one hu1, rfl⟩)

/-- `𝓡_+` の元は半正定値性から 0 以上なので、`0 ≤ c_+(M)`（`𝓡_- = ∅` の枝で使う）。 -/
theorem sectorRayleighSup_pos_nonneg {W : Matrix (Conf M) (Conf M) ℝ}
    (hpsd : ∀ x : Conf M → ℝ, 0 ≤ x ⬝ᵥ W *ᵥ x) :
    0 ≤ sectorRayleighSup W (epsilonR M) 1 := by
  obtain ⟨r, hr⟩ := sectorSet_pos_nonempty_epsilonR (M := M) W
  have hmem := hr
  obtain ⟨y, -, -, rfl⟩ := hr
  exact le_trans (hpsd y) (le_csSup (sectorSet_bddAbove_epsilonR W _) hmem)

/-! ## Step 3: 上限を取る -/

/-- **人手証明の定理 `c_minus_le_c_plus`** `c_-(M) ≤ c_+(M)`。

Step 2 より `c_+(M)` は `𝓡_-` の上界で、`c_-(M) = sup 𝓡_-` はその最小の上界である。 -/
theorem c_minus_le_c_plus {W : Matrix (Conf M) (Conf M) ℝ}
    (hpsd : ∀ x : Conf M → ℝ, 0 ≤ x ⬝ᵥ W *ᵥ x) (hpos : ∀ k l, 0 < W k l) :
    sectorRayleighSup W (epsilonR M) (-1 : ℝ) ≤ sectorRayleighSup W (epsilonR M) 1 := by
  rcases Set.eq_empty_or_nonempty (sectorSet W (epsilonR M) (-1 : ℝ)) with hemp | hne
  · rw [sectorRayleighSup, hemp, Real.sSup_empty]
    exact sectorRayleighSup_pos_nonneg hpsd
  · refine csSup_le hne ?_
    rintro r ⟨x, hx, hx1, rfl⟩
    exact quad_le_sectorRayleighSup_pos hpos hx (vecNormSq_eq_one_of_vecNorm_eq_one hx1)

/-- 上の非負版（本当に効いている仮定）。 -/
theorem c_minus_le_c_plus_of_nonneg {W : Matrix (Conf M) (Conf M) ℝ}
    (hpsd : ∀ x : Conf M → ℝ, 0 ≤ x ⬝ᵥ W *ᵥ x) (hnn : ∀ k l, 0 ≤ W k l) :
    sectorRayleighSup W (epsilonR M) (-1 : ℝ) ≤ sectorRayleighSup W (epsilonR M) 1 := by
  rcases Set.eq_empty_or_nonempty (sectorSet W (epsilonR M) (-1 : ℝ)) with hemp | hne
  · rw [sectorRayleighSup, hemp, Real.sSup_empty]
    exact sectorRayleighSup_pos_nonneg hpsd
  · refine csSup_le hne ?_
    rintro r ⟨x, hx, hx1, rfl⟩
    exact quad_le_sectorRayleighSup_pos_of_nonneg hnn hx (vecNormSq_eq_one_of_vecNorm_eq_one hx1)

/-! ## 対称化転送行列の一般の形 `B V₂ B` の正定値性と成分の正値性

退避した経路の特殊化 `c_minus_le_c_plus_symTransfer`（下）・`c_equals_c_plus_symTransfer`（`TheoremCEqualsCPlus.lean`）だけが使う。添字を一般の有限型に取る実行列の形で、本文の主張の Lean はこれに依存しない。 -/

section GeneralIndex

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- 可逆な行列の `mulVec` は単射。 -/
theorem mulVec_eq_zero_iff_of_isUnit {B : Matrix n n ℝ} (hB : IsUnit B) {x : n → ℝ}
    (hx : B *ᵥ x = 0) : x = 0 := by
  obtain ⟨u, hu⟩ := hB
  have : (↑u⁻¹ : Matrix n n ℝ) *ᵥ (B *ᵥ x) = x := by
    rw [Matrix.mulVec_mulVec, ← hu, ← Units.val_mul]
    simp
  rw [hx, Matrix.mulVec_zero] at this
  exact this.symm

/-- `B` が実対称かつ可逆で `V₂` が正定値なら、`W = B V₂ B` は正定値（合同変換）。
具体的な `W` についての本文 `W_is_real_symmetric_positive_definite` の具体版は `Ising2D.physicalSymTransferC_posDef` である。 -/
theorem symTransfer_posDef {B V2 : Matrix n n ℝ} (hB : B.IsSymm) (hBunit : IsUnit B)
    (hV2 : ∀ x : n → ℝ, x ≠ 0 → 0 < x ⬝ᵥ V2 *ᵥ x) (x : n → ℝ) (hx : x ≠ 0) :
    0 < x ⬝ᵥ symTransfer B V2 *ᵥ x := by
  have hBx : B *ᵥ x ≠ 0 := fun h => hx (mulVec_eq_zero_iff_of_isUnit hBunit h)
  have hexp : x ⬝ᵥ symTransfer B V2 *ᵥ x = (B *ᵥ x) ⬝ᵥ V2 *ᵥ (B *ᵥ x) := by
    show x ⬝ᵥ (B * V2 * B) *ᵥ x = (B *ᵥ x) ⬝ᵥ V2 *ᵥ (B *ᵥ x)
    rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec,
      mulVec_dotProduct_selfadjoint hB x (V2 *ᵥ (B *ᵥ x))]
  rw [hexp]
  exact hV2 _ hBx

/-- `B` が正の成分をもつ対角行列で `V₂` の成分がすべて正なら、`W = B V₂ B` の成分もすべて正。
具体的な `W` についての本文 `W_has_positive_entries` の具体版は `Ising2D.W_has_positive_entries` である。 -/
theorem symTransfer_entry_pos {d : n → ℝ} {V2 : Matrix n n ℝ} (hd : ∀ i, 0 < d i)
    (hV2 : ∀ i j, 0 < V2 i j) (i j : n) :
    0 < symTransfer (diagonal d) V2 i j := by
  have hval : symTransfer (diagonal d) V2 i j = d i * V2 i j * d j := by
    show ((diagonal d) * V2 * (diagonal d)) i j = d i * V2 i j * d j
    rw [Matrix.mul_assoc, Matrix.diagonal_mul, Matrix.mul_diagonal, mul_assoc]
  rw [hval]
  exact mul_pos (mul_pos (hd i) (hV2 i j)) (hd j)

end GeneralIndex

/-! ## 章 011 の `W = V_1^{1/2} V_2 V_1^{1/2}` への特殊化 -/

/-- 成分がすべて正の対角行列は可逆。 -/
theorem isUnit_diagonal_of_pos {d : Conf M → ℝ} (hd : ∀ i, 0 < d i) :
    IsUnit (diagonal d) := by
  rw [Matrix.isUnit_iff_isUnit_det, Matrix.det_diagonal]
  exact isUnit_iff_ne_zero.mpr (Finset.prod_pos fun i _ => hd i).ne'

/-- **章 011 の対称化転送行列 `W = V_1^{1/2} V_2 V_1^{1/2}` に対する `c_-(M) ≤ c_+(M)`。**

`V_1^{1/2}` が成分の正な対角行列 `diagonal d` で、`V_2` が実対称正定値かつ
成分がすべて正であれば、`W` は人手証明 `c_minus_le_c_plus` の仮定
（実対称・半正定値・成分がすべて正）をすべて満たす。 -/
theorem c_minus_le_c_plus_symTransfer {d : Conf M → ℝ} {V2 : Matrix (Conf M) (Conf M) ℝ}
    (hd : ∀ i, 0 < d i) (hV2pos : ∀ i j, 0 < V2 i j)
    (hV2pd : ∀ x : Conf M → ℝ, x ≠ 0 → 0 < x ⬝ᵥ V2 *ᵥ x) :
    sectorRayleighSup (symTransfer (diagonal d) V2) (epsilonR M) (-1 : ℝ)
      ≤ sectorRayleighSup (symTransfer (diagonal d) V2) (epsilonR M) 1 := by
  have hpd : ∀ x : Conf M → ℝ, x ≠ 0 → 0 < x ⬝ᵥ symTransfer (diagonal d) V2 *ᵥ x :=
    symTransfer_posDef (Matrix.isSymm_diagonal d) (isUnit_diagonal_of_pos hd) hV2pd
  have hpsd : ∀ x : Conf M → ℝ, 0 ≤ x ⬝ᵥ symTransfer (diagonal d) V2 *ᵥ x := by
    intro x
    rcases eq_or_ne x 0 with rfl | hx
    · simp
    · exact (hpd x hx).le
  exact c_minus_le_c_plus hpsd (symTransfer_entry_pos hd hV2pos)

end Ising2D
