/-
# `𝓕^{(+)}` の上で `W` と `V^{(+)}` は一致する（具体版）

正本: `structured-latex/content/thermodynamic_limit_column_limit_and_closed_form.ts`
（`closing_009_theorem_c_plus_equals_Lambda_half`、ラベル **`c_plus_equals_Lambda_half_integer`**）の
Step 0「`𝓕^{(+)}` の上で `W` と `V^{(+)}` が一致すること」。

`Ising2D.EvenSectorBridge`（`TheoremCPlusEqualsLambda.lean`）の欄 `hWV` を、
具体的な `W = physicalSymTransferR M K_1 K_2`（章 011）と `vPlusDataOf` の `V^{(+)}` の実行列表示 `VPlusR`
（`ClaimVPlusRealEntries.lean`）について与える。

## 人手証明との対応

| 人手 Step 0 の行 | Lean |
| --- | --- |
| `P^{(+)}x = ½(x + εx)`（`def_epsilon_projectors` の `P^{(+)}` の定義） | `epsProjPlus_mulVec_of_even` の 1 行目 |
| `= ½(x + x)`（`x ∈ 𝓕^{(+)}` より `εx = x`、`def_even_eigenvectors_of_epsilon`） | 同 2 行目 |
| `= x`（スカラー倍を整理する） | 同 3 行目 |
| `Wx = WP^{(+)}x`（直前の `P^{(+)}x = x`） | `W_mulVec_eq_VPlus_mulVec_of_even` の 1 行目 |
| `= V^{(+)}P^{(+)}x`（`symmetrized_transfer_matrix_on_sectors` の `WP^{(+)} = V^{(+)}P^{(+)}`） | 同 2 行目 |
| `= V^{(+)}x`（直前の `P^{(+)}x = x`） | 同 3 行目 |

人手 Step 0 は複素ベクトル `x ∈ 𝓕^{(+)}`（`def_even_eigenvectors_of_epsilon`）と、本文 `def_symmetrized_transfer_matrix` の
複素行列 `W`（Lean の `physicalSymTransferC`）について述べる。`EvenSectorBridge.hWV` は実ベクトル `x` と実行列
`physicalSymTransferR`・`VPlusR` で述べるので、`hWV_physical` は実ベクトルを複素ベクトルへ送る写像 `cvec`
（本文 `def_real_vector_inclusion` の `ι`）で行き来する。そこで使う段は次のとおりである。

| 段 | Lean |
| --- | --- |
| `ε x = x`（実行列 `ε`）なら `ι(x) ∈ 𝓕^{(+)}`（本文 `epsilon_real_fixed_vector_iff_inclusion_in_even_eigenvectors`） | `epsilonR_mulVec_eq_self_iff_cvec_mem_evenEigenvectors` |
| 人手に無い段（準備 2 と同じ根拠を、二次形式でなくベクトルに当てたもの）: `ι(W_ℝ x) = W ι(x)`（`def_W_real` の `((W_ℝ)_kl)_ℂ = W_kl`、`real_inclusion_preserves_finite_sum`・`real_inclusion_preserves_product`） | `hWV_physical` の `hW` の 5 段（`ofReal_physicalSymTransferR_apply`） |
| `V^{(+)} = VPlusOfTransfer` を `VPlus` の `s_2 = sinh 2K_2`, `K_2^*` での値へ（`def_V_plus`） | `VPlusOfTransfer_eq_VPlus`（`P.K2star := Kstar P.K2` は定義） |
| `V^{(+)}` は実行列 `VPlusR` の埋め込み（人手の書き直し前の Step 2 の「`V^{(+)}` の成分は実である」。`ClaimVPlusRealEntries.lean` の冒頭） | `eq_map_reMat`, `VPlus_hasRealEntries`, `cvec_mulVec` |
| `cvec` の単射性 | `cvec_injective` |

