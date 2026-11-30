/-
# フェルミオン数演算子（具体版）

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/integer_momentum_route_not_adopted.ts` へ
退避した次のものである（整数運動量の経路を本文から外したため）。本ファイルはその形式化の記録として残す。

* もと `eigenvalues_of_V_004_definition_number_operator`（ラベル `def_number_operator`）
* もと `eigenvalues_of_V_005_claim_number_operator_idempotent`（ラベル `number_operator_idempotent`）
* もと `eigenvalues_of_V_006_claim_number_operators_commute`（ラベル `number_operators_commute`）

必要十分版は `Ising2D/NecSuf/NumberOperator.lean`。本ファイルの主定理は、参照用ノートの人手証明の鎖を
`Mat(2^M, ℂ)`（`TensorPow M`）の具体版の法則で一行ずつたどる。必要十分版の特殊化として得られることは
導出 `DefinitionNumberOperatorFromNecSuf.lean` だけが述べ、本ファイルはそれも必要十分版も直接は import しない。

## 原文の設定を Lean へ移すにあたって

原文の `𝓘 := {μ ∈ {1,…,M} | γ_2(θ_μ) ≠ 0}` は、Lean では
**「`{1,…,M}` に含まれ、そこで `γ_2(θ_μ) ≠ 0` が成り立つ添字の有限集合 `I`」**として
仮定に持つ（`FermiSetup`）。`γ_2(θ_μ) = 0` になる `μ` の同定（原文
`gamma_2_theta_is_0`）は 008 章の内容で、そこは既に
`Ising2D.gamma2_eq_zero_iff` として形式化済みなので、本章では
「そういう `I` が与えられた」形にして依存を切っている。

`ψ_μ^†` の定義には平方根 `t_μ = √(γ_2(θ_μ)γ_2(-θ_μ))` の**分枝の選択**が要る
（`Ising2D/RoutesNotAdopted/IntegerMomentum/DefinitionFermiPsi.lean` 冒頭の「原文の穴」参照）。
本章でも同じく、分枝関数 `t : ℤ → ℂ` と整合条件
`hbr : M ∣ (a+b) → t b = t a` を仮定として受け取る。

`γ(θ_μ) = arccosh(γ_1(θ_μ))`（原文 `def_gamma_theta_mu`）は mathlib に
`Real.arccosh` が無いため、**非負実数値の族 `g : Idx → ℝ` として仮定に持つ**
（本章が `γ` について使うのは `γ(θ_μ) ≥ 0` だけである）。
-/
import Ising2D.RoutesNotAdopted.IntegerMomentum.DefinitionFermiPsi
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.DefinitionTrace
import Ising2D.EigenvalueProblem.EigenvaluesOfVPlus.DefinitionCheckNumberOperator
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowZeroMatrixProductAndSumEquations
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowMatMultAssociative
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowDifferenceIsSumWithNegation
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowMatMultDistributesOverSum
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimIdentityAndScalarMultipleInTensorPowProduct
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimNegationFactorsOutOfTensorPowProduct
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowDoubleNegation
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowAddAndSubtractZeroMatrix
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowMatrixEqualsNegationIfSumIsZero
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowZeroScalarMultipleAndMatrixSumCommutative

namespace Ising2D

open Matrix

/-! ## 原文 `def_number_operator` の設定 -/

/-- 原文 `def_number_operator` が置いている状況をまとめたもの。

- `I` が原文の `𝓘`（`{1,…,M}` の部分集合で、そこでは `γ_2(θ_μ) ≠ 0`）
- `t` が平方根 `√(γ_2(θ_μ)γ_2(-θ_μ))` の分枝の選択（原文の穴に対応する仮定）
-/
structure FermiSetup (M : ℕ) (K : IsingConst) where
  hM : M ≠ 0
  I : Finset ℤ
  hIlow : ∀ μ ∈ I, 1 ≤ μ
  hIhigh : ∀ μ ∈ I, μ ≤ (M : ℤ)
  t : ℤ → ℂ
  ht : ∀ μ : ℤ, (t μ) ^ 2 = gamma2 K (thetaMu M μ) * gamma2 K (-thetaMu M μ)
  hgam : ∀ μ ∈ I, gamma2 K (thetaMu M μ) ≠ 0
  hbr : ∀ a b : ℤ, (M : ℤ) ∣ (a + b) → t b = t a

namespace FermiSetup

variable {M : ℕ} {K : IsingConst} (F : FermiSetup M K)

/-- 原文の `𝓘` を添字型として扱う。 -/
def Idx : Type := {μ : ℤ // μ ∈ F.I}

instance : Fintype F.Idx := FinsetCoe.fintype _
instance : DecidableEq F.Idx := Subtype.instDecidableEq
instance : CoeOut F.Idx ℤ := ⟨Subtype.val⟩

/-- `μ ∈ 𝓘` なら `γ_2(θ_{-μ}) ≠ 0`（原文 `def_number_operator` の
「`relation_of_gamma_2` より `γ_2(-θ_μ) ≠ 0` すなわち `γ_2(θ_{-μ}) ≠ 0`」）。 -/
theorem gam_neg {μ : ℤ} (h : μ ∈ F.I) : gamma2 K (thetaMu M (-μ)) ≠ 0 := by
  rw [thetaMu_neg]
  intro hz
  exact F.hgam μ h ((gamma2_neg_eq_zero_iff K _).1 hz)

/-- 原文の `ψ_μ^†`（生成演算子）。 -/
noncomputable def cre (i : F.Idx) : TensorPow M := psiDag K M i.1 (F.t i.1)

/-- 原文の `ψ_{-μ}`（消滅演算子）。 -/
noncomputable def ann (i : F.Idx) : TensorPow M := psi K M (-i.1) (F.t (-i.1))

/-- **原文 `def_number_operator` の形式化**: `n_μ := ψ_μ^† ψ_{-μ}`。 -/
noncomputable def nOp (i : F.Idx) : TensorPow M := F.cre i * F.ann i

theorem nOp_def (i : F.Idx) : F.nOp i = F.cre i * F.ann i := rfl

/-! ## 正準反交換関係（原文 `anticommutator_of_psi` の `𝓘` への制限） -/

/-- 相異なる `μ, ν ∈ 𝓘 ⊆ {1,…,M}` は `M` を法として合同でない
（原文 `number_operators_commute` Step 1 の「`1 ≤ |μ-ν| ≤ M-1`」）。 -/
theorem not_dvd_sub_of_ne {i j : F.Idx} (hij : i ≠ j) : ¬ ((M : ℤ) ∣ (i.1 - j.1)) := by
  intro hd
  have hne : i.1 - j.1 ≠ 0 := fun h => hij (Subtype.ext (by omega))
  have h1 : 1 ≤ i.1 := F.hIlow _ i.2
  have h2 : i.1 ≤ (M : ℤ) := F.hIhigh _ i.2
  have h3 : 1 ≤ j.1 := F.hIlow _ j.2
  have h4 : j.1 ≤ (M : ℤ) := F.hIhigh _ j.2
  have habs : |i.1 - j.1| < (M : ℤ) := by
    rw [abs_lt]; omega
  exact hne (Int.eq_zero_of_abs_lt_dvd hd habs)

/-- `[ψ_μ^†, ψ_ν^†]₊ = 0`。 -/
theorem acomm_cre_cre (i j : F.Idx) : F.cre i * F.cre j + F.cre j * F.cre i = 0 := by
  have := acomm_psiDag_psiDag (M := M) K F.hM i.1 j.1 (F.t i.1) (F.t j.1)
    (F.ht i.1) (F.ht j.1) (F.hgam _ i.2) (F.hgam _ j.2) (fun h => F.hbr i.1 j.1 h)
  simpa [cre, acomm] using this

/-- `[ψ_{-μ}, ψ_{-ν}]₊ = 0`。 -/
theorem acomm_ann_ann (i j : F.Idx) : F.ann i * F.ann j + F.ann j * F.ann i = 0 := by
  have := acomm_psi_psi (M := M) K F.hM (-i.1) (-j.1) (F.t (-i.1)) (F.t (-j.1))
    (F.ht _) (F.ht _) (F.gam_neg i.2) (F.gam_neg j.2) (fun h => F.hbr (-i.1) (-j.1) h)
  simpa [ann, acomm] using this

/-- `[ψ_μ^†, ψ_{-ν}]₊ = δ_{μν} I`。原文の `δ^M_{μ+ν,0}` が、`ν → -ν` と
`μ, ν ∈ {1,…,M}` の制限のもとで Kronecker のデルタ `δ_{μν}` になる。 -/
theorem acomm_cre_ann (i j : F.Idx) :
    F.cre i * F.ann j + F.ann j * F.cre i = if i = j then (1 : TensorPow M) else 0 := by
  have h := acomm_psiDag_psi (M := M) K F.hM i.1 (-j.1) (F.t i.1) (F.t (-j.1))
    (F.ht i.1) (F.ht _) (F.hgam _ i.2) (F.gam_neg j.2) (fun h => F.hbr i.1 (-j.1) h)
  rw [acomm] at h
  have hd : deltaMod M (i.1 + -j.1) 0 = if i = j then (1 : ℂ) else 0 := by
    by_cases hij : i = j
    · subst hij
      simp [deltaMod]
    · have := F.not_dvd_sub_of_ne hij
      simp only [deltaMod, sub_zero, if_neg hij]
      rw [if_neg]
      intro hcon
      exact this (by simpa [sub_eq_add_neg] using hcon)
  rw [hd] at h
  simp only [cre, ann]
  rw [h]
  by_cases hij : i = j <;> simp [hij]

/-! ## 原文 `number_operator_idempotent` -/

/-- **原文 `number_operator_idempotent` (1)** の前半: `(ψ_μ^†)^2 = 0`。人手の鎖
`0 = [ψ_μ^†, ψ_μ^†]_+ = ψ_μ^†ψ_μ^† + ψ_μ^†ψ_μ^†` の先は、行 `= 2(ψ_μ^†)^2`（同じ項の和）と「`2 ≠ 0` なので」の 2 つを、
`X + X = O ⇒ X = O`（`matrix_sum_with_itself_zero_implies_zero` の `Mat(2^M, ℂ)` の場合）の 1 段で受ける。 -/
theorem cre_sq (i : F.Idx) : F.cre i * F.cre i = 0 :=
  eq_zero_of_add_self_eq_zero_tensorPow _ (F.acomm_cre_cre i i)
                                              -- `anticommutator_of_psi` の第 1 式（`ν → μ`）と反交換子の定義

/-- **原文 `number_operator_idempotent` (1)** の後半: `(ψ_{-μ})^2 = 0`。前半と同じ形で、第 3 式を添字 `-μ` に使う。 -/
theorem ann_sq (i : F.Idx) : F.ann i * F.ann i = 0 :=
  eq_zero_of_add_self_eq_zero_tensorPow _ (F.acomm_ann_ann i i)
                                              -- `anticommutator_of_psi` の第 3 式（`μ, ν → -μ`）と反交換子の定義

theorem acomm_cre_ann_self (i : F.Idx) :
    F.cre i * F.ann i + F.ann i * F.cre i = 1 := by
  have := F.acomm_cre_ann i i
  simpa using this

/-- **原文 `number_operator_idempotent` (2)**: `ψ_{-μ}ψ_μ^† = I - n_μ`。人手の 2 行の鎖と 1 対 1。 -/
theorem ann_mul_cre (i : F.Idx) : F.ann i * F.cre i = 1 - F.nOp i :=
  calc F.ann i * F.cre i
      = 1 - F.cre i * F.ann i := eq_sub_of_add_eq_tensorPow _ _ _ (F.acomm_cre_ann_self i)
                                              -- `[ψ_μ^†, ψ_{-μ}]_+ = I`（`anticommutator_of_psi`）と行列の加法
    _ = 1 - F.nOp i := rfl                    -- `n_μ` の定義（`def_number_operator`）

/-- **原文 `number_operator_idempotent` (3)**: `n_μ^2 = n_μ`。人手の 8 行の鎖を、各行の操作を一つずつの段に分けた 18 段で書く。
人手の行と段の対応: `n_μ` の定義の行は 1 段、続く結合律の行は 2 段（結合律と、それを右辺から左辺へ）、(2) の行は 1 段、
分配律の行は 7 段（差を符号反転との和へ、左の因子の分配、単位行列、左の因子の符号、右の因子の分配、右の因子の符号、和を差へ）、
`n_μ = ψ_μ^†ψ_{-μ}` の行は 1 段、続く結合律の行は 2 段、(1) の行は 2 段（前半と後半）、零行列との積と差の行は 2 段。 -/
theorem nOp_mul_self (i : F.Idx) : F.nOp i * F.nOp i = F.nOp i :=
  calc F.nOp i * F.nOp i
      = (F.cre i * F.ann i) * (F.cre i * F.ann i) := rfl
                                                        -- `n_μ` の定義
    _ = F.cre i * (F.ann i * (F.cre i * F.ann i)) := mat_mult_associative_tensorPow _ _ _
                                                        -- 行列の積の結合律
    _ = F.cre i * ((F.ann i * F.cre i) * F.ann i) := by
          rw [mat_mult_associative_tensorPow (F.ann i) (F.cre i) (F.ann i)]
                                                        -- 結合律を右辺から左辺へ
    _ = F.cre i * ((1 - F.nOp i) * F.ann i) := by rw [F.ann_mul_cre i]
                                                        -- (2)
    _ = F.cre i * ((1 + (-F.nOp i)) * F.ann i) := by rw [sub_eq_add_neg_tensorPow]
                                                        -- 行列の差は符号反転との和
    _ = F.cre i * (1 * F.ann i + (-F.nOp i) * F.ann i) := by rw [add_mul_matrix_tensorPow]
                                                        -- 行列の積の分配律（左の因子）
    _ = F.cre i * (F.ann i + (-F.nOp i) * F.ann i) := by rw [identity_matrix_mul_tensorPow]
                                                        -- 単位行列は左からの積の単位元
    _ = F.cre i * (F.ann i + (-(F.nOp i * F.ann i))) := by rw [neg_mul_matrix_tensorPow]
                                                        -- 符号反転は左の因子から外へ出る
    _ = F.cre i * F.ann i + F.cre i * (-(F.nOp i * F.ann i)) := mul_add_matrix_tensorPow _ _ _
                                                        -- 行列の積の分配律（右の因子）
    _ = F.cre i * F.ann i + (-(F.cre i * (F.nOp i * F.ann i))) := by rw [mul_neg_matrix_tensorPow]
                                                        -- 符号反転は右の因子から外へ出る
    _ = F.cre i * F.ann i - F.cre i * (F.nOp i * F.ann i) := (sub_eq_add_neg_tensorPow _ _).symm
                                                        -- 行列の差は符号反転との和（右辺から左辺へ）
    _ = F.nOp i - F.cre i * ((F.cre i * F.ann i) * F.ann i) := rfl
                                                        -- `n_μ = ψ_μ^†ψ_{-μ}`
    _ = F.nOp i - F.cre i * (F.cre i * (F.ann i * F.ann i)) := by
          rw [mat_mult_associative_tensorPow (F.cre i) (F.ann i) (F.ann i)]
                                                        -- 結合律
    _ = F.nOp i - (F.cre i * F.cre i) * (F.ann i * F.ann i) := by
          rw [← mat_mult_associative_tensorPow (F.cre i) (F.cre i) (F.ann i * F.ann i)]
                                                        -- 結合律を右辺から左辺へ
    _ = F.nOp i - 0 * (F.ann i * F.ann i) := by rw [F.cre_sq i]
                                                        -- (1) の前半
    _ = F.nOp i - 0 * 0 := by rw [F.ann_sq i]           -- (1) の後半
    _ = F.nOp i - 0 := by rw [zero_matrix_mul_tensorPow]
                                                        -- 零行列との積
    _ = F.nOp i := matrix_sub_zero_matrix_tensorPow _   -- 零行列との差

/-! ## 原文 `number_operators_commute` -/

/-- **原文 `number_operators_commute` Step 1** の結論の形: `XW + WX = O` なら `XW = -(WX)`。 -/
theorem mul_eq_neg_of_acomm_eq_zero (X W : TensorPow M) (h : X * W + W * X = 0) :
    X * W = -(W * X) :=
  eq_neg_of_add_eq_zero_tensorPow (X * W) (W * X) h   -- 和が零行列なら一方は他方の符号反転

/-- **原文 `number_operators_commute` Step 1** の第 2 式（`μ ≠ ν`）: `[ψ_μ^†, ψ_{-ν}]_+ = δ^M_{μ-ν,0} I = 0`。
`acomm_cre_ann` が `δ^M_{μ-ν,0}` を `μ, ν ∈ 𝓘 ⊆ {1,…,M}` の下での `δ_{μν}`（`if i = j`）へ読み替えている。 -/
theorem acomm_cre_ann_eq_zero {i j : F.Idx} (hij : i ≠ j) :
    F.cre i * F.ann j + F.ann j * F.cre i = 0 := by
  rw [F.acomm_cre_ann i j, if_neg hij]                -- `anticommutator_of_psi` の第 2 式と `δ^M_{μ-ν,0} = 0`

/-- **原文 `number_operators_commute` Step 1** の第 3 式（`μ ≠ ν`）: 反交換子の対称性で第 2 式を `(ν, -μ)` へ使う。 -/
theorem acomm_ann_cre_eq_zero {i j : F.Idx} (hij : i ≠ j) :
    F.ann i * F.cre j + F.cre j * F.ann i = 0 :=
  calc F.ann i * F.cre j + F.cre j * F.ann i
      = F.cre j * F.ann i + F.ann i * F.cre j := add_comm_tensorPow _ _
                                                        -- 反交換子の対称性（行列の加法の交換律）
    _ = 0 := F.acomm_cre_ann_eq_zero (Ne.symm hij)      -- 第 2 式を `(ν, -μ)` へ適用し `δ^M_{-μ+ν,0} = 0`

/-- **原文 `number_operators_commute` Step 2 の鎖**: `A ψ_ν^† = -(ψ_ν^† A)` と `A ψ_{-ν} = -(ψ_{-ν} A)`（Step 1）から
`A n_ν = n_ν A`。人手の 6 行を 10 段で書く。人手の行と段の対応: `n_ν` の定義の行は 1 段、`Aψ_ν^† = -ψ_ν^†A` の行は 2 段
（結合律を右辺から左辺へ、仮定）、結合律の行は 2 段（左の因子の符号、結合律）、`Aψ_{-ν} = -ψ_{-ν}A` の行は 1 段、
符号の積と結合律の行は 3 段（右の因子の符号、二重の符号反転、結合律を右辺から左辺へ）、`n_ν` の定義の行は 1 段。 -/
theorem mul_nOp_of_anticommute (A : TensorPow M) (j : F.Idx)
    (hD : A * F.cre j = -(F.cre j * A)) (hP : A * F.ann j = -(F.ann j * A)) :
    A * F.nOp j = F.nOp j * A :=
  calc A * F.nOp j
      = A * (F.cre j * F.ann j) := rfl                  -- `n_ν` の定義
    _ = (A * F.cre j) * F.ann j := (mat_mult_associative_tensorPow _ _ _).symm
                                                        -- 結合律を右辺から左辺へ
    _ = (-(F.cre j * A)) * F.ann j := by rw [hD]        -- `Aψ_ν^† = -ψ_ν^†A`
    _ = -((F.cre j * A) * F.ann j) := neg_mul_matrix_tensorPow _ _
                                                        -- 符号反転は左の因子から外へ出る
    _ = -(F.cre j * (A * F.ann j)) := by rw [mat_mult_associative_tensorPow (F.cre j) A (F.ann j)]
                                                        -- 結合律
    _ = -(F.cre j * (-(F.ann j * A))) := by rw [hP]     -- `Aψ_{-ν} = -ψ_{-ν}A`
    _ = -(-(F.cre j * (F.ann j * A))) := by rw [mul_neg_matrix_tensorPow]
                                                        -- 符号反転は右の因子から外へ出る
    _ = F.cre j * (F.ann j * A) := neg_neg_tensorPow _  -- 符号の積 `(-1)(-1) = 1`（二重の符号反転）
    _ = (F.cre j * F.ann j) * A := (mat_mult_associative_tensorPow _ _ _).symm
                                                        -- 結合律を右辺から左辺へ
    _ = F.nOp j * A := rfl                              -- `n_ν` の定義

/-- **原文 `number_operators_commute` (1)** 前半: `A = ψ_μ^†` で Step 2 の鎖を使う（Step 1 の第 1 式・第 2 式）。 -/
theorem commute_cre_nOp {i j : F.Idx} (hij : i ≠ j) :
    F.cre i * F.nOp j = F.nOp j * F.cre i :=
  F.mul_nOp_of_anticommute (F.cre i) j
    (mul_eq_neg_of_acomm_eq_zero _ _ (F.acomm_cre_cre i j))
    (mul_eq_neg_of_acomm_eq_zero _ _ (F.acomm_cre_ann_eq_zero hij))

/-- **原文 `number_operators_commute` (1)** 後半: `A = ψ_{-μ}` で Step 2 の鎖を使う（Step 1 の第 3 式・第 4 式）。 -/
theorem commute_ann_nOp {i j : F.Idx} (hij : i ≠ j) :
    F.ann i * F.nOp j = F.nOp j * F.ann i :=
  F.mul_nOp_of_anticommute (F.ann i) j
    (mul_eq_neg_of_acomm_eq_zero _ _ (F.acomm_ann_cre_eq_zero hij))
    (mul_eq_neg_of_acomm_eq_zero _ _ (F.acomm_ann_ann i j))

/-- **原文 `number_operators_commute` (2)** の Step 3 の鎖（`μ ≠ ν`）。 -/
theorem nOp_mul_nOp_of_ne {i j : F.Idx} (hij : i ≠ j) :
    F.nOp i * F.nOp j = F.nOp j * F.nOp i :=
  calc F.nOp i * F.nOp j
      = (F.cre i * F.ann i) * F.nOp j := rfl            -- `n_μ` の定義
    _ = F.cre i * (F.ann i * F.nOp j) := mat_mult_associative_tensorPow _ _ _
                                                        -- 結合律
    _ = F.cre i * (F.nOp j * F.ann i) := by rw [F.commute_ann_nOp hij]
                                                        -- (1) を `A = ψ_{-μ}` へ適用
    _ = (F.cre i * F.nOp j) * F.ann i := (mat_mult_associative_tensorPow _ _ _).symm
                                                        -- 結合律を右辺から左辺へ
    _ = (F.nOp j * F.cre i) * F.ann i := by rw [F.commute_cre_nOp hij]
                                                        -- (1) を `A = ψ_μ^†` へ適用
    _ = F.nOp j * (F.cre i * F.ann i) := mat_mult_associative_tensorPow _ _ _
                                                        -- 結合律
    _ = F.nOp j * F.nOp i := rfl                        -- `n_μ` の定義

/-- **原文 `number_operators_commute` (2)**: `n_μ n_ν = n_ν n_μ`。人手は `μ ≠ ν` について述べる。
`μ = ν` は両辺が同じ行列なので自明（`Commute.refl`）で、使う側の型のために足している。 -/
theorem commute_nOp_nOp (i j : F.Idx) : Commute (F.nOp i) (F.nOp j) := by
  by_cases hij : i = j
  · subst hij; exact Commute.refl _
  · exact F.nOp_mul_nOp_of_ne hij

end FermiSetup

end Ising2D
