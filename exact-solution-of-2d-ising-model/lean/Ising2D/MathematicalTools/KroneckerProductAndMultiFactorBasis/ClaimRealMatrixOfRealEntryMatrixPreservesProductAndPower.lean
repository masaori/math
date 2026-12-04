/-
# `ϱ_{ℂ→ℝ}` は積と冪を保つ（具体版）

正本: `structured-latex/content/002_linear_space_general.ts`

* `linear_space_general_claim_real_matrix_of_real_entry_matrix_preserves_product`
  （ラベル **`real_matrix_of_real_entry_matrix_preserves_product`**）
* `linear_space_general_claim_real_matrix_of_real_entry_matrix_preserves_power`
  （ラベル **`real_matrix_of_real_entry_matrix_preserves_power`**）

## 人手証明との対応

| 人手 | Lean |
| --- | --- |
| 積: 6 行の鎖 `(((AB)_ℝ)_ik)_ℂ = (AB)_ik = Σ_j A_ijB_jk = Σ_j ((A_ℝ)_ij)_ℂ((B_ℝ)_jk)_ℂ = Σ_j ((A_ℝ)_ij(B_ℝ)_jk)_ℂ = (Σ_j (A_ℝ)_ij(B_ℝ)_jk)_ℂ = ((A_ℝB_ℝ)_ik)_ℂ` | `real_matrix_of_real_entry_matrix_preserves_product` の `calc` の 6 段 |
| 積: 結び（`inclusion_rr_to_cc_is_injective`、`i, k` は任意なので `def_real_matrices` の行列の等号） | 同じ定理の `inclusion_rr_to_cc_is_injective` と `realMatrix_fin_entries_determine_and_realize` |
| 冪 `q = 0`: `I_st = δ_st = {1_ℂ, 0_ℂ} = {(1)_ℂ, (0)_ℂ} = ((I_{Mat(n,ℝ)})_st)_ℂ` の 4 行 | `identity_matrix_entry_eq_real_identity_entry` の `calc` の 4 段 |
| 冪 `q = 0`: `A^0 = I` の成分はすべて実数 | `identity_matrix_hasRealEntries` |
| 冪 `q = 0`: `(((A^0)_ℝ)_st)_ℂ = (A^0)_st = I_st = ((I_{Mat(n,ℝ)})_st)_ℂ = (((A_ℝ)^0)_st)_ℂ` の 4 行と単射性と `def_real_matrices` | `real_matrix_of_real_entry_matrix_preserves_power` の `zero` の `calc` の 4 段 |
| 冪 `q + 1`: `A^{q+1} = A^qA` の成分はすべて実数（`product_of_real_entry_matrices_has_real_entries`） | `matrix_pow_hasRealEntries` の `succ` |
| 冪 `q + 1`: 4 行の鎖 `(A^{q+1})_ℝ = (A^qA)_ℝ = (A^q)_ℝA_ℝ = (A_ℝ)^qA_ℝ = (A_ℝ)^{q+1}` | `real_matrix_of_real_entry_matrix_preserves_power` の `succ` の `calc` の 4 段 |
| （人手に無い段）`Mat(2^M, ℂ)` の行列への適用 | `*_tensorPow` の 4 宣言と `identity_matrix_tensorPow_hasRealEntries`・`realMatrixOfRealEntries_tensorPow_apply_eq_fin` |

- 人手の `Mat(m, n, ℂ)`・`Mat(m, n, ℝ)` は Lean の `Matrix (Fin m) (Fin n) ℂ`・`Matrix (Fin m) (Fin n) ℝ` である。`mat_mult`・`def_identity_matrix`・
  `def_real_matrices`・`def_real_matrix_product`・`def_real_identity_matrix`・`def_matrix_power` は、本文の定義と一致させた補題
  （`matrix_mul_apply_sum`・`identity_matrix_apply`・`realMatrix_fin_entries_determine_and_realize`・`realMatrix_fin_mul_apply`・
  `realMatrix_fin_one_apply`・`matrix_fin_pow_zero_and_succ`・`realMatrix_fin_pow_zero_and_succ`）で引く。
  人手の `n ≥ 1` は `Nonempty (Fin n)` で、人手の積の主張の `AB ∈ Mat^re` が引く `product_of_real_entry_matrices_has_real_entries` の具体版
  `matrix_mul_hasRealEntries` が使う。`m, p ≥ 1` はどの段も使わないので置かない。
