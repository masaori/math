/-
# `c(M) = c_+(M)`（具体版・もと最大固有値の所在を述べる章の結論。形式化の記録）

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/minus_sector_not_adopted.ts` へ
退避した次のものである（`(−)` セクターを本文から外したため。もとは最大固有値の所在を述べる章にあった）。

* もと `sector_004_theorem_c_equals_c_plus`（ラベル `c_equals_c_plus`）

本ファイルはその形式化の記録として残し、ビルドは通し続ける。本文の `onsager_exact_solution` は
`c(M) = c_+(M)` を使わず、`c_+(M) ≤ c(M) ≤ 2c_+(M)` の挟み撃ちで述べる
（`Ising2D/ThermodynamicLimit/ColumnLimitAndClosedForm/TheoremOnsagerExactSolution.lean`）。

以下の「形式化できなかった部分」「`ε W = W ε` について」の記述は本ファイルを書いた時点のもので、
その後 `c_plus_equals_Lambda_half_integer` は `Ising2D.EvenSectorBridge.c_plus_equals_lamMax`
（`ThermodynamicLimit/ColumnLimitAndClosedForm/TheoremCPlusEqualsLambda.lean`）、具体的な `W` についての `εW = Wε` は
`Ising2D.epsilon_commutes_with_W`（`ThermodynamicLimit/ColumnLimitAndClosedForm/ClaimEpsilonCommutesWithW.lean`）として形式化された。

必要十分版は `Ising2D/NecSuf/PermSector.lean`（同じラベル）の
`Ising2D.NecSuf.rayleighSup_eq_sectorRayleighSup_pos`。本ファイルはそれを import せず、ノートの Step 1 を
`sector_decomposition_of_rayleigh_sup` (3) と `c_minus_le_c_plus` から直接示す。

## 人手証明との対応

| 人手証明 | 本ファイル |
| --- | --- |
| Step 1（`c(M) = max(c_+, c_-) = c_+(M)`） | `c_equals_c_plus` |
| Step 2（`c_+(M) = Λ^{(1/2)}_M` の代入） | `rayleighSup_eq_of_sectorRayleighSup_pos_eq`（**`c_plus_equals_Lambda_half_integer` は未形式化なので仮定として受け取る**） |
| Step 3（上限が偶セクターで達成されること） | `rayleighSup_attained_in_even_sector`（同上の理由で `x_0` の存在を仮定として受け取る） |

## 形式化できなかった部分と、その理由（一次情報）

人手証明 Step 2・Step 3 が引く `c_plus_equals_Lambda_half_integer` は
**章 018（`structured-latex/content/thermodynamic_limit_column_limit_and_closed_form.ts` でラベル定義）**の
定理であり、本リポジトリの Lean 側には対応する形式化が存在しない
（`lean/Ising2D/` 全体を `c_plus` / `cPlus` / `Lambda_half` で検索しても該当なし。
`Ising2D.LambdaM` は章 012 の自由エネルギーの表式であって `c_+(M)` との等号ではない）。
そのため Step 2・Step 3 は「`c_+(M) = Λ` を仮定すれば `c(M) = Λ`」
「`c_+(M)` を達成する偶セクターの単位ベクトルがあれば、それは `c(M)` を達成する」
という条件つきの形で形式化した。**この章に固有の内容（Step 1）は無条件で証明されている。**

## `ε W = W ε` について

人手証明はこの可換性を `sector_decomposition_of_rayleigh_sup` (1)（章 011）から受け取る。
章 011 の Lean 形式化も可換性を仮定として持っている（`lean/docs/ch011-formalization.md`)。
複素側では `Ising2D.epsilon_commute_V1pmHalf` / `epsilon_commute_V2H2Form`（章 010）で証明済みだが、
**複素の `V_1, V_2` と実行列 `W` を結ぶ橋渡し（章 009・010 → 章 011）が未形式化**なので、
本ファイルでも実行列としての可換性 `epsilonR M * W = W * epsilonR M` は仮定として受け取る。
-/
import Ising2D.RoutesNotAdopted.MinusSector.TheoremCMinusLeCPlus

set_option linter.unusedSectionVars false

namespace Ising2D

open Matrix

variable {M : ℕ}

/-! ## Step 1: `c(M) = c_+(M)` -/

/-- **人手証明の定理 `c_equals_c_plus` Step 1** `c(M) = c_+(M)`。

最大固有値（Rayleigh 商の上限）は偶セクターから来る。 -/
theorem c_equals_c_plus {W : Matrix (Conf M) (Conf M) ℝ}
    (hpsd : ∀ x : Conf M → ℝ, 0 ≤ x ⬝ᵥ W *ᵥ x) (hpos : ∀ k l, 0 < W k l)
    (hcomm : epsilonR M * W = W * epsilonR M) :
    rayleighSup W = sectorRayleighSup W (epsilonR M) 1 := by
  calc rayleighSup W
      = max (sectorRayleighSup W (epsilonR M) 1) (sectorRayleighSup W (epsilonR M) (-1)) :=
        sector_decomposition_of_rayleigh_sup hpsd epsilonR_isSymm epsilonR_mul_self hcomm
    _ = sectorRayleighSup W (epsilonR M) 1 := max_eq_left (c_minus_le_c_plus hpsd hpos)

/-- 章 011 の対称化転送行列 `W = V_1^{1/2} V_2 V_1^{1/2}` への特殊化。 -/
theorem c_equals_c_plus_symTransfer {d : Conf M → ℝ} {V2 : Matrix (Conf M) (Conf M) ℝ}
    (hd : ∀ i, 0 < d i) (hV2pos : ∀ i j, 0 < V2 i j)
    (hV2pd : ∀ x : Conf M → ℝ, x ≠ 0 → 0 < x ⬝ᵥ V2 *ᵥ x)
    (hcomm : epsilonR M * symTransfer (diagonal d) V2
      = symTransfer (diagonal d) V2 * epsilonR M) :
    rayleighSup (symTransfer (diagonal d) V2)
      = sectorRayleighSup (symTransfer (diagonal d) V2) (epsilonR M) 1 := by
  have hpd : ∀ x : Conf M → ℝ, x ≠ 0 → 0 < x ⬝ᵥ symTransfer (diagonal d) V2 *ᵥ x :=
    symTransfer_posDef (Matrix.isSymm_diagonal d) (isUnit_diagonal_of_pos hd) hV2pd
  have hpsd : ∀ x : Conf M → ℝ, 0 ≤ x ⬝ᵥ symTransfer (diagonal d) V2 *ᵥ x := by
    intro x
    rcases eq_or_ne x 0 with rfl | hx
    · simp
    · exact (hpd x hx).le
  exact c_equals_c_plus hpsd (symTransfer_entry_pos hd hV2pos) hcomm

/-! ## Step 2: 値の代入（`c_plus_equals_Lambda_half_integer` は未形式化なので仮定） -/

/-- **人手証明 Step 2**: `c_+(M) = Λ` なら `c(M) = Λ`。

`Λ` は章 018 の `c_plus_equals_Lambda_half_integer` が与える値
（`Λ^{(1/2)}_M`）を想定しているが、その等号は未形式化なので仮定として受け取る。 -/
theorem rayleighSup_eq_of_sectorRayleighSup_pos_eq {W : Matrix (Conf M) (Conf M) ℝ}
    (hpsd : ∀ x : Conf M → ℝ, 0 ≤ x ⬝ᵥ W *ᵥ x) (hpos : ∀ k l, 0 < W k l)
    (hcomm : epsilonR M * W = W * epsilonR M) {Λ : ℝ}
    (hΛ : sectorRayleighSup W (epsilonR M) 1 = Λ) :
    rayleighSup W = Λ := by
  rw [c_equals_c_plus hpsd hpos hcomm, hΛ]

/-! ## Step 3: 上限が偶セクターで達成されること -/

/-- **人手証明 Step 3**: `c_+(M)` を達成する偶セクターの単位ベクトル `x_0` があれば、
それは `c(M)` を達成する。すなわち **`c(M)` の上限は偶セクター `𝓕^{(+)}` の中で達成される**。 -/
theorem rayleighSup_attained_in_even_sector {W : Matrix (Conf M) (Conf M) ℝ}
    (hpsd : ∀ x : Conf M → ℝ, 0 ≤ x ⬝ᵥ W *ᵥ x) (hpos : ∀ k l, 0 < W k l)
    (hcomm : epsilonR M * W = W * epsilonR M) {x₀ : Conf M → ℝ}
    (hx₀ : epsilonR M *ᵥ x₀ = (1 : ℝ) • x₀) (hx₀1 : vecNormSq x₀ = 1)
    (hattain : x₀ ⬝ᵥ W *ᵥ x₀ = sectorRayleighSup W (epsilonR M) 1) :
    x₀ ⬝ᵥ W *ᵥ x₀ = rayleighSup W := by
  rw [hattain, c_equals_c_plus hpsd hpos hcomm]

/-- 上の系: 偶セクターで上限が達成されるなら、`𝓡` の上限も達成される
（`c(M) ∈ 𝓡`、すなわち人手証明の「上限 `c(M)` は達成される」）。 -/
theorem rayleighSup_mem_rayleighSet {W : Matrix (Conf M) (Conf M) ℝ}
    (hpsd : ∀ x : Conf M → ℝ, 0 ≤ x ⬝ᵥ W *ᵥ x) (hpos : ∀ k l, 0 < W k l)
    (hcomm : epsilonR M * W = W * epsilonR M) {x₀ : Conf M → ℝ}
    (hx₀ : epsilonR M *ᵥ x₀ = (1 : ℝ) • x₀) (hx₀1 : vecNormSq x₀ = 1)
    (hattain : x₀ ⬝ᵥ W *ᵥ x₀ = sectorRayleighSup W (epsilonR M) 1) :
    rayleighSup W ∈ rayleighSet W :=
  ⟨x₀, vecNorm_eq_one_of_vecNormSq_eq_one hx₀1,
    (rayleighSup_attained_in_even_sector hpsd hpos hcomm hx₀ hx₀1 hattain).symm⟩

end Ising2D
