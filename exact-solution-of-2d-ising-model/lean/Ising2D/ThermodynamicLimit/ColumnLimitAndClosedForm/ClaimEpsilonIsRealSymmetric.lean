/-
# `ε^⊤ = ε`（全スピン反転行列は実対称）と、実行列としての `ε`

正本: `structured-latex/content/thermodynamic_limit_column_limit_and_closed_form.ts`
（`maxeig_claim_epsilon_is_real_symmetric`、ラベル **`epsilon_is_real_symmetric`**）

人手の主張: `ε` の成分はすべて実数であり、`ε^⊤ = ε`。

## 人手証明との対応

| 人手証明 | 本ファイル |
| --- | --- |
| 成分の実性: `ε = σ^x⊠⋯⊠σ^x`（`epsilon_square_and_eigenvalues` の証明の表示）、`pauli_x_has_real_entries`、`kronecker_of_real_entry_matrices_has_real_entries`（`A_k → σ^x`） | `epsilon_hasRealEntries`（`epsilon_eq_siteProd` → `siteProd_hasRealEntries` → `pauliX_hasRealEntries`） |
| `ε^⊤ = (σ^x⊠⋯⊠σ^x)^⊤ = (σ^x)^⊤⊠⋯⊠(σ^x)^⊤ = σ^x⊠⋯⊠σ^x = ε` | `epsilon_transpose`（`epsilon_eq_siteProd` → `siteProd_transpose`（`kronecker_transpose`）→ `pauliX_transpose`（`transpose_of_pauli_x` を各因子へ）） |
| 主張 | `epsilon_is_real_symmetric`（人手の `M_col` は Lean の `n + 1`） |

## 実行列としての `ε`（`epsilonR`）を置く理由

章 011 の Rayleigh 商（`Ising2D.rayleighSup` / `evenSectorRayleighSup`）は実行列と実ベクトルの上で
述べる（人手 `def_rayleigh_sup` が実ベクトルで上限を取っているため）。`epsilonR M` は人手 `def_epsilon_real` の
`ε_ℝ := ϱ_{ℂ→ℝ}(ε)`（`realMatrixOfRealEntries`）を、人手の範囲外の `M = 0` も含む全ての `M` で置いたものである
（`evenSectorSet` が `M = 0` も受け取るため。`M ≥ 1` で人手の `epsilonReal` と同じ行列であることは
`epsilonR_eq_epsilonReal`）。成分の実性は `ε` の成分表示 `epsilon_apply`（成分は `0` か `1`）から全ての `M` で示す
（`epsilon_hasRealEntries_allSizes`）。成分は `δ_{k, π(l)}`（`epsilonR_apply`）で、`epsilonR_mulVec_apply` などの
置換行列としての性質はこの成分表示から直接示す。これは人手 `trace_of_epsilon_V_plus` の証明 Step 3 の (b)
（`ε` は各基底ベクトルを別の基底ベクトルへ写す置換行列）であり、`M = 0` の `ε_ℝx^{(+)} = x^{(+)}`
（`epsilonR_zero_mulVec_evenUnit`）が使う。

`flipConf`・`epsilon_apply`・`epsilonR` とその置換行列としての性質は、もと
`RoutesNotAdopted/MinusSector/ClaimEpsilonIsSignFlipPermutation.lean`（章 019 ごとノートへ退避）にあった。

必要十分版は置かない。置換行列の一般的な性質（対称性・対合性）は `Ising2D/NecSuf/PermMatrix.lean`
にあり、`epsilonR_isSymm`・`epsilonR_mul_self`・`epsilonR_mulVec_apply`・`epsilonR_mulVec_single` がその特殊化として
得られることは導出 `ClaimEpsilonIsRealSymmetricFromNecSuf.lean` に書く。
-/
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionRealMatrixOfRealEntryMatrix
import Ising2D.PartitionFunction.ProjectionAndJordanWigner.ClaimEpsilonCommutes
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.ClaimPositiveDefinite
import Ising2D.PartitionFunction.TransferMatrixRepresentation.DefinitionConfigBasisIso
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.ClaimKroneckerOfRealEntryMatricesHasRealEntries
import Ising2D.PartitionFunction.ProjectionAndJordanWigner.ClaimPauliMatricesHaveRealEntries

