/-
# `εW = Wε` と、`W` が `𝓕^{(+)}` を保つこと

正本: `structured-latex/content/thermodynamic_limit_column_limit_and_closed_form.ts`
（`maxeig_010b_claim_epsilon_commutes_with_W`、ラベル **`epsilon_commutes_with_W`**）

## 人手証明との対応

| 人手証明 | 本ファイル |
| --- | --- |
| `ε` は `V_1^{1/2} = exp(½K_1D)` と可換（`epsilon_commutes_with_bond_sum`・`commuting_with_scalar_multiple`・`commuting_matrix_commutes_with_exp`） | `Ising2D.epsilon_commute_V1PauliForm`（結合定数 `K_1/2`） |
| `ε` は `V_2` と可換（同 Step 2） | `Ising2D.epsilon_commute_V2` |
| `εW = ε((SV_2)S) = …= ((SV_2)S)ε = Wε` の 11 行（`mat_mult_associative` は `Mat(2^M, ℂ)` の場合の具体版 `mat_mult_associative_tensorPow`） | `epsilon_commute_physicalSymTransferC` |
| `ε(Wf) = (εW)f = (Wε)f = W(εf) = Wf` | `epsilonR_mulVec_physicalSymTransferR_of_mem`（実ベクトル `Conf M → ℝ` の積なので `mat_mult_associative` の具体版が無く、`Matrix.mulVec_mulVec` を引く） |

人手の `W` と `ε` は複素行列として議論されるが、章 011 の Rayleigh 商は実行列 `W`
（`physicalSymTransferR`）と実行列 `ε`（`epsilonR`）で述べる。そこで複素行列としての等式
`εW = Wε` を示してから、両辺が実行列の成分の埋め込みであること
（`epsilon_eq_ofReal_epsilonR`、`physicalSymTransferC_eq_map`）と埋め込みの単射性で実行列の等式に移す
（`epsilon_commutes_with_W`）。この最後の段は人手に無い（人手は `ℝ ⊂ ℂ` の包含を明示せずに使う）。

必要十分版は置かない。可換性の鎖は結合律と準備の二つの可換性だけで、置き換えた構造は章 010 の
`epsilon_anticommutes_with_site_sigma_z`・`epsilon_commutes_with_bond_sum`（Pauli 行列の具体的な反交換関係）が担う。
-/
import Ising2D.PartitionFunction.ProjectionAndJordanWigner.PhysicalSymTransferBridge
import Ising2D.ThermodynamicLimit.ColumnLimitAndClosedForm.ClaimEpsilonIsRealSymmetric
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowMatMultAssociative

namespace Ising2D

open Matrix

variable {M : ℕ}

/-- 人手の等式鎖 `εW = Wε`（複素行列 `W = (SV_2)S`、`S = V_1^{1/2}`、`K_2 > 0`）。人手の本体の 11 行と同じ段の calc で示す。
準備の `εS = Sε` は `epsilon_commute_V1PauliForm`（結合定数 `K_1/2`）、`εV_2 = V_2ε` は `epsilon_commute_V2`。 -/
theorem epsilon_commute_physicalSymTransferC (K1 : ℝ) {K2 : ℝ} (hK2 : 0 < K2) :
    Commute (epsilon M) (physicalSymTransferC M K1 K2) := by
  have hS : epsilon M * physicalV1halfC M K1 = physicalV1halfC M K1 * epsilon M :=
    (epsilon_commute_V1PauliForm _).eq                                          -- 準備の `εS = Sε`
  have hV : epsilon M * V2 M K2 = V2 M K2 * epsilon M := (epsilon_commute_V2 hK2).eq -- 準備の `εV_2 = V_2ε`
  show epsilon M * physicalSymTransferC M K1 K2 = physicalSymTransferC M K1 K2 * epsilon M
  calc epsilon M * physicalSymTransferC M K1 K2
      = epsilon M * ((physicalV1halfC M K1 * V2 M K2) * physicalV1halfC M K1) := rfl -- `def_symmetrized_transfer_matrix`
    _ = (epsilon M * (physicalV1halfC M K1 * V2 M K2)) * physicalV1halfC M K1 :=
        (mat_mult_associative_tensorPow _ _ _).symm                             -- `mat_mult_associative`
    _ = ((epsilon M * physicalV1halfC M K1) * V2 M K2) * physicalV1halfC M K1 := by
        rw [mat_mult_associative_tensorPow (epsilon M) (physicalV1halfC M K1) (V2 M K2)] -- `mat_mult_associative`
    _ = ((physicalV1halfC M K1 * epsilon M) * V2 M K2) * physicalV1halfC M K1 := by
        rw [hS]                                                                 -- `εS = Sε`
    _ = (physicalV1halfC M K1 * (epsilon M * V2 M K2)) * physicalV1halfC M K1 := by
        rw [mat_mult_associative_tensorPow (physicalV1halfC M K1) (epsilon M) (V2 M K2)] -- `mat_mult_associative`
    _ = (physicalV1halfC M K1 * (V2 M K2 * epsilon M)) * physicalV1halfC M K1 := by
        rw [hV]                                                                 -- `εV_2 = V_2ε`
    _ = ((physicalV1halfC M K1 * V2 M K2) * epsilon M) * physicalV1halfC M K1 := by
        rw [mat_mult_associative_tensorPow (physicalV1halfC M K1) (V2 M K2) (epsilon M)] -- `mat_mult_associative`
    _ = (physicalV1halfC M K1 * V2 M K2) * (epsilon M * physicalV1halfC M K1) :=
        mat_mult_associative_tensorPow _ _ _                                    -- `mat_mult_associative`
    _ = (physicalV1halfC M K1 * V2 M K2) * (physicalV1halfC M K1 * epsilon M) := by
        rw [hS]                                                                 -- `εS = Sε`
    _ = ((physicalV1halfC M K1 * V2 M K2) * physicalV1halfC M K1) * epsilon M :=
        (mat_mult_associative_tensorPow _ _ _).symm                             -- `mat_mult_associative`
    _ = physicalSymTransferC M K1 K2 * epsilon M := rfl                         -- `def_symmetrized_transfer_matrix`