- 本文がこの二つを引くのは `W`・`ε` などの `Mat(2^M, ℂ)` の行列（Lean の `TensorPow M`。添字は多重添字の集合 `Conf M`）だけである。
  `*_tensorPow` の版は、`ν^{-1}`（Lean の `σ : Fin n → Conf M`、`exists_inverse_of_kronecker_numbering`）で番号へ移した `Fin n` の行列
  `A'_{ik} := A_{ν^{-1}(i)ν^{-1}(k)}` に一般の版を当て、成分を `ν^{-1}` で戻して得る（Lean だけの段。`ϱ` と番号への移し替えの交換は
  `realMatrixOfRealEntries_tensorPow_apply_eq_fin`、行列の等号は `realMatrix_conf_entries_by_kronecker_numbering`）。
  `Mat(2^M, ℂ)` の `A^0 = I` の成分が実数であることは `identity_matrix_tensorPow_hasRealEntries` である。
- 人手の `Mat^re(m,n,ℂ)` の元 `A` は、Lean では行列 `A` と `MatrixHasRealEntries A` の証明 `hA` の組である
  （`DefinitionRealMatrixOfRealEntryMatrix.lean`）。`(AB)_ℝ` に渡す証明は `matrix_mul_hasRealEntries`（`Mat(2^M, ℂ)` の版は `matrix_mul_hasRealEntries_tensorPow`）、`(A^q)_ℝ` に渡す証明は
  `matrix_pow_hasRealEntries` である。`MatrixHasRealEntries` は命題なので、どの証明を渡しても `realMatrixOfRealEntries` の値は同じである。
  `A^{q+1}` と `A^qA` は行列として等しいが証明の型が違うので、その行は `realMatrixOfRealEntries_congr`（等しい行列の `ϱ` は等しい）で書く。
- 積の鎖の 5 行目の `real_inclusion_preserves_finite_sum` は具体版 `real_inclusion_of_finite_sum`（`Fin n` の上の和）を引く。

必要十分版は置かない。主張は `ℝ → ℂ` の包含が和と積を保ち単射であること（`real_inclusion_preserves_product`・
`real_inclusion_preserves_finite_sum`・`inclusion_rr_to_cc_is_injective`）の成分ごとの組み合わせで、それらの抽象的な内容は
引いた主張の側（`NecSuf/ProductOfClosedEntries.lean` ほか）に尽きている。
-/
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionRealMatrixOfRealEntryMatrix
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.ClaimRealInclusionPreservesFiniteSum
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.ClaimProductOfRealEntryMatricesHasRealEntries
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionMatrixOperationsOverMultiIndices
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionRealMatrixOperationsOverMultiIndices
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimIdentityAndScalarMultipleInMatrixProduct

namespace Ising2D

/-- 等しい行列の `ϱ` は等しい（`ϱ` は写像なので、引数が等しければ値が等しい）。 -/
theorem realMatrixOfRealEntries_congr {m n : ℕ} {B B' : Matrix (Fin m) (Fin n) ℂ} (h : B = B')
    (hB : MatrixHasRealEntries B) (hB' : MatrixHasRealEntries B') :
    realMatrixOfRealEntries B hB = realMatrixOfRealEntries B' hB' := by
  subst h
  rfl