set_option linter.unusedSectionVars false

namespace Ising2D

open Matrix

variable {M : ℕ}

/-! ## スピン配置の符号反転 `π` -/

/-- 1 サイトの符号反転（`Fin 2` の 2 元の入れ替え）。
人手証明の `μ(m) ↦ -μ(m)` を、`def_config_basis_iso` の同一視
（`+1 ↦ 0`, `-1 ↦ 1`）で読み替えたもの。 -/
def flipIdx : Fin 2 → Fin 2 := fun i => if i = 0 then 1 else 0

@[simp] theorem flipIdx_zero : flipIdx 0 = 1 := rfl
@[simp] theorem flipIdx_one : flipIdx 1 = 0 := rfl

theorem flipIdx_involutive : Function.Involutive flipIdx := by
  intro i
  fin_cases i <;> rfl

/-- **人手証明の `π`**: スピン配置 `s` を `-s` へ写す写像（全成分の符号反転）。 -/
def flipConf (s : Conf M) : Conf M := fun m => flipIdx (s m)

@[simp] theorem flipConf_apply (s : Conf M) (m : Fin M) : flipConf s m = flipIdx (s m) := rfl

/-- **人手証明 (2) の前半 `π∘π = id`。** -/
theorem flipConf_involutive : Function.Involutive (flipConf (M := M)) := by
  intro s
  funext m
  rw [flipConf_apply, flipConf_apply, flipIdx_involutive]

/-- スピン配置の言葉での `π`: `ι` の同一視のもとで `flipConf` は `μ ↦ -μ` である
（人手証明の `(-s_k)(m) = -s_k(m)`）。 -/
theorem sgn_flipConf (s : Conf M) (m : Fin M) : sgn (flipConf s m) = -sgn (s m) := by
  rw [flipConf_apply]
  generalize s m = i
  fin_cases i <;> simp [flipIdx, sgn]

/-! ## 複素行列 `ε` との一致（成分が実数であること） -/

/-- `σ^x` の成分は `1` サイトの符号反転の置換行列である。 -/
theorem pauliX_apply_eq_ite (a b : Fin 2) :
    pauliX a b = if b = flipIdx a then 1 else 0 := by
  fin_cases a <;> fin_cases b <;> simp [pauliX, flipIdx]

/-- **人手証明 (1) の成分表示** `ε_{l,k} = δ_{k, π(l)}`。

`ε = σ^x_1 ⋯ σ^x_M` の成分は `∏_m (σ^x)_{l_m k_m}` であり、
これが `0` でないのは全サイトで `k_m ≠ l_m`、すなわち `k = π(l)` のときに限る。 -/
theorem epsilon_apply (l k : Conf M) :
    epsilon M l k = if k = flipConf l then 1 else 0 := by
  rw [epsilon_eq_siteProd, siteProd_apply]
  by_cases h : k = flipConf l
  · rw [if_pos h]
    refine Finset.prod_eq_one fun m _ => ?_
    rw [pauliX_apply_eq_ite, if_pos (by rw [h, flipConf_apply])]
  · rw [if_neg h]
    have hm : ∃ m : Fin M, k m ≠ flipIdx (l m) := by
      by_contra hc
      exact h (funext fun m => by
        rw [flipConf_apply, not_ne_iff.mp (not_exists.mp hc m)])
    obtain ⟨m, hmne⟩ := hm
    refine Finset.prod_eq_zero (Finset.mem_univ m) ?_
    rw [pauliX_apply_eq_ite, if_neg hmne]