必要十分版は `NecSuf/EvenSectorAgreement.lean` に置く（`NecSuf.invProj_smul_of_fixed`、`NecSuf.smul_eq_of_mul_proj_eq`）。
具体版 `epsProjPlus_mulVec_of_even`・`W_mulVec_eq_VPlus_mulVec_of_even` がその特殊化として得られることは、
導出 `ClaimWEqVPlusOnEvenSectorFromNecSuf.lean` の `epsProjPlus_mulVec_of_even_of_necSuf`・`W_mulVec_eq_VPlus_mulVec_of_even_of_necSuf` に書く
（行列 `A` を線型写像 `x ↦ A x` へ送り、`Conf M → ℂ` 上の線型写像の環の加群として作用させる）。
-/
import Ising2D.ThermodynamicLimit.ColumnLimitAndClosedForm.TheoremCPlusEqualsLambda
import Ising2D.ThermodynamicLimit.ColumnLimitAndClosedForm.ClaimVPlusRealEntries
import Ising2D.PartitionFunction.ProjectionAndJordanWigner.PhysicalSymTransferBridge
import Ising2D.ThermodynamicLimit.RowLimitAndMaxEigenvalue.PhysicalPartitionFunctionSandwich
import Ising2D.ThermodynamicLimit.ColumnLimitAndClosedForm.ClaimEpsilonIsRealSymmetric
import Ising2D.ThermodynamicLimit.ColumnLimitAndClosedForm.ClaimEpsilonRealFixedVectorIffInclusionInEvenEigenvectors
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowMatMultAssociative

namespace Ising2D

open Matrix

variable {M : ℕ}

/-! ## 実ベクトルと複素ベクトルの行き来 -/

/-- `cvec` は単射（成分ごとの `ℝ → ℂ` の埋め込みが単射）。 -/
theorem cvec_injective {n : Type*} : Function.Injective (cvec : (n → ℝ) → (n → ℂ)) := by
  intro x y h
  funext k
  have := congrFun h k
  simpa [cvec] using this

/-! ## 人手 Step 0 -/

/-- **人手 `c_plus_equals_Lambda_half_integer` Step 0 の前半**: `x ∈ 𝓕^{(+)}` なら `P^{(+)}x = x`。 -/
theorem epsProjPlus_mulVec_of_even {f : Conf M → ℂ} (hf : epsilon M *ᵥ f = f) :
    epsProjPlus M *ᵥ f = f :=
  calc epsProjPlus M *ᵥ f
      = (1 / 2 : ℂ) • (f + epsilon M *ᵥ f) := by
        -- `def_epsilon_projectors` の `P^{(+)} := ½(I + ε)`
        rw [epsProjPlus, Matrix.smul_mulVec, Matrix.add_mulVec, Matrix.one_mulVec]
    _ = (1 / 2 : ℂ) • (f + f) := by
        -- `x ∈ 𝓕^{(+)}` より `εx = x`（`def_even_eigenvectors_of_epsilon`）
        rw [hf]
    _ = f := by
        -- スカラー倍を整理する
        rw [← two_smul ℂ f, smul_smul]
        norm_num

/-- **人手 `c_plus_equals_Lambda_half_integer` Step 0 の後半（複素ベクトル上）**:
`x ∈ 𝓕^{(+)}` なら `W x = V^{(+)} x`（`W` は `def_symmetrized_transfer_matrix` の `physicalSymTransferC`、
`V^{(+)}` は `def_V_plus` の `VPlusOfTransfer`）。 -/
theorem W_mulVec_eq_VPlus_mulVec_of_even {K2 : ℝ} (K1 : ℝ) (hM : 2 ≤ M) (hK2 : 0 < K2)
    {f : Conf M → ℂ} (hf : epsilon M *ᵥ f = f) :
    physicalSymTransferC M K1 K2 *ᵥ f
      = VPlusOfTransfer M K1 K2 *ᵥ f := by
  have hP : epsProjPlus M *ᵥ f = f := epsProjPlus_mulVec_of_even hf
  calc physicalSymTransferC M K1 K2 *ᵥ f
      = physicalSymTransferC M K1 K2 *ᵥ (epsProjPlus M *ᵥ f) := by
        -- 直前の `P^{(+)}x = x`
        rw [hP]
    _ = (physicalSymTransferC M K1 K2 * epsProjPlus M) *ᵥ f :=
        -- `mat_mult_associative`（`q → 1`）を右辺から左辺へ
        (mat_mult_associative_mulVec_tensorPow _ _ _).symm
    _ = (VPlusOfTransfer M K1 K2 * epsProjPlus M) *ᵥ f := by
        -- `symmetrized_transfer_matrix_on_sectors` の `WP^{(+)} = V^{(+)}P^{(+)}`
        rw [symmetrized_transfer_matrix_on_sectors K1 hM hK2]
    _ = VPlusOfTransfer M K1 K2 *ᵥ (epsProjPlus M *ᵥ f) :=
        -- `mat_mult_associative`（`q → 1`）
        mat_mult_associative_mulVec_tensorPow _ _ _
    _ = VPlusOfTransfer M K1 K2 *ᵥ f := by
        -- 直前の `P^{(+)}x = x`
        rw [hP]

