/-
# 数演算子の同時固有空間分解（具体版）

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/integer_momentum_route_not_adopted.ts` へ
退避した次のものである（整数運動量の経路を本文から外したため）。本ファイルはその形式化の記録として残す。

* もと `eigenvalues_of_V_007_claim_trace_of_number_operator_product`（ラベル `trace_of_number_operator_product`）
* もと `eigenvalues_of_V_008_claim_joint_eigenspace_decomposition`（ラベル `joint_eigenspace_decomposition`）

必要十分版は `Ising2D/NecSuf/JointEigenspace.lean`。本ファイルの主定理は、参照用ノートの人手証明の鎖を
`Mat(2^M, ℂ)`（`TensorPow M`）の具体版の法則で一段ずつたどる。必要十分版の特殊化として得られることは
導出 `ClaimJointEigenspaceDecompositionFromNecSuf.lean` だけが述べ、本ファイルはそれも必要十分版も import しない。

## 添字づけ

人手証明の `e ∈ {0,1}`・`ε ∈ {0,1}^𝓘` は「`e = 1` となる添字の集合 `T`」と同じデータなので、
Lean では `T : Finset 𝓘` で添字づける（`ε_μ = 1 ⟺ μ ∈ T`）。`ε : 𝓘 → Bool` の形も `Qproj'` として与える。
人手証明の「相異なる `μ_1, …, μ_k ∈ 𝓘`」は `𝓘` の有限部分集合 `s`（`k = |s|`）で表す。

## 積の順序

人手証明は「因子は互いに可換なので積の順序は問わない」と述べる。Lean では非可換な `TensorPow M` に
`Finset.prod` が無いので、可換性の証明を引数に取る `Finset.noncommProd` で `∏_{μ∈s}` を書く。
その可換性は人手証明 Step 0 の末尾（`R_μ^{(e)}` と `R_ν^{(e')}` は可換）である。
-/
import Ising2D.RoutesNotAdopted.IntegerMomentum.DefinitionNumberOperator
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.ClaimTensorPowTraceIsCyclic
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.ClaimTraceOfSumOverBinaryWords
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowCommutingWithDifference
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowMatrixDifferenceZeroIffEqual
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowMatrixPlusDifferenceCancels
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowNegationIsScalarMultipleByMinusOne
import Mathlib.Data.Finset.NoncommProd
import Mathlib.Data.Nat.Choose.Sum

namespace Ising2D

open Matrix

namespace FermiSetup

variable {M : ℕ} {K : IsingConst} (F : FermiSetup M K)

/-! ## 記号 `R_μ^{(e)}`（原文 `trace_of_number_operator_product`） -/

/-- **原文 `trace_of_number_operator_product` の記号**: `R_μ^{(1)} := n_μ`、`R_μ^{(0)} := I - n_μ`。
指数 `e` は添字の集合 `T` で与える（`e = 1 ⟺ μ ∈ T`）。 -/
noncomputable def numFactor (T : Finset F.Idx) (i : F.Idx) : TensorPow M :=
  if i ∈ T then F.nOp i else 1 - F.nOp i

theorem numFactor_of_mem {T : Finset F.Idx} {i : F.Idx} (h : i ∈ T) :
    F.numFactor T i = F.nOp i := if_pos h

theorem numFactor_of_notMem {T : Finset F.Idx} {i : F.Idx} (h : i ∉ T) :
    F.numFactor T i = 1 - F.nOp i := if_neg h

/-! ## 原文 `joint_eigenspace_decomposition` Step 0（1 つの添字についての関係） -/

/-- Step 0 の各行が使う「分配律と、単位行列との積」: `n_μ(I - n_μ) = n_μ - n_μ^2`。 -/
theorem nOp_mul_one_sub_nOp_eq (i : F.Idx) :
    F.nOp i * (1 - F.nOp i) = F.nOp i - F.nOp i * F.nOp i :=
  calc F.nOp i * (1 - F.nOp i)
      = F.nOp i * (1 + (-F.nOp i)) := by rw [sub_eq_add_neg_tensorPow]
                                                  -- 行列の差は符号反転との和
    _ = F.nOp i * 1 + F.nOp i * (-F.nOp i) := mul_add_matrix_tensorPow _ _ _
                                                  -- 分配律
    _ = F.nOp i + F.nOp i * (-F.nOp i) := by rw [mul_identity_matrix_tensorPow]
                                                  -- 単位行列との積
    _ = F.nOp i + (-(F.nOp i * F.nOp i)) := by rw [mul_neg_matrix_tensorPow]
                                                  -- 符号反転は右の因子から外へ出る
    _ = F.nOp i - F.nOp i * F.nOp i := (sub_eq_add_neg_tensorPow _ _).symm
                                                  -- 行列の差は符号反転との和（右辺から左辺へ）

/-- Step 0 の各行が使う「分配律と、単位行列との積」: `(I - n_μ)n_μ = n_μ - n_μ^2`。 -/
theorem one_sub_nOp_mul_nOp_eq (i : F.Idx) :
    (1 - F.nOp i) * F.nOp i = F.nOp i - F.nOp i * F.nOp i :=
  calc (1 - F.nOp i) * F.nOp i
      = (1 + (-F.nOp i)) * F.nOp i := by rw [sub_eq_add_neg_tensorPow]
                                                  -- 行列の差は符号反転との和
    _ = 1 * F.nOp i + (-F.nOp i) * F.nOp i := add_mul_matrix_tensorPow _ _ _
                                                  -- 分配律
    _ = F.nOp i + (-F.nOp i) * F.nOp i := by rw [identity_matrix_mul_tensorPow]
                                                  -- 単位行列との積
    _ = F.nOp i + (-(F.nOp i * F.nOp i)) := by rw [neg_mul_matrix_tensorPow]
                                                  -- 符号反転は左の因子から外へ出る
    _ = F.nOp i - F.nOp i * F.nOp i := (sub_eq_add_neg_tensorPow _ _).symm
                                                  -- 行列の差は符号反転との和（右辺から左辺へ）

/-- **Step 0 の第 1 式**: `R_μ^{(1)}R_μ^{(1)} = R_μ^{(1)}`。 -/
theorem nOp_mul_nOp_eq (i : F.Idx) : F.nOp i * F.nOp i = F.nOp i :=
  F.nOp_mul_self i                                -- `number_operator_idempotent` (3)

/-- **Step 0 の第 3 式**: `R_μ^{(1)}R_μ^{(0)} = n_μ(I - n_μ) = 0`。 -/
theorem nOp_mul_one_sub_nOp (i : F.Idx) : F.nOp i * (1 - F.nOp i) = 0 :=
  calc F.nOp i * (1 - F.nOp i)
      = F.nOp i - F.nOp i * F.nOp i := F.nOp_mul_one_sub_nOp_eq i
                                                  -- 分配律と、単位行列との積
    _ = F.nOp i - F.nOp i := by rw [F.nOp_mul_self i]
                                                  -- `n_μ^2 = n_μ`
    _ = 0 := (matrix_sub_eq_zero_iff_tensorPow _ _).2 rfl
                                                  -- 加法の逆元