/-- `ε` の成分はすべて実数（人手の範囲外の `M = 0` も含む全ての `M`）。成分表示 `epsilon_apply` の
`1_ℂ = (1_ℝ)_ℂ`・`0_ℂ = (0_ℝ)_ℂ` による。 -/
theorem epsilon_hasRealEntries_allSizes (M : ℕ) : MatrixHasRealEntries (epsilon M) := by
  intro l k
  by_cases h : k = flipConf l
  · exact ⟨1, by rw [epsilon_apply, if_pos h, Complex.ofReal_one]⟩
  · exact ⟨0, by rw [epsilon_apply, if_neg h, Complex.ofReal_zero]⟩

/-! ## 実行列としての `ε` -/

/-- **人手 `def_epsilon_real` の `ε_ℝ := ϱ_{ℂ→ℝ}(ε)`** を、人手の範囲外の `M = 0` も含む全ての `M` で置いたもの
（`M ≥ 1` で `epsilonReal` と同じ行列であることは `epsilonR_eq_epsilonReal`）。成分の実性は、本文の
`epsilon_is_real_symmetric`（クロネッカー積の経路。`M_col ≥ 1`）ではなく、`M = 0` を含めるため成分表示 `epsilon_apply` から示す
（`epsilon_hasRealEntries_allSizes`）。人手と 1 対 1 なのは `epsilonReal`。 -/
noncomputable def epsilonR (M : ℕ) : Matrix (Conf M) (Conf M) ℝ :=
  realMatrixOfRealEntries (epsilon M) (epsilon_hasRealEntries_allSizes M)

/-- **複素行列 `ε` と実行列 `ε` の成分の一致**（`def_real_matrix_of_real_entry_matrix` の `((B_ℝ)_pq)_ℂ = B_pq`）。 -/
theorem epsilon_eq_ofReal_epsilonR (l k : Conf M) :
    epsilon M l k = ((epsilonR M l k : ℝ) : ℂ) :=
  (ofReal_realMatrixOfRealEntries_apply _ _ l k).symm

/-- 実行列 `ε` の成分表示 `(ε_ℝ)_{lk} = δ_{k, π(l)}`（`def_real_matrix_of_real_entry_matrix` の一意性の段に
`epsilon_apply` を当てる）。 -/
theorem epsilonR_apply (l k : Conf M) :
    epsilonR M l k = if k = flipConf l then 1 else 0 := by
  by_cases h : k = flipConf l
  · rw [if_pos h]
    exact realMatrixOfRealEntries_apply_eq _ _ (by rw [epsilon_apply, if_pos h, Complex.ofReal_one])
  · rw [if_neg h]
    exact realMatrixOfRealEntries_apply_eq _ _ (by rw [epsilon_apply, if_neg h, Complex.ofReal_zero])

/-- **人手証明 (3) `(εx)_k = x_{π(k)}`**（和のうち `l = π(k)` の項だけが残る）。 -/
theorem epsilonR_mulVec_apply (x : Conf M → ℝ) (k : Conf M) :
    (epsilonR M *ᵥ x) k = x (flipConf k) := by
  rw [Matrix.mulVec, dotProduct, Finset.sum_eq_single (flipConf k)]
  · rw [epsilonR_apply, if_pos rfl, one_mul]
  · intro l _ hl
    rw [epsilonR_apply, if_neg hl, zero_mul]
  · intro h
    exact absurd (Finset.mem_univ _) h

/-- **人手証明 (1) `ε e_k = e_{π(k)}` の実行列版。** -/
theorem epsilonR_mulVec_single (k : Conf M) :
    epsilonR M *ᵥ (Pi.single k (1 : ℝ)) = Pi.single (flipConf k) 1 := by
  funext l
  rw [epsilonR_mulVec_apply]
  by_cases h : l = flipConf k
  · rw [h, flipConf_involutive k, Pi.single_eq_same, Pi.single_eq_same]
  · rw [Pi.single_eq_of_ne (fun hc => h (by rw [← hc, flipConf_involutive])), Pi.single_eq_of_ne h]