/-- **`Ising2D.EvenSectorBridge.hWV`（人手 Step 0 を実ベクトル上で）**:
`ε x = x` を満たす実ベクトル `x` について、具体的な `W` と `V^{(+)}` の実行列表示 `VPlusR` は `x` に同じく作用する。 -/
theorem hWV_physical (P : IsingParam) (hM : 2 ≤ M) (x : Conf M → ℝ)
    (hx : epsilonR M *ᵥ x = x) :
    physicalSymTransferR M P.K1 P.K2 *ᵥ x = VPlusR P M *ᵥ x := by
  obtain ⟨n, rfl⟩ : ∃ n : ℕ, M = n + 1 := ⟨M - 1, by omega⟩
  apply cvec_injective
  -- `ε_ℝ x = x` なら `ι(x) ∈ 𝓕^{(+)}`（`epsilon_real_fixed_vector_iff_inclusion_in_even_eigenvectors`。
  -- `𝓕^{(+)}` の元であることは `def_even_eigenvectors_of_epsilon` の `ε ι(x) = ι(x)`）
  have hf : epsilon (n + 1) *ᵥ cvec x = cvec x :=
    (epsilonR_mulVec_eq_self_iff_cvec_mem_evenEigenvectors n (by omega) x).1 hx
  -- `ι(W_ℝ x) = W ι(x)`: 成分ごとに `def_real_vector_inclusion` と `def_W_real` の `((W_ℝ)_kl)_ℂ = W_kl` で辿る
  have hW : cvec (physicalSymTransferR (n + 1) P.K1 P.K2 *ᵥ x)
      = physicalSymTransferC (n + 1) P.K1 P.K2 *ᵥ cvec x := by
    funext k
    calc cvec (physicalSymTransferR (n + 1) P.K1 P.K2 *ᵥ x) k
        = ((∑ l, physicalSymTransferR (n + 1) P.K1 P.K2 k l * x l : ℝ) : ℂ) := rfl
                                                -- `def_real_vector_inclusion` と実数の行列とベクトルの積の定義
      _ = ∑ l, ((physicalSymTransferR (n + 1) P.K1 P.K2 k l * x l : ℝ) : ℂ) :=
          (real_inclusion_of_finite_sum_fintype_or_empty _).symm
                                                -- `real_inclusion_preserves_finite_sum` を右辺から左辺へ
      _ = ∑ l, ((physicalSymTransferR (n + 1) P.K1 P.K2 k l : ℝ) : ℂ) * ((x l : ℝ) : ℂ) :=
          Finset.sum_congr rfl fun l _ => (real_inclusion_mul _ _).symm
                                                -- `real_inclusion_preserves_product` を右辺から左辺へ各項へ
      _ = ∑ l, physicalSymTransferC (n + 1) P.K1 P.K2 k l * cvec x l :=
          Finset.sum_congr rfl fun l _ => by
            rw [ofReal_physicalSymTransferR_apply P.K1 P.K2_pos k l]; rfl
                                                -- `def_W_real` の `((W_ℝ)_kl)_ℂ = W_kl` と `def_real_vector_inclusion` を各項へ
      _ = (physicalSymTransferC (n + 1) P.K1 P.K2 *ᵥ cvec x) k := rfl
                                                -- `mat_mult`
  calc cvec (physicalSymTransferR (n + 1) P.K1 P.K2 *ᵥ x)
      = physicalSymTransferC (n + 1) P.K1 P.K2 *ᵥ cvec x := hW
    _ = VPlusOfTransfer (n + 1) P.K1 P.K2 *ᵥ cvec x :=
        W_mulVec_eq_VPlus_mulVec_of_even P.K1 hM P.K2_pos hf
    _ = VPlus (n + 1) (Real.sinh (2 * P.K2)) (P.K1 : ℂ) (P.K2star : ℂ) *ᵥ cvec x := by
        -- `def_V_plus` が引く `V2_exponential_representation`（`K_2^* := Kstar K_2` は定義）
        rw [VPlusOfTransfer_eq_VPlus P.K2_pos]
        rfl
    _ = (VPlusR P (n + 1)).map (fun r : ℝ => (r : ℂ)) *ᵥ cvec x := by
        -- 人手の書き直し前の Step 2「`V^{(+)}` の成分は実である」の実行列表示（`ClaimVPlusRealEntries.lean` の冒頭）
        rw [VPlusR, ← eq_map_reMat (VPlus_hasRealEntries _ _ _)]
    _ = cvec (VPlusR P (n + 1) *ᵥ x) := cvec_mulVec _ x

end Ising2D