/-- **Step 0 の第 4 式**: `R_μ^{(0)}R_μ^{(1)} = (I - n_μ)n_μ = 0`。 -/
theorem one_sub_nOp_mul_nOp (i : F.Idx) : (1 - F.nOp i) * F.nOp i = 0 :=
  calc (1 - F.nOp i) * F.nOp i
      = F.nOp i - F.nOp i * F.nOp i := F.one_sub_nOp_mul_nOp_eq i
                                                  -- 分配律と、単位行列との積
    _ = F.nOp i - F.nOp i := by rw [F.nOp_mul_self i]
                                                  -- `n_μ^2 = n_μ`
    _ = 0 := (matrix_sub_eq_zero_iff_tensorPow _ _).2 rfl
                                                  -- 加法の逆元

/-- 分配律と、単位行列との積: `A(I - B) = A - AB`。 -/
theorem mul_one_sub_eq_tensorPow (A B : TensorPow M) : A * (1 - B) = A - A * B :=
  calc A * (1 - B)
      = A * (1 + (-B)) := by rw [sub_eq_add_neg_tensorPow]
                                                  -- 行列の差は符号反転との和
    _ = A * 1 + A * (-B) := mul_add_matrix_tensorPow _ _ _
                                                  -- 分配律
    _ = A + A * (-B) := by rw [mul_identity_matrix_tensorPow]
                                                  -- 単位行列との積
    _ = A + (-(A * B)) := by rw [mul_neg_matrix_tensorPow]
                                                  -- 符号反転は右の因子から外へ出る
    _ = A - A * B := (sub_eq_add_neg_tensorPow _ _).symm
                                                  -- 行列の差は符号反転との和（右辺から左辺へ）

/-- 分配律と、単位行列との積: `(I - B)A = A - BA`。 -/
theorem one_sub_mul_eq_tensorPow (A B : TensorPow M) : (1 - B) * A = A - B * A :=
  calc (1 - B) * A
      = (1 + (-B)) * A := by rw [sub_eq_add_neg_tensorPow]
                                                  -- 行列の差は符号反転との和
    _ = 1 * A + (-B) * A := add_mul_matrix_tensorPow _ _ _
                                                  -- 分配律
    _ = A + (-B) * A := by rw [identity_matrix_mul_tensorPow]
                                                  -- 単位行列との積
    _ = A + (-(B * A)) := by rw [neg_mul_matrix_tensorPow]
                                                  -- 符号反転は左の因子から外へ出る
    _ = A - B * A := (sub_eq_add_neg_tensorPow _ _).symm
                                                  -- 行列の差は符号反転との和（右辺から左辺へ）

/-- **Step 0 の第 2 式**: `R_μ^{(0)}R_μ^{(0)} = (I - n_μ)^2 = I - n_μ`。人手の 5 行と対応する
（人手の `2n_μ` は `n_μ + n_μ` と書く）。 -/
theorem one_sub_nOp_mul_self (i : F.Idx) : (1 - F.nOp i) * (1 - F.nOp i) = 1 - F.nOp i :=
  calc (1 - F.nOp i) * (1 - F.nOp i)
      = (1 - F.nOp i) - (1 - F.nOp i) * F.nOp i := mul_one_sub_eq_tensorPow _ _
                                                  -- 分配律と、単位行列との積（右の因子）
    _ = (1 - F.nOp i) - (F.nOp i - F.nOp i * F.nOp i) := by rw [F.one_sub_nOp_mul_nOp_eq i]
                                                  -- 分配律と、単位行列との積（左の因子）
    _ = 1 - (F.nOp i + F.nOp i) + F.nOp i * F.nOp i := by abel
                                                  -- 人手の行 `= I - 2n_μ + n_μ^2`（加法の結合と交換）
    _ = 1 - (F.nOp i + F.nOp i) + F.nOp i := by rw [F.nOp_mul_self i]
                                                  -- `n_μ^2 = n_μ`
    _ = 1 - F.nOp i := by abel                    -- `-2n_μ + n_μ = -n_μ`

/-- **Step 0 の第 5 式**: `R_μ^{(1)} + R_μ^{(0)} = n_μ + (I - n_μ) = I`。 -/
theorem nOp_add_one_sub_nOp (i : F.Idx) : F.nOp i + (1 - F.nOp i) = 1 :=
  add_sub_cancel_tensorPow _ _                    -- `n_μ + (-n_μ) = 0` と零元との和

/-- Step 0 の冪等性を `R_μ^{(e)}` の形で: `R_μ^{(e)}R_μ^{(e)} = R_μ^{(e)}`（第 1 式・第 2 式）。 -/
theorem numFactor_mul_self (T : Finset F.Idx) (i : F.Idx) :
    F.numFactor T i * F.numFactor T i = F.numFactor T i := by
  by_cases h : i ∈ T
  · rw [F.numFactor_of_mem h]; exact F.nOp_mul_nOp_eq i               -- 第 1 式
  · rw [F.numFactor_of_notMem h]; exact F.one_sub_nOp_mul_self i      -- 第 2 式