/-- 実行列 `ε` は対称（`π` が対合なので `δ_{k, π(l)} = δ_{l, π(k)}`）。 -/
theorem epsilonR_isSymm : (epsilonR M).IsSymm := by
  ext l k
  show epsilonR M k l = epsilonR M l k
  rw [epsilonR_apply, epsilonR_apply]
  by_cases h : k = flipConf l
  · rw [if_pos h, if_pos (by rw [h, flipConf_involutive])]
  · rw [if_neg h, if_neg (fun hc => h (by rw [hc, flipConf_involutive]))]

/-- 実行列 `ε` の 2 乗は単位行列（`π` が対合）。 -/
theorem epsilonR_mul_self : epsilonR M * epsilonR M = 1 := by
  ext l k
  rw [Matrix.mul_apply, Finset.sum_eq_single (flipConf l)]
  · rw [epsilonR_apply, if_pos rfl, one_mul, epsilonR_apply, flipConf_involutive, Matrix.one_apply]
    simp [eq_comm]
  · intro j _ hj
    rw [epsilonR_apply, if_neg hj, zero_mul]
  · intro h
    exact absurd (Finset.mem_univ _) h

/-- **人手証明 (1) `ε e_k = e_{π(k)}`**（`def_config_basis_iso` の標準基底 `f_I` で述べた版）。 -/
theorem epsilon_mulVec_basisVec (I : Conf M) :
    epsilon M *ᵥ basisVec I = basisVec (flipConf I) := by
  funext l
  rw [Matrix.mulVec, dotProduct, basisVec, Finset.sum_eq_single I]
  · rw [Pi.single_eq_same, mul_one, epsilon_apply, basisVec]
    by_cases h : l = flipConf I
    · rw [if_pos (by rw [h, flipConf_involutive]), h, Pi.single_eq_same]
    · rw [if_neg (fun hc => h (by rw [hc, flipConf_involutive])),
        Pi.single_eq_of_ne h]
  · intro j _ hj
    rw [Pi.single_eq_of_ne hj, mul_zero]
  · intro h
    exact absurd (Finset.mem_univ _) h

/-! ## `ε^⊤ = ε` -/

/-- **人手証明の転置の鎖** `ε^⊤ = (σ^x⊠⋯⊠σ^x)^⊤ = (σ^x)^⊤⊠⋯⊠(σ^x)^⊤ = σ^x⊠⋯⊠σ^x = ε`。 -/
theorem epsilon_transpose : (epsilon M)ᵀ = epsilon M := by
  rw [epsilon_eq_siteProd, siteProd_transpose]
  simp only [pauliX_transpose]

/-- **人手証明の成分の実性**: `ε = σ^x⊠⋯⊠σ^x`（`M_col = n + 1` 個の因子）の因子 `σ^x` の成分はすべて実数なので、
`kronecker_of_real_entry_matrices_has_real_entries`（`A_k → σ^x`）より `ε` の成分はすべて実数。 -/
theorem epsilon_hasRealEntries (n : ℕ) : MatrixHasRealEntries (epsilon (n + 1)) := by
  rw [epsilon_eq_siteProd]                              -- `epsilon_square_and_eigenvalues` の証明で得た表示
  exact siteProd_hasRealEntries _ fun _ => pauliX_hasRealEntries
                                                        -- `kronecker_of_real_entry_matrices_has_real_entries`（`M → M_col`, `A_k → σ^x`）と `pauli_x_has_real_entries`

/-- **人手本文 `epsilon_is_real_symmetric`**: `ε` の成分はすべて実数（`def_matrix_with_real_entries`）であり、`ε^⊤ = ε`
（人手の `M_col` は `n + 1`）。実行列 `epsilonR` との関係は `epsilon_eq_ofReal_epsilonR` が与える。 -/
theorem epsilon_is_real_symmetric (n : ℕ) :
    MatrixHasRealEntries (epsilon (n + 1)) ∧ (epsilon (n + 1))ᵀ = epsilon (n + 1) :=
  ⟨epsilon_hasRealEntries n, epsilon_transpose⟩

end Ising2D