/-- **人手 `real_matrix_of_real_entry_matrix_preserves_product`**: `(AB)_ℝ = A_ℝB_ℝ`（`A ∈ Mat^re(m,n,ℂ)`、`B ∈ Mat^re(n,p,ℂ)`、`n ≥ 1`）。 -/
theorem real_matrix_of_real_entry_matrix_preserves_product {m n p : ℕ} [Nonempty (Fin n)]
    (A : Matrix (Fin m) (Fin n) ℂ) (B : Matrix (Fin n) (Fin p) ℂ)
    (hA : MatrixHasRealEntries A) (hB : MatrixHasRealEntries B) :
    realMatrixOfRealEntries (A * B) (matrix_mul_hasRealEntries A B hA hB)
      = realMatrixOfRealEntries A hA * realMatrixOfRealEntries B hB := by
  apply ((realMatrix_fin_entries_determine_and_realize m p).1 _ _).mpr
                                                                             -- 結び: `def_real_matrices`（成分がすべて等しい二つの元は等しい）
  intro i k                                                                  -- `i ∈ {1,…,m}`、`k ∈ {1,…,p}` を任意に取る
  apply inclusion_rr_to_cc_is_injective                                      -- `a → ((AB)_ℝ)_ik`, `b → (A_ℝB_ℝ)_ik`
  calc ((realMatrixOfRealEntries (A * B) (matrix_mul_hasRealEntries A B hA hB) i k : ℝ) : ℂ)
      = (A * B) i k := ofReal_realMatrixOfRealEntries_apply _ _ i k          -- `def_real_matrix_of_real_entry_matrix`（`B → AB`）
    _ = ∑ j, A i j * B j k := matrix_mul_apply_sum A B i k                   -- `mat_mult`
    _ = ∑ j, ((realMatrixOfRealEntries A hA i j : ℝ) : ℂ)
          * ((realMatrixOfRealEntries B hB j k : ℝ) : ℂ) :=
        Finset.sum_congr rfl fun j _ => by
          rw [ofReal_realMatrixOfRealEntries_apply A hA i j,
            ofReal_realMatrixOfRealEntries_apply B hB j k]                   -- `def_real_matrix_of_real_entry_matrix`（`B → A` と `B → B`）を `n` 個の項へ
    _ = ∑ j, ((realMatrixOfRealEntries A hA i j * realMatrixOfRealEntries B hB j k : ℝ) : ℂ) :=
        Finset.sum_congr rfl fun j _ => real_inclusion_mul _ _               -- `real_inclusion_preserves_product` を `n` 個の項へ
    _ = ((∑ j, realMatrixOfRealEntries A hA i j * realMatrixOfRealEntries B hB j k : ℝ) : ℂ) :=
        real_inclusion_of_finite_sum n _                                     -- `real_inclusion_preserves_finite_sum`（`m → n`）
    _ = (((realMatrixOfRealEntries A hA * realMatrixOfRealEntries B hB) i k : ℝ) : ℂ) := by
        rw [realMatrix_fin_mul_apply]                                        -- `def_real_matrix_product`（`P → A_ℝ`, `Q → B_ℝ`）

/-- **人手 `real_matrix_of_real_entry_matrix_preserves_power` の `q = 0` の 4 行の鎖**:
`I_st = δ_st = {1_ℂ, 0_ℂ} = {(1)_ℂ, (0)_ℂ} = ((I_{Mat(n,ℝ)})_st)_ℂ`。 -/
theorem identity_matrix_entry_eq_real_identity_entry {n : ℕ} (s t : Fin n) :
    (1 : Matrix (Fin n) (Fin n) ℂ) s t = (((1 : Matrix (Fin n) (Fin n) ℝ) s t : ℝ) : ℂ) :=
  calc (1 : Matrix (Fin n) (Fin n) ℂ) s t
      = kroneckerDelta s t := identity_matrix_apply s t                      -- `def_identity_matrix`
    _ = if s = t then (1 : ℂ) else 0 := rfl                                  -- `def_kronecker_delta`
    _ = if s = t then ((1 : ℝ) : ℂ) else ((0 : ℝ) : ℂ) := by
        rw [← complex_one_eq_ofReal_one, ← complex_zero_eq_ofReal_zero]     -- `inclusion_rr_to_cc` の略記 `1_ℂ = (1)_ℂ`、`0_ℂ = (0)_ℂ`
    _ = (((1 : Matrix (Fin n) (Fin n) ℝ) s t : ℝ) : ℂ) := by
        by_cases hst : s = t                                                 -- `def_real_identity_matrix` の二つの場合
        · subst hst
          rw [if_pos rfl, realMatrix_fin_one_apply.1 s]
        · rw [if_neg hst, realMatrix_fin_one_apply.2 s t hst]