/-- Step 0 の直交性を `R_μ^{(e)}` の形で: `e ≠ e'` なら `R_μ^{(e)}R_μ^{(e')} = 0`（第 3 式・第 4 式）。 -/
theorem numFactor_mul_numFactor_of_ne {T T' : Finset F.Idx} {i : F.Idx} (hne : ¬(i ∈ T ↔ i ∈ T')) :
    F.numFactor T i * F.numFactor T' i = 0 := by
  by_cases hT : i ∈ T
  · have hT' : i ∉ T' := fun h => hne ⟨fun _ => h, fun _ => hT⟩
    rw [F.numFactor_of_mem hT, F.numFactor_of_notMem hT']
    exact F.nOp_mul_one_sub_nOp i                                    -- 第 3 式
  · have hT' : i ∈ T' := by
      by_contra h
      exact hne ⟨fun h' => absurd h' hT, fun h' => absurd h' h⟩
    rw [F.numFactor_of_notMem hT, F.numFactor_of_mem hT']
    exact F.one_sub_nOp_mul_nOp i                                    -- 第 4 式

/-- 単位行列は任意の行列と可換（Step 0 末尾の「`I` は任意の行列と可換」）。 -/
theorem identity_commute_tensorPow (A : TensorPow M) : Commute (1 : TensorPow M) A :=
  (identity_matrix_mul_tensorPow A).trans (mul_identity_matrix_tensorPow A).symm

/-- `X` が `n_ν` と可換なら `I - n_ν` とも可換（単位行列とも可換であることと分配律）。 -/
theorem commute_one_sub_nOp_of_commute {X : TensorPow M} {j : F.Idx} (h : Commute X (F.nOp j)) :
    Commute X (1 - F.nOp j) :=
  mul_sub_eq_sub_mul_of_commute_tensorPow X 1 (F.nOp j) (identity_commute_tensorPow X).symm h

/-- **Step 0 の末尾**: `R_μ^{(e)}` と `R_ν^{(e')}` は可換（`number_operators_commute` (2) と、`I` が任意の行列と可換なこと）。 -/
theorem commute_numFactor (T T' : Finset F.Idx) (i j : F.Idx) :
    Commute (F.numFactor T i) (F.numFactor T' j) := by
  have h1 : Commute (F.nOp i) (F.nOp j) := F.commute_nOp_nOp i j
  have h2 : Commute (F.nOp i) (1 - F.nOp j) := F.commute_one_sub_nOp_of_commute h1
  have h3 : Commute (1 - F.nOp i) (F.nOp j) := (F.commute_one_sub_nOp_of_commute h1.symm).symm
  have h4 : Commute (1 - F.nOp i) (1 - F.nOp j) := F.commute_one_sub_nOp_of_commute h3
  unfold numFactor
  split <;> split <;> assumption

/-! ## `Q_ε` とその部分積 -/

/-- 添字の有限集合 `s ⊆ 𝓘` にわたる積 `∏_{μ∈s} R_μ^{(e_μ)}`（`e_μ = 1 ⟺ μ ∈ T`）。
`trace_of_number_operator_product` の `R_{μ_1}^{(e_1)}⋯R_{μ_k}^{(e_k)}` は `s = {μ_1,…,μ_k}` の場合である。 -/
noncomputable def QprojOn (s T : Finset F.Idx) : TensorPow M :=
  s.noncommProd (F.numFactor T) fun i _ j _ _ => F.commute_numFactor T T i j

/-- **原文 `joint_eigenspace_decomposition` の `Q_ε`**: `Q_T = ∏_{μ∈𝓘} R_μ^{(ε_μ)}`。 -/
noncomputable def Qproj (T : Finset F.Idx) : TensorPow M := F.QprojOn Finset.univ T

/-- `ε : 𝓘 → Bool` の形（人手証明の記法に合わせた版）。 -/
noncomputable def Qproj' (ε : F.Idx → Bool) : TensorPow M :=
  F.Qproj (Finset.univ.filter fun i => ε i)

theorem Qproj'_eq (ε : F.Idx → Bool) :
    F.Qproj' ε = F.Qproj (Finset.univ.filter fun i => ε i) := rfl

/-- 空の積は `I`（`trace_of_number_operator_product` の「`k = 0` のときは空の積を `I` と読み」）。 -/
theorem QprojOn_empty (T : Finset F.Idx) : F.QprojOn ∅ T = 1 :=
  Finset.noncommProd_empty _ _

/-- 積から 1 つの因子を左へ取り出す。 -/
theorem QprojOn_insert {j : F.Idx} {s : Finset F.Idx} (hj : j ∉ s) (T : Finset F.Idx) :
    F.QprojOn (insert j s) T = F.numFactor T j * F.QprojOn s T :=
  Finset.noncommProd_insert_of_notMem _ _ _ _ hj

/-- 因子の可換性により、添字 `ν` の因子を左端へ移す。 -/
theorem numFactor_mul_QprojOn_erase {s : Finset F.Idx} {ν : F.Idx} (hν : ν ∈ s) (T : Finset F.Idx) :
    F.numFactor T ν * F.QprojOn (s.erase ν) T = F.QprojOn s T :=
  Finset.mul_noncommProd_erase _ hν _ _

/-- `s` のどの因子とも可換な行列は、積とも可換。 -/
theorem commute_QprojOn {X : TensorPow M} {s T : Finset F.Idx}
    (h : ∀ i ∈ s, Commute X (F.numFactor T i)) : Commute X (F.QprojOn s T) :=
  Finset.noncommProd_commute _ _ _ _ h

/-- 積は `s` の外の `T` の中身に依らない。 -/
theorem QprojOn_congr {s T T' : Finset F.Idx} (h : ∀ i ∈ s, (i ∈ T ↔ i ∈ T')) :
    F.QprojOn s T = F.QprojOn s T' :=
  Finset.noncommProd_congr rfl (fun i hi => by
    by_cases hT : i ∈ T
    · rw [F.numFactor_of_mem hT, F.numFactor_of_mem ((h i hi).1 hT)]
    · rw [F.numFactor_of_notMem hT, F.numFactor_of_notMem (fun hT' => hT ((h i hi).2 hT'))]) _

/-- 交わらない `s, t` の積は、`s` の積と `t` の積の積（因子の可換性）。 -/
theorem QprojOn_union {s t : Finset F.Idx} (hst : Disjoint s t) (T : Finset F.Idx) :
    F.QprojOn (s ∪ t) T = F.QprojOn s T * F.QprojOn t T :=
  Finset.noncommProd_union_of_disjoint hst _ _

/-! ## 原文 `joint_eigenspace_decomposition` (1) -/

/-- **原文 (1) 後半**（`s` の上の部分積で）: `Q^2 = Q`。人手の鎖「因子の可換性 → 各因子へ Step 0 の冪等性」を、
因子を 1 つずつ取り出す帰納法で書く。 -/
theorem QprojOn_mul_self (s T : Finset F.Idx) :
    F.QprojOn s T * F.QprojOn s T = F.QprojOn s T := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [F.QprojOn_empty]; exact identity_matrix_mul_tensorPow 1
  | insert j s hj ih =>
      have hcomm : Commute (F.numFactor T j) (F.QprojOn s T) :=
        F.commute_QprojOn fun i _ => F.commute_numFactor T T j i
      rw [F.QprojOn_insert hj]
      calc F.numFactor T j * F.QprojOn s T * (F.numFactor T j * F.QprojOn s T)
          = F.numFactor T j * (F.QprojOn s T * (F.numFactor T j * F.QprojOn s T)) :=
            mat_mult_associative_tensorPow _ _ _       -- 結合律
        _ = F.numFactor T j * ((F.QprojOn s T * F.numFactor T j) * F.QprojOn s T) := by
            rw [mat_mult_associative_tensorPow (F.QprojOn s T)]
                                                        -- 結合律を右辺から左辺へ
        _ = F.numFactor T j * ((F.numFactor T j * F.QprojOn s T) * F.QprojOn s T) := by
            rw [hcomm.eq]                               -- 因子の可換性
        _ = F.numFactor T j * (F.numFactor T j * (F.QprojOn s T * F.QprojOn s T)) := by
            rw [mat_mult_associative_tensorPow (F.numFactor T j)]
                                                        -- 結合律
        _ = (F.numFactor T j * F.numFactor T j) * (F.QprojOn s T * F.QprojOn s T) :=
            (mat_mult_associative_tensorPow _ _ _).symm -- 結合律を右辺から左辺へ
        _ = F.numFactor T j * F.QprojOn s T := by
            rw [F.numFactor_mul_self T j, ih]           -- Step 0 の冪等性と帰納法の仮定

/-- **原文 (1) 後半**: `Q_ε^2 = Q_ε`。 -/
theorem Qproj_mul_self (T : Finset F.Idx) : F.Qproj T * F.Qproj T = F.Qproj T :=
  F.QprojOn_mul_self _ _

/-- **原文 (1) 前半**: `ε ≠ ε'` なら `Q_ε Q_{ε'} = 0`。人手の鎖「添字 `ν` の 2 因子を隣接させる →
Step 0 の直交性 → 零行列との積」と 1 対 1。人手は添字 `ν` の 2 因子を積の右端に置くが、Lean では
`numFactor_mul_QprojOn_erase` で左端に置くので、零行列との積は左からの積 `0·(PP')` になる。 -/
theorem Qproj_mul_Qproj_of_ne {T T' : Finset F.Idx} (h : T ≠ T') :
    F.Qproj T * F.Qproj T' = 0 := by
  classical
  obtain ⟨ν, hν⟩ : ∃ ν : F.Idx, ¬(ν ∈ T ↔ ν ∈ T') := by
    by_contra hc
    push Not at hc
    exact h (Finset.ext fun ν => hc ν)
  have hmem : ν ∈ (Finset.univ : Finset F.Idx) := Finset.mem_univ ν
  set P := F.QprojOn (Finset.univ.erase ν) T
  set P' := F.QprojOn (Finset.univ.erase ν) T'
  have hcomm : Commute P (F.numFactor T' ν) :=
    (F.commute_QprojOn fun i _ => F.commute_numFactor T' T ν i).symm
  calc F.Qproj T * F.Qproj T'
      = (F.numFactor T ν * P) * (F.numFactor T' ν * P') := by
        rw [F.numFactor_mul_QprojOn_erase hmem T, F.numFactor_mul_QprojOn_erase hmem T']; rfl
                                                        -- 添字 `ν` の因子を左端へ
    _ = F.numFactor T ν * (P * (F.numFactor T' ν * P')) := mat_mult_associative_tensorPow _ _ _
                                                        -- 結合律
    _ = F.numFactor T ν * ((P * F.numFactor T' ν) * P') := by
        rw [mat_mult_associative_tensorPow P]           -- 結合律を右辺から左辺へ
    _ = F.numFactor T ν * ((F.numFactor T' ν * P) * P') := by rw [hcomm.eq]
                                                        -- 因子の可換性で添字 `ν` の 2 因子を隣接させる
    _ = F.numFactor T ν * (F.numFactor T' ν * (P * P')) := by
        rw [mat_mult_associative_tensorPow (F.numFactor T' ν)]
                                                        -- 結合律
    _ = (F.numFactor T ν * F.numFactor T' ν) * (P * P') := (mat_mult_associative_tensorPow _ _ _).symm
                                                        -- 結合律を右辺から左辺へ
    _ = 0 * (P * P') := by rw [F.numFactor_mul_numFactor_of_ne hν]
                                                        -- `ε_ν ≠ ε'_ν` と Step 0 の直交性
    _ = 0 := zero_matrix_mul_tensorPow _               -- 零行列との積

/-! ## 原文 `joint_eigenspace_decomposition` (2) -/

/-- Step 0 の第 5 式から、因子 `R_μ^{(1)} + R_μ^{(0)}` どうしは可換（どれも `I`）。 -/
theorem commute_nOp_add_one_sub_nOp (i j : F.Idx) :
    Commute (F.nOp i + (1 - F.nOp i)) (F.nOp j + (1 - F.nOp j)) := by
  rw [F.nOp_add_one_sub_nOp i, F.nOp_add_one_sub_nOp j]

/-- **原文 Step 2 の「有限積を分配律で展開」**: `∏_{μ∈s}(R_μ^{(1)} + R_μ^{(0)}) = ∑_{T⊆s} ∏_{μ∈s} R_μ^{(e_μ)}`。
展開して現れる項は、各 `μ ∈ s` について `R_μ^{(1)}` と `R_μ^{(0)}` のどちらを選ぶかに 1 対 1 に対応する。
`s` に因子を 1 つずつ足す帰納法で書く。 -/
theorem noncommProd_nOp_add_one_sub_nOp_expand (s : Finset F.Idx) :
    s.noncommProd (fun i => F.nOp i + (1 - F.nOp i))
        (fun i _ j _ _ => F.commute_nOp_add_one_sub_nOp i j)
      = ∑ T ∈ s.powerset, F.QprojOn s T := by
  classical
  induction s using Finset.induction_on with
  | empty =>
      rw [Finset.noncommProd_empty, Finset.powerset_empty, Finset.sum_singleton, F.QprojOn_empty]
  | insert j s hj ih =>
      rw [Finset.noncommProd_insert_of_notMem _ _ _ _ hj, ih, Finset.sum_powerset_insert hj]
      have h0 : ∀ T ∈ s.powerset, F.QprojOn (insert j s) T = (1 - F.nOp j) * F.QprojOn s T := by
        intro T hT
        rw [F.QprojOn_insert hj, F.numFactor_of_notMem (fun h => hj (Finset.mem_powerset.1 hT h))]
      have h1 : ∀ T ∈ s.powerset, F.QprojOn (insert j s) (insert j T) = F.nOp j * F.QprojOn s T := by
        intro T _
        rw [F.QprojOn_insert hj, F.numFactor_of_mem (Finset.mem_insert_self j T)]
        congr 1
        refine F.QprojOn_congr fun i hi => ?_
        have hij : i ≠ j := fun h => hj (h ▸ hi)
        simp [Finset.mem_insert, hij]
      rw [Finset.sum_congr rfl h0, Finset.sum_congr rfl h1]
      calc (F.nOp j + (1 - F.nOp j)) * ∑ T ∈ s.powerset, F.QprojOn s T
          = F.nOp j * ∑ T ∈ s.powerset, F.QprojOn s T
              + (1 - F.nOp j) * ∑ T ∈ s.powerset, F.QprojOn s T :=
            add_mul_matrix_tensorPow _ _ _              -- 分配律
        _ = ∑ T ∈ s.powerset, F.nOp j * F.QprojOn s T
              + ∑ T ∈ s.powerset, (1 - F.nOp j) * F.QprojOn s T := by
            rw [Finset.mul_sum, Finset.mul_sum]         -- 有限和への分配律
        _ = ∑ T ∈ s.powerset, (1 - F.nOp j) * F.QprojOn s T
              + ∑ T ∈ s.powerset, F.nOp j * F.QprojOn s T := add_comm_tensorPow _ _
                                                        -- 行列の和の交換律

/-- **原文 (2)**: `∑_ε Q_ε = I`。人手の鎖 `I = ∏(R^{(1)} + R^{(0)}) = ∑_ε ∏ R^{(ε_μ)} = ∑_ε Q_ε` を右辺から読む。 -/
theorem sum_Qproj : ∑ T : Finset F.Idx, F.Qproj T = 1 := by
  classical
  calc ∑ T : Finset F.Idx, F.Qproj T
      = ∑ T ∈ (Finset.univ : Finset F.Idx).powerset, F.QprojOn Finset.univ T := by
        rw [Finset.powerset_univ]; rfl                  -- `Q_ε` の定義（`{0,1}^𝓘` は `𝓘` の部分集合の全体）
    _ = (Finset.univ : Finset F.Idx).noncommProd (fun i => F.nOp i + (1 - F.nOp i))
          (fun i _ j _ _ => F.commute_nOp_add_one_sub_nOp i j) :=
        (F.noncommProd_nOp_add_one_sub_nOp_expand _).symm
                                                        -- 有限積を分配律で展開
    _ = (1 : TensorPow M) ^ (Finset.univ : Finset F.Idx).card :=
        Finset.noncommProd_eq_pow_card _ _ _ 1 fun i _ => F.nOp_add_one_sub_nOp i
                                                        -- Step 0 の `R_μ^{(1)} + R_μ^{(0)} = I` を各因子に代入
    _ = 1 := one_pow _                                  -- 単位行列の積は単位行列

/-! ## 原文 `joint_eigenspace_decomposition` (3) -/

/-- **原文 (3)**: `n_ν Q_ε = ε_ν Q_ε`。人手の鎖「`n_ν` を添字 `ν` の因子の隣へ → 二つの場合 → `Q_ε` の定義」と 1 対 1。 -/
theorem nOp_mul_Qproj (ν : F.Idx) (T : Finset F.Idx) :
    F.nOp ν * F.Qproj T = (if ν ∈ T then (1 : ℂ) else 0) • F.Qproj T := by
  classical
  have hmem : ν ∈ (Finset.univ : Finset F.Idx) := Finset.mem_univ ν
  set P := F.QprojOn (Finset.univ.erase ν) T
  have hfac : F.nOp ν * F.numFactor T ν = (if ν ∈ T then (1 : ℂ) else 0) • F.numFactor T ν := by
    by_cases hT : ν ∈ T
    · rw [if_pos hT, F.numFactor_of_mem hT, one_smul_tensorPow]
      exact F.nOp_mul_nOp_eq ν                          -- `ε_ν = 1`: Step 0 の冪等性
    · rw [if_neg hT, F.numFactor_of_notMem hT, zero_smul_tensorPow]
      exact F.nOp_mul_one_sub_nOp ν                     -- `ε_ν = 0`: Step 0 の直交性
  calc F.nOp ν * F.Qproj T
      = F.nOp ν * (F.numFactor T ν * P) := by
        rw [F.numFactor_mul_QprojOn_erase hmem T]; rfl  -- `Q_ε` の定義と因子の可換性
    _ = (F.nOp ν * F.numFactor T ν) * P := (mat_mult_associative_tensorPow _ _ _).symm
                                                        -- 結合律を右辺から左辺へ
    _ = ((if ν ∈ T then (1 : ℂ) else 0) • F.numFactor T ν) * P := by rw [hfac]
                                                        -- 上の二つの場合
    _ = (if ν ∈ T then (1 : ℂ) else 0) • (F.numFactor T ν * P) := smul_mul_matrix_tensorPow _ _ _
                                                        -- スカラー倍は積の外へ出る
    _ = (if ν ∈ T then (1 : ℂ) else 0) • F.Qproj T := by
        rw [F.numFactor_mul_QprojOn_erase hmem T]; rfl  -- `Q_ε` の定義

/-! ## 原文 `trace_of_number_operator_product` -/

/-- `|𝓘| ≤ M`（`𝓘 ⊆ {1,…,M}` から）。原文が `2^{M-m}` と書けることの根拠。 -/
theorem card_I_le : F.I.card ≤ M := by
  have hsub : F.I ⊆ Finset.Icc (1 : ℤ) (M : ℤ) := by
    intro μ hμ
    exact Finset.mem_Icc.2 ⟨F.hIlow μ hμ, F.hIhigh μ hμ⟩
  have := Finset.card_le_card hsub
  simpa using this

/-- 添字型 `𝓘` の元の個数は `m = |𝓘|`。 -/
theorem card_univ_Idx : (Finset.univ : Finset F.Idx).card = F.I.card := by
  rw [Finset.card_univ]
  exact Fintype.card_coe _

/-- 相異なる `μ_1, …, μ_k ∈ 𝓘` の個数 `k` は `M` 以下（`k ≤ m ≤ M`）。`2^{M-k}` が書けることの根拠。 -/
theorem card_le_M (s : Finset F.Idx) : s.card ≤ M := by
  have h := Finset.card_le_card (Finset.subset_univ s)
  rw [F.card_univ_Idx] at h
  exact h.trans F.card_I_le

/-- 行列の差のトレースは、トレースの差（トレースの線型性 `trace_basic_properties` (1) を `α = 1`, `β = -1` で）。 -/
theorem trace_sub_tensorPow (A B : TensorPow M) : (A - B).trace = A.trace - B.trace :=
  calc (A - B).trace
      = (A + (-B)).trace := by rw [sub_eq_add_neg_tensorPow]
                                                        -- 行列の差は符号反転との和
    _ = ((1 : ℂ) • A + (-1 : ℂ) • B).trace := by rw [one_smul_tensorPow, neg_eq_neg_one_smul_tensorPow]
                                                        -- `1` 倍と、符号反転は `-1` 倍
    _ = 1 * A.trace + (-1) * B.trace := tensorPow_trace_linear _ _ _ _
                                                        -- トレースの線型性
    _ = A.trace - B.trace := by ring                    -- 複素数の四則演算

/-- `ψ_{-ν}`（`ν ∉ s`）は、`s` の上の積と可換（`number_operators_commute` (1) と、`I` との可換性と分配律）。 -/
theorem commute_ann_QprojOn {s : Finset F.Idx} {j : F.Idx} (hj : j ∉ s) (T : Finset F.Idx) :
    Commute (F.ann j) (F.QprojOn s T) := by
  refine F.commute_QprojOn fun i hi => ?_
  have hji : j ≠ i := fun h => hj (h ▸ hi)
  have h : Commute (F.ann j) (F.nOp i) := F.commute_ann_nOp hji
  by_cases hT : i ∈ T
  · rw [F.numFactor_of_mem hT]; exact h
  · rw [F.numFactor_of_notMem hT]; exact F.commute_one_sub_nOp_of_commute h

/-- `n_ν`（`ν ∉ s`）は、`s` の上の積と可換（`number_operators_commute` (2)）。 -/
theorem commute_nOp_QprojOn (j : F.Idx) (s T : Finset F.Idx) :
    Commute (F.nOp j) (F.QprojOn s T) :=
  F.commute_QprojOn fun i _ => by
    by_cases hT : i ∈ T
    · rw [F.numFactor_of_mem hT]; exact F.commute_nOp_nOp j i
    · rw [F.numFactor_of_notMem hT]
      exact F.commute_one_sub_nOp_of_commute (F.commute_nOp_nOp j i)

/-- **原文 `trace_of_number_operator_product` 帰納段階の最初の鎖**（`P` は `μ_1` を含まない添字の積）:
`tr(n_{μ_1}P) = tr(P) - tr(n_{μ_1}P)`。人手の 7 行と 1 対 1。 -/
theorem trace_nOp_mul_QprojOn_eq {s : Finset F.Idx} {j : F.Idx} (hj : j ∉ s) (T : Finset F.Idx) :
    (F.nOp j * F.QprojOn s T).trace
      = (F.QprojOn s T).trace - (F.nOp j * F.QprojOn s T).trace := by
  set P := F.QprojOn s T
  have haP : F.ann j * P = P * F.ann j := (F.commute_ann_QprojOn hj T).eq
  have hnP : F.nOp j * P = P * F.nOp j := (F.commute_nOp_QprojOn j s T).eq
  calc (F.nOp j * P).trace
      = (F.cre j * (F.ann j * P)).trace := by
        rw [F.nOp_def, mat_mult_associative_tensorPow]  -- `n_{μ_1}` の定義
    _ = ((F.ann j * P) * F.cre j).trace := tensorPow_trace_cyclic _ _
                                                        -- 巡回性（`A = ψ_{μ_1}^†`, `B = ψ_{-μ_1}P`）
    _ = (P * (F.ann j * F.cre j)).trace := by
        rw [haP, mat_mult_associative_tensorPow]        -- `ψ_{-μ_1}` と `P` が可換
    _ = (P * (1 - F.nOp j)).trace := by rw [F.ann_mul_cre j]
                                                        -- `number_operator_idempotent` (2)
    _ = (P - P * F.nOp j).trace := by rw [mul_one_sub_eq_tensorPow]
                                                        -- 分配律と単位行列の性質
    _ = P.trace - (P * F.nOp j).trace := trace_sub_tensorPow _ _
                                                        -- トレースの線型性
    _ = P.trace - (F.nOp j * P).trace := by rw [hnP]    -- `n_{μ_1}` と `P` が可換

/-- 帰納段階の「直前の等式を移項」: `2 tr(n_{μ_1}P) = tr(P)`。 -/
theorem two_mul_trace_nOp_mul_QprojOn {s : Finset F.Idx} {j : F.Idx} (hj : j ∉ s) (T : Finset F.Idx) :
    2 * (F.nOp j * F.QprojOn s T).trace = (F.QprojOn s T).trace := by
  linear_combination F.trace_nOp_mul_QprojOn_eq hj T  -- 直前の等式を移項

/-- 帰納段階の「両辺を 2 で割る」: `tr(n_{μ_1}P) = tr(P)/2`。 -/
theorem trace_nOp_mul_QprojOn {s : Finset F.Idx} {j : F.Idx} (hj : j ∉ s) (T : Finset F.Idx) :
    (F.nOp j * F.QprojOn s T).trace = (1 / 2 : ℂ) * (F.QprojOn s T).trace := by
  linear_combination (1 / 2 : ℂ) * F.two_mul_trace_nOp_mul_QprojOn hj T
                                                        -- 両辺を 2 で割る

/-- **原文 `trace_of_number_operator_product`**: 相異なる `μ_1, …, μ_k ∈ 𝓘`（`s`、`k = |s|`）と
`e_1, …, e_k ∈ {0,1}`（`T`）について `tr(R_{μ_1}^{(e_1)}⋯R_{μ_k}^{(e_k)}) = 2^{M-k}`。
`k` に関する帰納法で、帰納段階は `e_1 = 1` と `e_1 = 0` の二つの場合に分ける（人手と 1 対 1）。 -/
theorem trace_QprojOn (s T : Finset F.Idx) :
    (F.QprojOn s T).trace = ((2 ^ (M - s.card) : ℕ) : ℂ) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
      calc (F.QprojOn ∅ T).trace
          = (1 : TensorPow M).trace := by rw [F.QprojOn_empty]   -- 空の積は `I`
        _ = ((2 ^ M : ℕ) : ℂ) := trace_one_tensorPow M          -- トレースの基本性質 (3)
        _ = ((2 ^ (M - (∅ : Finset F.Idx).card) : ℕ) : ℂ) := by
            rw [Finset.card_empty, Nat.sub_zero]                -- `M - 0 = M`
  | insert j s hj ih =>
      have hcard : (insert j s).card = s.card + 1 := Finset.card_insert_of_notMem hj
      have hk : s.card + 1 ≤ M := hcard ▸ F.card_le_M (insert j s)
      set P := F.QprojOn s T
      have hexp : M - s.card = M - (s.card + 1) + 1 := by omega
      have hval : (1 / 2 : ℂ) * P.trace = ((2 ^ (M - (insert j s).card) : ℕ) : ℂ) :=
        calc (1 / 2 : ℂ) * P.trace
            = (1 / 2 : ℂ) * ((2 ^ (M - s.card) : ℕ) : ℂ) := by rw [ih]
                                                        -- 帰納法の仮定
          _ = (1 / 2 : ℂ) * ((2 ^ (M - (s.card + 1) + 1) : ℕ) : ℂ) := by rw [hexp]
                                                        -- `M-(k-1) = M-k+1`
          _ = ((2 ^ (M - (s.card + 1)) : ℕ) : ℂ) := by push_cast; ring
                                                        -- `2^{M-k+1} = 2·2^{M-k}`
          _ = ((2 ^ (M - (insert j s).card) : ℕ) : ℂ) := by rw [hcard]
                                                        -- `k = |s| + 1`
      rw [F.QprojOn_insert hj]
      by_cases hT : j ∈ T
      · calc (F.numFactor T j * P).trace
            = (F.nOp j * P).trace := by rw [F.numFactor_of_mem hT]
                                                        -- `R_{μ_1}^{(1)} = n_{μ_1}`
          _ = (1 / 2 : ℂ) * P.trace := F.trace_nOp_mul_QprojOn hj T
                                                        -- 直前に得た `tr(n_{μ_1}P) = tr(P)/2`
          _ = ((2 ^ (M - (insert j s).card) : ℕ) : ℂ) := hval
      · calc (F.numFactor T j * P).trace
            = ((1 - F.nOp j) * P).trace := by rw [F.numFactor_of_notMem hT]
                                                        -- `R_{μ_1}^{(0)} = I - n_{μ_1}`
          _ = (P - F.nOp j * P).trace := by rw [one_sub_mul_eq_tensorPow]
                                                        -- 分配律と単位行列の性質
          _ = P.trace - (F.nOp j * P).trace := trace_sub_tensorPow _ _
                                                        -- トレースの線型性
          _ = P.trace - (1 / 2 : ℂ) * P.trace := by rw [F.trace_nOp_mul_QprojOn hj T]
                                                        -- 直前に得た `tr(n_{μ_1}P) = tr(P)/2`
          _ = (1 / 2 : ℂ) * P.trace := by ring          -- 複素数の四則演算
          _ = ((2 ^ (M - (insert j s).card) : ℕ) : ℂ) := hval

/-! ## 原文 `joint_eigenspace_decomposition` (4) -/

/-- **原文 Step 4 の第 2 の積の展開**: `∏_{μ∈U}(I - n_μ) = ∑_{S⊆U} (-1)^{|S|} ∏_{μ∈S} n_μ`（有限積を分配律で展開）。
`U` に因子を 1 つずつ足す帰納法で書く。`∏_{μ∈U}(I - n_μ)` は `e_μ = 0` の積 `QprojOn U ∅`、
`∏_{μ∈S} n_μ` は `e_μ = 1` の積 `QprojOn S S` である。 -/
theorem QprojOn_empty_expand (U : Finset F.Idx) :
    F.QprojOn U ∅ = ∑ S ∈ U.powerset, ((-1 : ℂ) ^ S.card) • F.QprojOn S S := by
  classical
  induction U using Finset.induction_on with
  | empty =>
      calc F.QprojOn ∅ ∅
          = 1 := F.QprojOn_empty ∅                    -- 空の積は `I`
        _ = ((-1 : ℂ) ^ (∅ : Finset F.Idx).card) • F.QprojOn ∅ ∅ := by
            rw [Finset.card_empty, pow_zero, one_smul_tensorPow, F.QprojOn_empty]
                                                        -- `(-1)^0 = 1` と空の積
        _ = ∑ S ∈ (∅ : Finset F.Idx).powerset, ((-1 : ℂ) ^ S.card) • F.QprojOn S S := by
            rw [Finset.powerset_empty, Finset.sum_singleton]
                                                        -- `∅` の部分集合は `∅` だけ
  | insert j U hj ih =>
      have hterm : ∀ S ∈ U.powerset,
          (1 - F.nOp j) * (((-1 : ℂ) ^ S.card) • F.QprojOn S S)
            = ((-1 : ℂ) ^ S.card) • F.QprojOn S S - ((-1 : ℂ) ^ S.card) • (F.nOp j * F.QprojOn S S) := by
        intro S _
        rw [one_sub_mul_eq_tensorPow, mul_smul_matrix_tensorPow]
                                                        -- 分配律と、スカラー倍は積の外へ出る
      have hins : ∀ S ∈ U.powerset,
          -(((-1 : ℂ) ^ S.card) • (F.nOp j * F.QprojOn S S))
            = ((-1 : ℂ) ^ (insert j S).card) • F.QprojOn (insert j S) (insert j S) := by
        intro S hS
        have hjS : j ∉ S := fun h => hj (Finset.mem_powerset.1 hS h)
        have hc : F.QprojOn S (insert j S) = F.QprojOn S S :=
          F.QprojOn_congr fun i hi => by
            have hij : i ≠ j := fun h => hjS (h ▸ hi)
            simp [Finset.mem_insert, hij]
        rw [Finset.card_insert_of_notMem hjS, F.QprojOn_insert hjS,
          F.numFactor_of_mem (Finset.mem_insert_self j S), hc, pow_succ, mul_neg_one, neg_smul]
                                                        -- `(-1)^{|S|+1} = -(-1)^{|S|}` と `n_j` を左端の因子にした積
      calc F.QprojOn (insert j U) ∅
          = (1 - F.nOp j) * F.QprojOn U ∅ := by
            rw [F.QprojOn_insert hj, F.numFactor_of_notMem (Finset.notMem_empty j)]
                                                        -- 添字 `j` の因子 `I - n_j` を取り出す
        _ = (1 - F.nOp j) * ∑ S ∈ U.powerset, ((-1 : ℂ) ^ S.card) • F.QprojOn S S := by rw [ih]
                                                        -- 帰納法の仮定
        _ = ∑ S ∈ U.powerset, (1 - F.nOp j) * (((-1 : ℂ) ^ S.card) • F.QprojOn S S) :=
            Finset.mul_sum _ _ _                       -- 有限和への分配律
        _ = ∑ S ∈ U.powerset, (((-1 : ℂ) ^ S.card) • F.QprojOn S S
              - ((-1 : ℂ) ^ S.card) • (F.nOp j * F.QprojOn S S)) := Finset.sum_congr rfl hterm
                                                        -- 各項に分配律
        _ = ∑ S ∈ U.powerset, ((-1 : ℂ) ^ S.card) • F.QprojOn S S
              + ∑ S ∈ U.powerset, -(((-1 : ℂ) ^ S.card) • (F.nOp j * F.QprojOn S S)) := by
            rw [Finset.sum_sub_distrib, Finset.sum_neg_distrib, sub_eq_add_neg_tensorPow]
                                                        -- 差の有限和を有限和の差に分ける
        _ = ∑ S ∈ U.powerset, ((-1 : ℂ) ^ S.card) • F.QprojOn S S
              + ∑ S ∈ U.powerset, ((-1 : ℂ) ^ (insert j S).card)
                  • F.QprojOn (insert j S) (insert j S) := by rw [Finset.sum_congr rfl hins]
                                                        -- `j` を含む部分集合の項
        _ = ∑ S ∈ (insert j U).powerset, ((-1 : ℂ) ^ S.card) • F.QprojOn S S :=
            (Finset.sum_powerset_insert hj _).symm     -- `insert j U` の部分集合は `j` を含むかで二つに分かれる

/-- 交わらない `T, S` について `(∏_{μ∈T} n_μ)(∏_{μ∈S} n_μ) = ∏_{μ∈T∪S} n_μ`（因子の可換性）。 -/
theorem QprojOn_self_mul_QprojOn_self {T S : Finset F.Idx} (h : Disjoint T S) :
    F.QprojOn T T * F.QprojOn S S = F.QprojOn (T ∪ S) (T ∪ S) := by
  rw [F.QprojOn_union h]
  congr 1
  · exact F.QprojOn_congr fun i hi => ⟨fun _ => Finset.mem_union_left S hi, fun _ => hi⟩
  · exact F.QprojOn_congr fun i hi => ⟨fun _ => Finset.mem_union_right T hi, fun _ => hi⟩

/-- 原文 Step 4 の最後の数の計算: `t + u ≤ M`（`u = |U|`）のとき
`∑_{S⊆U} (-1)^{|S|} 2^{M-t-|S|} = 2^{M-t-u}`。人手の 4 行（`2^{M-t}` を括り出し大きさで数える →
二項定理 → `1 - 1/2 = 2^{-1}` と冪の法則 → 同じ底の冪の積）を、それぞれの操作に分けた段で書く。
指数を自然数に保つため、人手の `2^{-j}` は `(1/2)^j` と書き、最後の `2^{M-t}·2^{-u} = 2^{M-t-u}` は
`2^{M-t} = 2^{M-t-u}·2^u`、`2^u(1/2)^u = (2·1/2)^u`、`2·1/2 = 1` の 3 段で受ける。 -/
theorem sum_powerset_neg_one_pow_mul_two_pow (U : Finset F.Idx) (t : ℕ) (h : t + U.card ≤ M) :
    ∑ S ∈ U.powerset, ((-1 : ℂ) ^ S.card) * ((2 ^ (M - (t + S.card)) : ℕ) : ℂ)
      = ((2 ^ (M - (t + U.card)) : ℕ) : ℂ) := by
  set u := U.card
  have hterm : ∀ S ∈ U.powerset, ((-1 : ℂ) ^ S.card) * ((2 ^ (M - (t + S.card)) : ℕ) : ℂ)
      = (2 : ℂ) ^ (M - t) * ((-1 : ℂ) ^ S.card * (1 / 2 : ℂ) ^ S.card) := by
    intro S hS
    have hS' : S.card ≤ u := Finset.card_le_card (Finset.mem_powerset.1 hS)
    have e : M - t = (M - (t + S.card)) + S.card := by omega
    rw [e, pow_add]
    push_cast
    have h1 : (2 : ℂ) ^ S.card * (1 / 2 : ℂ) ^ S.card = 1 := by rw [← mul_pow]; norm_num
    linear_combination (-((-1 : ℂ) ^ S.card * 2 ^ (M - (t + S.card)))) * h1
                                                        -- `2^{M-t-|S|} = 2^{M-t}·2^{-|S|}`（`t + |S| ≤ M`）
  have hsplit : (2 : ℂ) ^ (M - t) = (2 : ℂ) ^ (M - (t + u)) * 2 ^ u := by
    rw [← pow_add]; congr 1; omega
  calc ∑ S ∈ U.powerset, ((-1 : ℂ) ^ S.card) * ((2 ^ (M - (t + S.card)) : ℕ) : ℂ)
      = ∑ S ∈ U.powerset, (2 : ℂ) ^ (M - t) * ((-1 : ℂ) ^ S.card * (1 / 2 : ℂ) ^ S.card) :=
        Finset.sum_congr rfl hterm                     -- 冪の法則
    _ = (2 : ℂ) ^ (M - t) * ∑ S ∈ U.powerset, (-1 : ℂ) ^ S.card * (1 / 2 : ℂ) ^ S.card :=
        (Finset.mul_sum _ _ _).symm                    -- `2^{M-t}` を括り出す
    _ = (2 : ℂ) ^ (M - t) * ∑ j ∈ Finset.range (u + 1),
          (u.choose j : ℂ) * ((-1 : ℂ) ^ j * (1 / 2 : ℂ) ^ j) := by
        rw [Finset.sum_powerset_apply_card (fun j => (-1 : ℂ) ^ j * (1 / 2 : ℂ) ^ j)]
        simp only [nsmul_eq_mul]; rfl                   -- 大きさ `j` の部分集合は `C(u, j)` 個
    _ = (2 : ℂ) ^ (M - t) * ∑ j ∈ Finset.range (u + 1),
          (-1 / 2 : ℂ) ^ j * 1 ^ (u - j) * (u.choose j : ℂ) := by
        congr 1
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [one_pow, mul_one, ← mul_pow]
        ring                                            -- `(-1)^j (1/2)^j = (-1/2)^j`
    _ = (2 : ℂ) ^ (M - t) * (-1 / 2 + 1 : ℂ) ^ u := by rw [add_pow]
                                                        -- 二項定理
    _ = (2 : ℂ) ^ (M - t) * (1 / 2 : ℂ) ^ u := by norm_num
                                                        -- `1 - 1/2 = 1/2`
    _ = (2 : ℂ) ^ (M - (t + u)) * (2 ^ u * (1 / 2 : ℂ) ^ u) := by rw [hsplit, mul_assoc]
                                                        -- 冪の法則 `2^{M-t} = 2^{M-t-u}·2^u`
    _ = (2 : ℂ) ^ (M - (t + u)) * (2 * (1 / 2 : ℂ)) ^ u := by rw [mul_pow]
                                                        -- 同じ指数の冪の積
    _ = ((2 ^ (M - (t + u)) : ℕ) : ℂ) := by norm_num   -- `2·(1/2) = 1`

/-- **原文 (4)**: `tr(Q_ε) = 2^{M-m}`。人手の Step 4 の鎖（`T` の積と `𝓘 ∖ T` の積に分ける → 第 2 の積を展開 →
トレースの線型性 → `trace_of_number_operator_product` → 部分集合を大きさで数える → 二項定理）と 1 対 1。 -/
theorem trace_Qproj (T : Finset F.Idx) :
    (F.Qproj T).trace = ((2 ^ (M - F.I.card) : ℕ) : ℂ) := by
  classical
  set U := (Finset.univ : Finset F.Idx) \ T
  have hdisj : Disjoint T U := Finset.disjoint_sdiff
  have hTU : T ∪ U = Finset.univ := Finset.union_sdiff_of_subset (Finset.subset_univ T)
  have hcardTU : T.card + U.card = F.I.card := by
    rw [← Finset.card_union_of_disjoint hdisj, hTU, F.card_univ_Idx]
  have hm := F.card_I_le
  have hsplit : F.Qproj T = F.QprojOn T T * F.QprojOn U ∅ := by
    rw [Qproj, ← hTU, F.QprojOn_union hdisj]
    congr 1
    exact F.QprojOn_congr fun i hi => by
      have : i ∉ T := (Finset.mem_sdiff.1 hi).2
      simp [this]
  calc (F.Qproj T).trace
      = (F.QprojOn T T * F.QprojOn U ∅).trace := by rw [hsplit]
                                                        -- `T` の定義と因子の可換性
    _ = (F.QprojOn T T * ∑ S ∈ U.powerset, ((-1 : ℂ) ^ S.card) • F.QprojOn S S).trace := by
        rw [F.QprojOn_empty_expand U]                   -- 第 2 の積を分配律で展開
    _ = (∑ S ∈ U.powerset, ((-1 : ℂ) ^ S.card) • F.QprojOn (T ∪ S) (T ∪ S)).trace := by
        rw [Finset.mul_sum]
        refine congrArg Matrix.trace (Finset.sum_congr rfl fun S hS => ?_)
        rw [mul_smul_matrix_tensorPow,
          F.QprojOn_self_mul_QprojOn_self (hdisj.mono_right (Finset.mem_powerset.1 hS))]
                                                        -- 分配律と `T`, `S` の積をまとめる
    _ = ∑ S ∈ U.powerset, ((-1 : ℂ) ^ S.card) * (F.QprojOn (T ∪ S) (T ∪ S)).trace := by
        rw [Matrix.trace_sum]
        exact Finset.sum_congr rfl fun S _ => trace_smul_tensorPow _ _
                                                        -- トレースの線型性
    _ = ∑ S ∈ U.powerset, ((-1 : ℂ) ^ S.card) * ((2 ^ (M - (T.card + S.card)) : ℕ) : ℂ) := by
        refine Finset.sum_congr rfl fun S hS => ?_
        have hSU : S ⊆ U := Finset.mem_powerset.1 hS
        have hc : (T ∪ S).card = T.card + S.card :=
          Finset.card_union_of_disjoint (hdisj.mono_right hSU)
        rw [F.trace_QprojOn _ _, hc]                -- `trace_of_number_operator_product`
    _ = ((2 ^ (M - (T.card + U.card)) : ℕ) : ℂ) :=
        F.sum_powerset_neg_one_pow_mul_two_pow U T.card (by omega)
                                                        -- 大きさで数えて二項定理
    _ = ((2 ^ (M - F.I.card) : ℕ) : ℂ) := by rw [hcardTU]
                                                        -- `|T| + |𝓘 ∖ T| = m`

/-- **原文 (4) 後半**: `dim_ℂ (im Q_ε) = 2^{M-m}`（冪等性と `trace_of_idempotent` より）。 -/
theorem finrank_range_Qproj (T : Finset F.Idx) :
    ((Module.finrank ℂ (LinearMap.range (Matrix.toLin' (F.Qproj T))) : ℕ) : ℂ)
      = ((2 ^ (M - F.I.card) : ℕ) : ℂ) := by
  rw [← trace_of_idempotent _ ((idempotent_sq_eq_mul_self _).trans (F.Qproj_mul_self T)), F.trace_Qproj T]

/-! ## 原文 (5): `ℂ^{2^M}` の直和分解 -/

/-- **原文 (5) 前半**: 任意の `x` は `x = ∑_ε Q_ε x` と書ける（和が全体を張る）。 -/
theorem sum_Qproj_mulVec (x : Conf M → ℂ) :
    ∑ T : Finset F.Idx, (F.Qproj T).mulVec x = x := by
  rw [← Matrix.sum_mulVec]
  rw [F.sum_Qproj, Matrix.one_mulVec]

/-- **原文 (5) 後半**: `y_ε ∈ im Q_ε` かつ `∑_ε y_ε = 0` なら各 `y_ε = 0`（直和性）。 -/
theorem eq_zero_of_sum_eq_zero (y : Finset F.Idx → Conf M → ℂ)
    (hy : ∀ T, ∃ x, y T = (F.Qproj T).mulVec x)
    (hsum : ∑ T : Finset F.Idx, y T = 0) (T₀ : Finset F.Idx) : y T₀ = 0 := by
  classical
  have hfix : ∀ T, (F.Qproj T₀).mulVec (y T) = if T = T₀ then y T else 0 := by
    intro T
    obtain ⟨x, hx⟩ := hy T
    by_cases hT : T = T₀
    · subst hT
      rw [if_pos rfl, hx, Matrix.mulVec_mulVec, F.Qproj_mul_self]
    · rw [if_neg hT, hx, Matrix.mulVec_mulVec,
        F.Qproj_mul_Qproj_of_ne (Ne.symm hT), Matrix.zero_mulVec]
  have : (F.Qproj T₀).mulVec (∑ T : Finset F.Idx, y T) = y T₀ := by
    rw [Matrix.mulVec_sum]
    rw [Finset.sum_congr rfl (fun T _ => hfix T)]
    simp
  rw [hsum, Matrix.mulVec_zero] at this
  exact this.symm

end FermiSetup

end Ising2D