/-- **`εW = Wε` を実行列 `epsilonR`・`physicalSymTransferR` に移した形**（人手に無い言い換え。人手 `epsilon_commutes_with_W` の前半は
`epsilon_commute_physicalSymTransferC`）。 -/
theorem epsilon_commutes_with_W (K1 : ℝ) {K2 : ℝ} (hK2 : 0 < K2) :
    epsilonR M * physicalSymTransferR M K1 K2 = physicalSymTransferR M K1 K2 * epsilonR M := by
  apply Matrix.map_injective (f := Complex.ofRealHom) Complex.ofReal_injective
  have hε : (epsilonR M).map Complex.ofRealHom = epsilon M :=
    Matrix.ext fun l k => by rw [Matrix.map_apply, epsilon_eq_ofReal_epsilonR]; rfl
  have hW : (physicalSymTransferR M K1 K2).map Complex.ofRealHom
      = physicalSymTransferC M K1 K2 := (physicalSymTransferC_eq_map K1 K2).symm
  show (epsilonR M * physicalSymTransferR M K1 K2).map Complex.ofRealHom
      = (physicalSymTransferR M K1 K2 * epsilonR M).map Complex.ofRealHom
  rw [Matrix.map_mul, Matrix.map_mul, hε, hW]
  exact (epsilon_commute_physicalSymTransferC K1 hK2).eq

/-- **実ベクトルに限った形**（人手 `epsilon_commutes_with_W` の後半「`W` は `𝓕^{(+)}` を保つ」を `f ∈ 𝓕^{(+)} ∩ ℝ^{2^M}` に限ったもの。
複素ベクトルの版は無い）: `ε f = f` なら `ε(Wf) = Wf`。 -/
theorem epsilonR_mulVec_physicalSymTransferR_of_mem (K1 : ℝ) {K2 : ℝ} (hK2 : 0 < K2)
    {f : Conf M → ℝ} (hf : epsilonR M *ᵥ f = f) :
    epsilonR M *ᵥ (physicalSymTransferR M K1 K2 *ᵥ f) = physicalSymTransferR M K1 K2 *ᵥ f := by
  calc epsilonR M *ᵥ (physicalSymTransferR M K1 K2 *ᵥ f)
      = (epsilonR M * physicalSymTransferR M K1 K2) *ᵥ f := by rw [Matrix.mulVec_mulVec]
    _ = (physicalSymTransferR M K1 K2 * epsilonR M) *ᵥ f := by
        rw [epsilon_commutes_with_W K1 hK2]
    _ = physicalSymTransferR M K1 K2 *ᵥ (epsilonR M *ᵥ f) := by rw [Matrix.mulVec_mulVec]
    _ = physicalSymTransferR M K1 K2 *ᵥ f := by rw [hf]

end Ising2D