/-- **人手 `real_matrix_of_real_entry_matrix_preserves_power` の `q = 0`**: `I` の成分はすべて実数
（`(I_{Mat(n,ℝ)})_st` が `def_matrix_with_real_entries` の `r` に当たる）。 -/
theorem identity_matrix_hasRealEntries {n : ℕ} : MatrixHasRealEntries (1 : Matrix (Fin n) (Fin n) ℂ) :=
  fun s t => ⟨(1 : Matrix (Fin n) (Fin n) ℝ) s t, identity_matrix_entry_eq_real_identity_entry s t⟩

/-- **人手 `real_matrix_of_real_entry_matrix_preserves_power` の「`A^q` の成分はすべて実数」**（`q` の帰納法。
`q = 0` は `identity_matrix_hasRealEntries`、`q + 1` は `A^{q+1} = A^qA` と `product_of_real_entry_matrices_has_real_entries`
（`A → A^q`, `B → A`））。 -/
theorem matrix_pow_hasRealEntries {n : ℕ} [Nonempty (Fin n)] (A : Matrix (Fin n) (Fin n) ℂ)
    (hA : MatrixHasRealEntries A) : ∀ q : ℕ, MatrixHasRealEntries (A ^ q)
  | 0 => by
      rw [(matrix_fin_pow_zero_and_succ A).1]                                 -- `def_matrix_power` の `A^0 := I`
      exact identity_matrix_hasRealEntries
  | q + 1 => by
      rw [(matrix_fin_pow_zero_and_succ A).2 q]                               -- `def_matrix_power` の `A^{q+1} := A^qA`
      exact matrix_mul_hasRealEntries _ _ (matrix_pow_hasRealEntries A hA q) hA

/-- **人手 `real_matrix_of_real_entry_matrix_preserves_power`**: `(A^q)_ℝ = (A_ℝ)^q`（`A ∈ Mat^re(n,n,ℂ)`、`n ≥ 1`）。 -/
theorem real_matrix_of_real_entry_matrix_preserves_power {n : ℕ} [Nonempty (Fin n)]
    (A : Matrix (Fin n) (Fin n) ℂ) (hA : MatrixHasRealEntries A) :
    ∀ q : ℕ, realMatrixOfRealEntries (A ^ q) (matrix_pow_hasRealEntries A hA q)
      = realMatrixOfRealEntries A hA ^ q
  | 0 => by
      apply ((realMatrix_fin_entries_determine_and_realize n n).1 _ _).mpr  -- 結び: `def_real_matrices`
      intro s t                                                               -- `s, t ∈ {1,…,n}` を任意に取る
      apply inclusion_rr_to_cc_is_injective                                   -- `a → ((A^0)_ℝ)_st`, `b → ((A_ℝ)^0)_st`
      calc ((realMatrixOfRealEntries (A ^ 0) (matrix_pow_hasRealEntries A hA 0) s t : ℝ) : ℂ)
          = (A ^ 0) s t := ofReal_realMatrixOfRealEntries_apply _ _ s t      -- `def_real_matrix_of_real_entry_matrix`（`B → A^0`）
        _ = (1 : Matrix (Fin n) (Fin n) ℂ) s t := by
            rw [(matrix_fin_pow_zero_and_succ A).1]                           -- `def_matrix_power` の `A^0 := I`（`K = ℂ`）
        _ = (((1 : Matrix (Fin n) (Fin n) ℝ) s t : ℝ) : ℂ) :=
            identity_matrix_entry_eq_real_identity_entry s t                  -- 上の鎖
        _ = (((realMatrixOfRealEntries A hA ^ 0) s t : ℝ) : ℂ) := by
            rw [(realMatrix_fin_pow_zero_and_succ _).1]                       -- `def_matrix_power` の `(A_ℝ)^0 := I_{Mat(n,ℝ)}`（`K = ℝ`）
  | q + 1 =>
      calc realMatrixOfRealEntries (A ^ (q + 1)) (matrix_pow_hasRealEntries A hA (q + 1))
          = realMatrixOfRealEntries (A ^ q * A)
              (matrix_mul_hasRealEntries _ _ (matrix_pow_hasRealEntries A hA q) hA) :=
            realMatrixOfRealEntries_congr ((matrix_fin_pow_zero_and_succ A).2 q) _ _
                                                                              -- `def_matrix_power` の `A^{q+1} := A^qA`（`K = ℂ`）
        _ = realMatrixOfRealEntries (A ^ q) (matrix_pow_hasRealEntries A hA q)
              * realMatrixOfRealEntries A hA :=
            real_matrix_of_real_entry_matrix_preserves_product _ _ _ _        -- `real_matrix_of_real_entry_matrix_preserves_product`（`A → A^q`, `B → A`）
        _ = realMatrixOfRealEntries A hA ^ q * realMatrixOfRealEntries A hA := by
            rw [real_matrix_of_real_entry_matrix_preserves_power A hA q]      -- 帰納法の仮定
        _ = realMatrixOfRealEntries A hA ^ (q + 1) :=
            ((realMatrix_fin_pow_zero_and_succ _).2 q).symm                   -- `def_matrix_power` の `(A_ℝ)^{q+1} := (A_ℝ)^qA_ℝ`（`K = ℝ`）

/-! ## `Mat(2^M, ℂ)` の版（Lean だけの段。冒頭の説明を見よ） -/

variable {M : ℕ}

/-- 等しい行列の `ϱ` は等しい（`Mat(2^M, ℂ)` の場合）。 -/
theorem realMatrixOfRealEntries_congr_tensorPow {B B' : TensorPow M} (h : B = B')
    (hB : MatrixHasRealEntries B) (hB' : MatrixHasRealEntries B') :
    realMatrixOfRealEntries B hB = realMatrixOfRealEntries B' hB' := by
  subst h
  rfl

/-- `ϱ` は `ν^{-1}` で番号へ移すことと交換する: `B'_{ik} = B_{ν^{-1}(i)ν^{-1}(k)}` なら `((B_ℝ)')_{ik} = (B'_ℝ)_{ik}`
（Lean だけの段。`def_real_matrix_of_real_entry_matrix` の `w_pq` の一意性 `realMatrixOfRealEntries_apply_eq`）。 -/
theorem realMatrixOfRealEntries_tensorPow_apply_eq_fin {n : ℕ} (σ : Fin n → Conf M)
    (B : TensorPow M) (hB : MatrixHasRealEntries B) (B' : Matrix (Fin n) (Fin n) ℂ) (hB' : MatrixHasRealEntries B')
    (h : ∀ i k : Fin n, B (σ i) (σ k) = B' i k) (i k : Fin n) :
    realMatrixOfRealEntries B hB (σ i) (σ k) = realMatrixOfRealEntries B' hB' i k :=
  (realMatrixOfRealEntries_apply_eq B' hB'
    ((h i k).symm.trans (ofReal_realMatrixOfRealEntries_apply B hB (σ i) (σ k)).symm)).symm

/-- **`real_matrix_of_real_entry_matrix_preserves_product` の `Mat(2^M, ℂ)` の版**: `(AB)_ℝ = A_ℝB_ℝ`。 -/
theorem real_matrix_of_real_entry_matrix_preserves_product_tensorPow
    (A B : TensorPow M) (hA : MatrixHasRealEntries A) (hB : MatrixHasRealEntries B) :
    realMatrixOfRealEntries (A * B) (matrix_mul_hasRealEntries_tensorPow A B hA hB)
      = realMatrixOfRealEntries A hA * realMatrixOfRealEntries B hB := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  haveI : Nonempty (Fin n) := ⟨(hord (Classical.arbitrary (Conf M))).choose⟩
  let A' : Matrix (Fin n) (Fin n) ℂ := fun i k => A (σ i) (σ k)
  let B' : Matrix (Fin n) (Fin n) ℂ := fun i k => B (σ i) (σ k)
  have hA' : MatrixHasRealEntries A' := fun i k => hA (σ i) (σ k)
  have hB' : MatrixHasRealEntries B' := fun i k => hB (σ i) (σ k)
  have hAB : ∀ i k : Fin n, (A * B) (σ i) (σ k) = (A' * B') i k := fun i k => by
    rw [tensorPow_mul_apply_eq_mat_mult M n hord σ hσ A B i k, matrix_mul_apply_sum]  -- `mat_mult` の二つの書き方
  apply ((realMatrix_conf_entries_by_kronecker_numbering M n hord σ hσ).1 _ _).mpr  -- `def_real_matrices`
  intro i k
  calc realMatrixOfRealEntries (A * B) (matrix_mul_hasRealEntries_tensorPow A B hA hB) (σ i) (σ k)
      = realMatrixOfRealEntries (A' * B') (matrix_mul_hasRealEntries A' B' hA' hB') i k :=
        realMatrixOfRealEntries_tensorPow_apply_eq_fin σ _ _ _ _ hAB i k     -- `ν^{-1}` で番号へ移す（Lean だけの段）
    _ = (realMatrixOfRealEntries A' hA' * realMatrixOfRealEntries B' hB') i k := by
        rw [real_matrix_of_real_entry_matrix_preserves_product A' B' hA' hB']  -- 上の版（`m = n = p = 2^M`）
    _ = ∑ j, realMatrixOfRealEntries A' hA' i j * realMatrixOfRealEntries B' hB' j k :=
        realMatrix_fin_mul_apply _ _ i k                                    -- `def_real_matrix_product`
    _ = ∑ j, realMatrixOfRealEntries A hA (σ i) (σ j) * realMatrixOfRealEntries B hB (σ j) (σ k) :=
        Finset.sum_congr rfl fun j _ => by
          rw [realMatrixOfRealEntries_tensorPow_apply_eq_fin σ A hA A' hA' (fun _ _ => rfl) i j,
            realMatrixOfRealEntries_tensorPow_apply_eq_fin σ B hB B' hB' (fun _ _ => rfl) j k]
                                                                            -- `ν^{-1}` で番号から戻す（Lean だけの段）を二つの因子へ
    _ = (realMatrixOfRealEntries A hA * realMatrixOfRealEntries B hB) (σ i) (σ k) :=
        (realMatrix_conf_mul_apply_eq_def_real_matrix_product M n hord σ hσ _ _ i k).symm
                                                                            -- `def_real_matrix_product`

/-- **`real_matrix_of_real_entry_matrix_preserves_power` の `q = 0` の `Mat(2^M, ℂ)` の版**: `I` の成分はすべて実数。
多重添字 `I, K` を `ν^{-1}(s)`・`ν^{-1}(t)` と書き、`I_{ν^{-1}(s)ν^{-1}(t)} = δ_st`（`def_identity_matrix`）を `Fin n` の単位行列の成分に移して
`identity_matrix_hasRealEntries` を当てる。 -/
theorem identity_matrix_tensorPow_hasRealEntries : MatrixHasRealEntries (1 : TensorPow M) := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  intro I K
  obtain ⟨s, hs⟩ := hord I
  obtain ⟨t, ht⟩ := hord K
  have hI : σ s = I := kronecker_numbering_injective _ _ (by rw [hσ, hs])    -- `σ` の全射（`hord` と `ν` の単射から）
  have hK : σ t = K := kronecker_numbering_injective _ _ (by rw [hσ, ht])
  subst hI hK
  obtain ⟨r, hr⟩ := identity_matrix_hasRealEntries (n := n) s t
  refine ⟨r, ?_⟩
  rw [tensorPow_one_apply_eq_identity_matrix M n σ hσ s t, ← identity_matrix_apply s t, hr]  -- `def_identity_matrix` の二つの書き方

/-- **`real_matrix_of_real_entry_matrix_preserves_power` の「`A^q` の成分はすべて実数」の `Mat(2^M, ℂ)` の版**。 -/
theorem matrix_pow_hasRealEntries_tensorPow (A : TensorPow M) (hA : MatrixHasRealEntries A) :
    ∀ q : ℕ, MatrixHasRealEntries (A ^ q)
  | 0 => by
      rw [(tensorPow_pow_zero_and_succ A).1]                                  -- `def_matrix_power` の `A^0 := I`
      exact identity_matrix_tensorPow_hasRealEntries
  | q + 1 => by
      rw [(tensorPow_pow_zero_and_succ A).2 q]                                -- `def_matrix_power` の `A^{q+1} := A^qA`
      exact matrix_mul_hasRealEntries_tensorPow _ _ (matrix_pow_hasRealEntries_tensorPow A hA q) hA

/-- **`real_matrix_of_real_entry_matrix_preserves_power` の `Mat(2^M, ℂ)` の版**: `(A^q)_ℝ = (A_ℝ)^q`。 -/
theorem real_matrix_of_real_entry_matrix_preserves_power_tensorPow (A : TensorPow M)
    (hA : MatrixHasRealEntries A) (q : ℕ) :
    realMatrixOfRealEntries (A ^ q) (matrix_pow_hasRealEntries_tensorPow A hA q)
      = realMatrixOfRealEntries A hA ^ q := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  haveI : Nonempty (Fin n) := ⟨(hord (Classical.arbitrary (Conf M))).choose⟩
  let A' : Matrix (Fin n) (Fin n) ℂ := fun i k => A (σ i) (σ k)
  have hA' : MatrixHasRealEntries A' := fun i k => hA (σ i) (σ k)
  -- `(A^q)_{ν^{-1}(i)ν^{-1}(k)} = (A'^q)_{ik}`（`q` の帰納法。`def_identity_matrix`・`def_matrix_power`・`mat_mult`）
  have hpowC : ∀ r : ℕ, ∀ i k : Fin n, (A ^ r) (σ i) (σ k) = (A' ^ r) i k := by
    intro r
    induction r with
    | zero =>
      intro i k
      rw [(tensorPow_pow_zero_and_succ A).1, (matrix_fin_pow_zero_and_succ A').1,
        tensorPow_one_apply_eq_identity_matrix M n σ hσ i k, identity_matrix_apply]
    | succ r ih =>
      intro i k
      rw [(tensorPow_pow_zero_and_succ A).2 r, (matrix_fin_pow_zero_and_succ A').2 r,
        tensorPow_mul_apply_eq_mat_mult M n hord σ hσ _ _ i k, matrix_mul_apply_sum]
      exact Finset.sum_congr rfl fun j _ => by rw [ih i j]
  -- `((A_ℝ)^q)_{ν^{-1}(i)ν^{-1}(k)} = ((A'_ℝ)^q)_{ik}`（同じ帰納法。`def_real_identity_matrix`・`def_matrix_power`・`def_real_matrix_product`）
  have hpowR : ∀ r : ℕ, ∀ i k : Fin n,
      (realMatrixOfRealEntries A hA ^ r) (σ i) (σ k) = (realMatrixOfRealEntries A' hA' ^ r) i k := by
    intro r
    induction r with
    | zero =>
      intro i k
      rw [(realMatrix_conf_pow_zero_and_succ _).1, (realMatrix_fin_pow_zero_and_succ _).1]
      by_cases hik : i = k
      · subst hik
        rw [(realMatrix_conf_one_apply_eq_def_real_identity_matrix M n σ hσ).1 i, realMatrix_fin_one_apply.1 i]
      · rw [(realMatrix_conf_one_apply_eq_def_real_identity_matrix M n σ hσ).2 i k hik,
          realMatrix_fin_one_apply.2 i k hik]
    | succ r ih =>
      intro i k
      rw [(realMatrix_conf_pow_zero_and_succ _).2 r, (realMatrix_fin_pow_zero_and_succ _).2 r,
        realMatrix_conf_mul_apply_eq_def_real_matrix_product M n hord σ hσ _ _ i k, realMatrix_fin_mul_apply]
      exact Finset.sum_congr rfl fun j _ => by
        rw [ih i j, realMatrixOfRealEntries_tensorPow_apply_eq_fin σ A hA A' hA' (fun _ _ => rfl) j k]
  apply ((realMatrix_conf_entries_by_kronecker_numbering M n hord σ hσ).1 _ _).mpr  -- `def_real_matrices`
  intro i k
  calc realMatrixOfRealEntries (A ^ q) (matrix_pow_hasRealEntries_tensorPow A hA q) (σ i) (σ k)
      = realMatrixOfRealEntries (A' ^ q) (matrix_pow_hasRealEntries A' hA' q) i k :=
        realMatrixOfRealEntries_tensorPow_apply_eq_fin σ _ _ _ _ (hpowC q) i k
    _ = (realMatrixOfRealEntries A' hA' ^ q) i k := by
        rw [real_matrix_of_real_entry_matrix_preserves_power A' hA' q]        -- 上の版（`n = 2^M`）
    _ = (realMatrixOfRealEntries A hA ^ q) (σ i) (σ k) := (hpowR q i k).symm

end Ising2D
