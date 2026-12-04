/-
# 複素行列の全体 `Mat(m, n, ℂ)` と、行列 `Mat(2^M, ℂ)` の単位行列・スカラー倍・和・零行列・符号反転・差・転置・積・数ベクトルとの積・トレース・冪と、Lean の `TensorPow M` の演算（具体版）

正本: `structured-latex/content/000_calculation_formulae_00_09.ts`（`calc_formulae_definition_complex_matrices`、ラベル **`def_complex_matrices`**・
`calc_formulae_003_matrix_decomposition`、ラベル **`mat_mult`**）、
`structured-latex/content/002_linear_space_general.ts`（`linear_space_general_definition_identity_matrix`、ラベル **`def_identity_matrix`**・
`linear_space_general_definition_matrix_transpose`、ラベル **`def_matrix_transpose`**・
`linear_space_general_definition_matrix_scalar_multiple`、ラベル **`def_matrix_scalar_multiple`**・
`linear_space_general_definition_matrix_sum`、ラベル **`def_matrix_sum`**）、
`structured-latex/content/000_calculation_formulae_45_46.ts`（`finite_matrix_definition_zero_matrix`、ラベル **`def_zero_matrix`**・
`finite_matrix_definition_negation`、ラベル **`def_matrix_negation`**・
`finite_matrix_definition_difference`、ラベル **`def_matrix_difference`**）、
`structured-latex/content/009_eigenvalues_of_V.ts`（`eigenvalues_of_V_001_definition_trace`、ラベル **`def_trace`**）、
`structured-latex/content/003_exp_linear_map.ts`（`exp_linear_map_definition_matrix_power`、ラベル **`def_matrix_power`** の `K = ℂ` の場合）

人手は `Mat(2^M, ℂ)` の成分を番号で書き、七つの演算を成分の式で定める:
`(I)_{ij} := δ_{ij}`、`(aA)_{ij} := a A_{ij}`、`(A + B)_{ij} := A_{ij} + B_{ij}`、`O_{ik} := 0`、`(-A)_{ik} := -A_{ik}`、`(A - B)_{ik} := A_{ik} - B_{ik}`、`(AB)_{ik} := Σ_{j=1}^{n} A_{ij} B_{jk}`（添字の文字は本文どおり）。
`def_kronecker` は多重添字 `I ∈ 𝓘_M` を番号 `ν(I)` と同一視して成分を並べる。

Lean の `TensorPow M = Matrix (Conf M) (Conf M) ℂ` は添字型が `𝓘_M`（Lean の `Conf M`）で、演算は mathlib の行列の `1`・`•`・`+`・`0`・`*` である。
人手の番号 `k ∈ {1,…,n}` は Lean の `k : Fin n` を名前を付けた写像 `finIndexToZZ n` で送った値であり、`ν^{-1}` は Lean の
`σ : Fin n → Conf M` で、`ν(σ(k)) = finIndexToZZ n k` によって定まる（`exists_inverse_of_kronecker_numbering`）。
したがって人手の成分 `A_{ij}` は Lean の `A (σ i) (σ j)` である。
単位行列・スカラー倍・和・零行列・符号反転・差・積・冪の一致の補題は、`Matrix (Conf M) (Conf M) ℂ` と書いた形（`matrix_conf_*`）を本体とし、`tensorPow_*` はそれを略記 `TensorPow M` で
書き直したものである（mathlib の行列の積の値の型は `Matrix (Conf M) (Conf M) ℂ` と書かれるので、両方の書き方が主張に現れる）。

- 単位行列は、成分の式が番号の上の `δ` を使うので、Lean の成分 `1 (σ i) (σ k)` が人手の右辺 `δ_{ik}`（本文の `δ_{ij}` の `j → k`）に等しいことを
  `ν^{-1}` の単射で示す（`tensorPow_one_apply_eq_identity_matrix`）。
- スカラー倍・和・零行列は成分の式が各成分だけで閉じ、番号 `ν(I)`・`ν(K)` の成分の式は Lean の `I`・`K` の成分の式と同じ形なので、
  `Conf M` の添字で一本ずつ書く（`matrix_conf_smul_apply`・`matrix_conf_add_apply`・`matrix_conf_zero_apply` を本体とし、
  略記 `TensorPow M` で書いた `tensorPow_smul_apply`・`tensorPow_add_apply`・`tensorPow_zero_apply` をそこから導く）。
  零ベクトル（`def_zero_matrix` の `p = 1`）と数ベクトルのスカラー倍（`def_matrix_scalar_multiple` の `n = 1`）・差（`def_matrix_difference` の `p = 1`）も同じく
  `Conf M` の添字で書く（`confVec_zero_apply`・`confVec_smul_apply`・`confVec_sub_apply`）。
  スカラー倍・和・零行列と数ベクトルの零・スカラー倍・差の補題（と、下の符号反転・差の補題）は `def_kronecker` の「`I` を番号 `ν(I)` と同一視する」に頼る（状態台帳の行「有限和と有限集合の記号」の (iii) が直す同一視）。

人手の `Mat(m, n, ℂ)` は添字の集合の直積 `{1,…,m} × {1,…,n}` から `ℂ` への写像の全体（`def_complex_matrices`）で、Lean の
`Matrix (Fin m) (Fin n) ℂ` は `Fin m → Fin n → ℂ` である。行と列の添字を `finIndexToZZ` で送ると、成分が行列を定め、どの成分の割り当ても
行列になる（`matrix_fin_complex_entries_determine_and_realize`）。添字が `Conf M` の行列（本文の `Mat(2^M, ℂ)`）は、`ν^{-1}` で番号へ移した
成分について同じことが言える（`tensorPow_entries_by_kronecker_numbering`）。
積（`mat_mult`）は成分の式が番号の上の和なので、単位行列と同じく `ν^{-1}` で番号へ移した成分で書き、mathlib の積の成分（`𝓘_M` の上の和）を
`def_finite_sum_of_complex_numbers_over_multi_indices` で番号の上の和へ移す（`tensorPow_mul_apply_eq_mat_mult`）。証明の段が `𝓘_M` の元を
添字に書くときのために、`𝓘_M` の上の和の形 `tensorPow_mul_apply` もそこから導く。左右の因子の一方を `Matrix (Conf M) (Conf M) ℂ`、他方を
`TensorPow M` と書いた積（積に行列を掛けた外側の積）にも、同じ証明で `ν^{-1}` の形と `𝓘_M` の添字の形を一本ずつ置く（`matrix_conf_mul_tensorPow_*`・`tensorPow_mul_matrix_conf_*`）。
行列と数ベクトルの積（`mat_mult` の `p = 1` の場合。数ベクトルは `def_complex_number_vectors` の `ℂ^n := Mat(n,1,ℂ)` の元）も同じく、
Lean の `A *ᵥ f`（`f : Conf M → ℂ` は `ℂ^{2^M}` の数ベクトルを、第 `k` 成分 `a_k` を `f (ν^{-1}(k))` として持つ）の成分を `ν^{-1}` で番号へ移して書き
（`tensorPow_mulVec_apply_eq_mat_mult`）、`𝓘_M` の上の和の形 `tensorPow_mulVec_apply` をそこから導く。
トレース（`def_trace`、`tr(A) := Σ_{k=1}^{n} A_{kk}`）も同じく、Lean の `A.trace`（mathlib の定義を開くと対角成分の
`𝓘_M` の上の和）を `ν^{-1}` で番号へ移して書き（`tensorPow_trace_eq_def_trace`）、`𝓘_M` の上の和の形 `tensorPow_trace_apply` をそこから導く。
符号反転（`def_matrix_negation`）と差（`def_matrix_difference`）もスカラー倍と同じく成分の式が各成分だけで閉じるので、`Conf M` の添字で
一本ずつ書く（`matrix_conf_neg_apply`・`matrix_conf_sub_apply` を本体とし、`tensorPow_neg_apply`・`tensorPow_sub_apply` をそこから導く）。
和と差は、左右の項の一方を `Matrix (Conf M) (Conf M) ℂ`、他方を `TensorPow M` と書いた形（積との和・差）も主張に現れるので、
本体から両方を `TensorPow M` と書いた形へ至る間に、その書き方の補題を一本ずつ置いて順に導く
（証明の段が積との和・差の成分を読む箇所は無いので、補題を最終定理の依存に入れるためにこの順に並べた。順に数学的な意味は無い）
（和は `tensorPow_add_matrix_conf_apply`、差は `matrix_conf_sub_tensorPow_apply`・`matrix_conf_sub_tensorPow_apply_as_tensorPow`・`tensorPow_sub_matrix_conf_apply`）。
転置（`def_matrix_transpose`、`(B^⊤)_{pq} := B_{qp}`）も成分の式が各成分だけで閉じるので、`Conf M` の添字で書く（`matrix_conf_transpose_apply`）。
冪（`def_matrix_power` の `K = ℂ`）は `A^0 := I`、`A^{m+1} := A^m A` の帰納法で定まる。mathlib の行列の冪も同じ帰納法 `npowRec` で
定義されているので、二つの式を定義を開くだけで示す（`tensorPow_pow_zero_and_succ`）。

人手の本文は演算を定めるだけで、Lean の演算との一致の主張を持たない。補題は Lean だけの段であり、
定義の一致を述べる補題なので、必要十分版は置かない。人手の `M ∈ ℤ_{≥1}` に対し、Lean は `M = 0` も許す。
-/
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionKroneckerNumbering
import Ising2D.MathematicalTools.KroneckerProductAndMultiFactorBasis.DefinitionFiniteSumOverMultiIndices
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimIdentityScalarMultipleAndDifferenceOnVectors
import Ising2D.MathematicalTools.TraceConjugateTransposeAndPositiveDefiniteness.DefinitionTrace

namespace Ising2D

open Matrix

/-- **`def_complex_matrices`**: Lean の `Matrix (Fin m) (Fin n) ℂ` は、本文の `Mat(m, n, ℂ)`（`{1,…,m} × {1,…,n}` から `ℂ` への写像の全体）と、
行と列の添字を名前を付けた写像 `finIndexToZZ` で送って対応する（Lean だけの段の補題。冒頭の説明を見よ）。
一つ目は、二つの行列が等しいことと全ての成分が等しいことが同じであること（写像の等号は点ごと）、
二つ目は、`{1,…,m} × {1,…,n}` の上の成分の割り当て `c`（`ℤ × ℤ` の上の写像の制限として与える）がどれも行列の成分になることである。 -/
theorem matrix_fin_complex_entries_determine_and_realize (m n : ℕ) :
    (∀ A B : Matrix (Fin m) (Fin n) ℂ, A = B ↔ ∀ (i : Fin m) (k : Fin n), A i k = B i k) ∧
      ∀ c : ℤ → ℤ → ℂ, ∃ A : Matrix (Fin m) (Fin n) ℂ,
        ∀ (i : Fin m) (k : Fin n), A i k = c (finIndexToZZ m i) (finIndexToZZ n k) := by
  refine ⟨fun A B => ⟨fun h i k => by rw [h], fun h => ?_⟩, fun c => ?_⟩
  · funext i k                                              -- 写像の等号は点ごと（`set_and_algebra_notation`）
    exact h i k
  · exact ⟨fun i k => c (finIndexToZZ m i) (finIndexToZZ n k), fun _ _ => rfl⟩

/-- **`def_complex_matrices`**（`Mat(2^M, ℂ)`）: Lean の `Matrix (Conf M) (Conf M) ℂ`（添字が多重添字の集合 `𝓘_M`）は、成分を `ν^{-1}` で
番号へ移すと本文の `Mat(n, ℂ)`（`n = 2^M`）と対応する（Lean だけの段の補題。冒頭の説明を見よ）。一つ目は、二つの行列が等しいことと
番号で読んだ全ての成分 `A (ν^{-1}(i)) (ν^{-1}(k))` が等しいことが同じであること、二つ目は、番号の上の成分の割り当て `C` がどれも行列の成分になることである。
`ν^{-1}` は `σ` で、`ν(σ(k)) = finIndexToZZ n k`（`exists_inverse_of_kronecker_numbering`）によって定まる。 -/
theorem tensorPow_entries_by_kronecker_numbering (M : ℕ) :
    ∀ (n : ℕ), (∀ I : Conf M, ∃ k : Fin n, kroneckerNumbering I = finIndexToZZ n k) →
      ∀ (σ : Fin n → Conf M), (∀ k, kroneckerNumbering (σ k) = finIndexToZZ n k) →
        (∀ A B : Matrix (Conf M) (Conf M) ℂ, A = B ↔ ∀ i k : Fin n, A (σ i) (σ k) = B (σ i) (σ k)) ∧
          ∀ C : Matrix (Fin n) (Fin n) ℂ, ∃ A : Matrix (Conf M) (Conf M) ℂ, ∀ i k : Fin n, A (σ i) (σ k) = C i k := by
  intro n hord σ hσ
  -- `σ` の単射は `finIndexToZZ n` の単射から（`finIndexToZZ_bijective_onto_index_set`）
  have hinj : ∀ k k' : Fin n, σ k = σ k' → k = k' := fun k k' h =>
    (finIndexToZZ_bijective_onto_index_set n).1 k k' (by rw [← hσ, ← hσ, h])
  -- `σ` の全射は `ν` の単射から（`kronecker_numbering_injective`）
  have hsurj : ∀ I : Conf M, ∃ k : Fin n, σ k = I := fun I => by
    obtain ⟨k, hk⟩ := hord I
    exact ⟨k, kronecker_numbering_injective _ _ (by rw [hσ, hk])⟩
  refine ⟨fun A B => ⟨fun h i k => by rw [h], fun h => ?_⟩, fun C => ?_⟩
  · funext I K                                              -- 写像の等号は点ごと（`set_and_algebra_notation`）
    obtain ⟨i, rfl⟩ := hsurj I
    obtain ⟨k, rfl⟩ := hsurj K
    exact h i k
  · classical
    refine ⟨fun I K => C (Classical.choose (hsurj I)) (Classical.choose (hsurj K)), fun i k => ?_⟩
    show C (Classical.choose (hsurj (σ i))) (Classical.choose (hsurj (σ k))) = C i k
    rw [hinj _ _ (Classical.choose_spec (hsurj (σ i))), hinj _ _ (Classical.choose_spec (hsurj (σ k)))]

/-- **`def_identity_matrix`**: Lean の `Matrix (Conf M) (Conf M) ℂ`（略記 `TensorPow M`）の単位行列の成分 `1 (ν^{-1}(i)) (ν^{-1}(k))` は、本文の
`(I_{Mat(n,ℂ)})_{ij} := δ_{ij}`（`n = 2^M`、`def_kronecker_delta`）の `j → k` の右辺に等しい（Lean だけの段の補題。冒頭の説明を見よ）。
mathlib の単位行列の成分は `ν^{-1}(i) = ν^{-1}(k)` かどうかで決まり、`ν^{-1}` の単射によりそれは `i = k` かどうかと同じである。 -/
theorem matrix_conf_one_apply_eq_identity_matrix (M : ℕ) :
    ∀ (n : ℕ) (σ : Fin n → Conf M), (∀ k, kroneckerNumbering (σ k) = finIndexToZZ n k) →
      ∀ (i k : Fin n), (1 : Matrix (Conf M) (Conf M) ℂ) (σ i) (σ k) = kroneckerDelta i k := by
  intro n σ hσ i k
  by_cases hik : i = k
  · subst hik
    calc (1 : Matrix (Conf M) (Conf M) ℂ) (σ i) (σ i)
        = 1 := Matrix.one_apply_eq _                       -- mathlib の単位行列の対角成分
      _ = kroneckerDelta i i := (kroneckerDelta_self i).symm  -- `def_kronecker_delta` の `i = k` の場合
  · -- `ν^{-1}` の単射: `ν(ν^{-1}(i)) = finIndexToZZ n i` と `finIndexToZZ n` の単射から
    have hσik : σ i ≠ σ k := fun h =>
      hik ((finIndexToZZ_bijective_onto_index_set n).1 i k (by rw [← hσ, ← hσ, h]))
    calc (1 : Matrix (Conf M) (Conf M) ℂ) (σ i) (σ k)
        = 0 := Matrix.one_apply_ne hσik                    -- mathlib の単位行列の対角でない成分
      _ = kroneckerDelta i k := (kroneckerDelta_of_ne hik).symm  -- `def_kronecker_delta` の `i ≠ k` の場合

/-- **`def_identity_matrix`**（`TensorPow M` と書いた形）: 上の補題を、`Matrix (Conf M) (Conf M) ℂ` の略記 `TensorPow M` で書いたもの。 -/
theorem tensorPow_one_apply_eq_identity_matrix (M : ℕ) :
    ∀ (n : ℕ) (σ : Fin n → Conf M), (∀ k, kroneckerNumbering (σ k) = finIndexToZZ n k) →
      ∀ (i k : Fin n), (1 : TensorPow M) (σ i) (σ k) = kroneckerDelta i k :=
  matrix_conf_one_apply_eq_identity_matrix M

/-- **`def_matrix_scalar_multiple`**: Lean の `Matrix (Conf M) (Conf M) ℂ`（本文の `Mat(2^M, ℂ)`）のスカラー倍の成分は、本文の `(aA)_{ij} := a A_{ij}` を
番号 `i = ν(I)`・`j = ν(K)` で読んだもの `(aA)_{IK} = a A_{IK}` である（Lean だけの段の補題。冒頭の説明を見よ）。 -/
theorem matrix_conf_smul_apply {M : ℕ} (a : ℂ) (A : Matrix (Conf M) (Conf M) ℂ) (I K : Conf M) :
    (a • A) I K = a * A I K :=
  rfl                                                     -- mathlib の行列のスカラー倍は成分ごと

/-- **`def_matrix_scalar_multiple`**（`TensorPow M` と書いた形）: 上の補題を、`Matrix (Conf M) (Conf M) ℂ` の略記 `TensorPow M` で書いたもの。 -/
theorem tensorPow_smul_apply {M : ℕ} (a : ℂ) (A : TensorPow M) (I K : Conf M) :
    (a • A) I K = a * A I K :=
  matrix_conf_smul_apply a A I K

/-- **`def_matrix_sum`**: Lean の `Matrix (Conf M) (Conf M) ℂ`（本文の `Mat(2^M, ℂ)`）の和の成分は、本文の `(A + B)_{ij} := A_{ij} + B_{ij}` を
番号 `i = ν(I)`・`j = ν(K)` で読んだもの `(A + B)_{IK} = A_{IK} + B_{IK}` である（Lean だけの段の補題。冒頭の説明を見よ）。 -/
theorem matrix_conf_add_apply {M : ℕ} (A B : Matrix (Conf M) (Conf M) ℂ) (I K : Conf M) :
    (A + B) I K = A I K + B I K :=
  rfl                                                     -- mathlib の行列の和は成分ごと

/-- **`def_matrix_sum`**（左の項を略記 `TensorPow M`、右の項を `Matrix (Conf M) (Conf M) ℂ` で書いた形）: 上の補題の書き方を変えたもの
（mathlib の行列の積の値の型は `Matrix (Conf M) (Conf M) ℂ` と書かれるので、右の項が積である和（`A + εG` など）がこの書き方になる）。 -/
theorem tensorPow_add_matrix_conf_apply {M : ℕ} (A : TensorPow M) (B : Matrix (Conf M) (Conf M) ℂ) (I K : Conf M) :
    (A + B) I K = A I K + B I K :=
  matrix_conf_add_apply A B I K

/-- **`def_matrix_sum`**（`TensorPow M` と書いた形）: 上の補題を、両方の項を略記 `TensorPow M` で書いたもの。 -/
theorem tensorPow_add_apply {M : ℕ} (A B : TensorPow M) (I K : Conf M) :
    (A + B) I K = A I K + B I K :=
  tensorPow_add_matrix_conf_apply A B I K

/-- **`def_zero_matrix`**: Lean の `Matrix (Conf M) (Conf M) ℂ`（本文の `Mat(2^M, ℂ)`）の零行列の成分は、本文の `O_{ik} := 0` を
番号 `i = ν(I)`・`k = ν(K)` で読んだもの `O_{IK} = 0` である（Lean だけの段の補題。冒頭の説明を見よ）。 -/
theorem matrix_conf_zero_apply {M : ℕ} (I K : Conf M) :
    (0 : Matrix (Conf M) (Conf M) ℂ) I K = 0 :=
  rfl                                                     -- mathlib の零行列の成分

/-- **`def_zero_matrix`**（`TensorPow M` と書いた形）: 上の補題を、`Matrix (Conf M) (Conf M) ℂ` の略記 `TensorPow M` で書いたもの。 -/
theorem tensorPow_zero_apply {M : ℕ} (I K : Conf M) :
    (0 : TensorPow M) I K = 0 :=
  matrix_conf_zero_apply I K

/-- **`def_zero_matrix`**（`p = 1`、零ベクトル）: Lean の数ベクトル `Conf M → ℂ`（本文の `ℂ^{2^M}` の元を、第 `k` 成分を `ν^{-1}(k)` での値として持つ）の
零ベクトルの成分は、本文の `O_{k1} := 0` を番号 `k = ν(I)` で読んだもの `0_I = 0` である（Lean だけの段の補題。冒頭の説明を見よ）。 -/
theorem confVec_zero_apply {M : ℕ} (I : Conf M) :
    (0 : Conf M → ℂ) I = 0 :=
  rfl                                                     -- mathlib の関数の零は成分ごとの零

/-- **`def_matrix_scalar_multiple`**（`n = 1`、数ベクトル）: Lean の数ベクトル `Conf M → ℂ`（本文の `ℂ^{2^M}` の元）のスカラー倍の成分は、
本文の `(aA)_{ij} := a A_{ij}` の `n = 1`（`j = 1`）を番号 `i = ν(I)` で読んだもの `(af)_I = a f_I` である（Lean だけの段の補題。冒頭の説明を見よ）。 -/
theorem confVec_smul_apply {M : ℕ} (a : ℂ) (f : Conf M → ℂ) (I : Conf M) :
    (a • f) I = a * f I :=
  rfl                                                     -- mathlib の関数のスカラー倍は成分ごと

/-- **`def_matrix_difference`**（`p = 1`、数ベクトル）: Lean の数ベクトル `Conf M → ℂ`（本文の `ℂ^{2^M}` の元）の差の成分は、
本文の `(A - B)_{k1} := A_{k1} - B_{k1}` を番号 `k = ν(I)` で読んだもの `(f - g)_I = f_I - g_I` である（Lean だけの段の補題。冒頭の説明を見よ）。 -/
theorem confVec_sub_apply {M : ℕ} (f g : Conf M → ℂ) (I : Conf M) :
    (f - g) I = f I - g I :=
  rfl                                                     -- mathlib の関数の差は成分ごと

/-- **`def_matrix_negation`**: Lean の `Matrix (Conf M) (Conf M) ℂ`（本文の `Mat(2^M, ℂ)`）の符号反転の成分は、本文の `(-A)_{ik} := -A_{ik}` を
番号 `i = ν(I)`・`k = ν(K)` で読んだもの `(-A)_{IK} = -A_{IK}` である（Lean だけの段の補題。冒頭の説明を見よ）。 -/
theorem matrix_conf_neg_apply {M : ℕ} (A : Matrix (Conf M) (Conf M) ℂ) (I K : Conf M) :
    (-A) I K = -A I K :=
  rfl                                                     -- mathlib の行列の符号反転は成分ごと

/-- **`def_matrix_negation`**（`TensorPow M` と書いた形）: 上の補題を、`Matrix (Conf M) (Conf M) ℂ` の略記 `TensorPow M` で書いたもの。 -/
theorem tensorPow_neg_apply {M : ℕ} (A : TensorPow M) (I K : Conf M) :
    (-A) I K = -A I K :=
  matrix_conf_neg_apply A I K

/-- **`def_matrix_transpose`**: Lean の `Matrix (Conf M) (Conf M) ℂ`（本文の `Mat(2^M, ℂ)`）の転置の成分は、本文の `(B^⊤)_{pq} := B_{qp}` を
番号 `p = ν(K)`・`q = ν(L)` で読んだもの `(A^⊤)_{KL} = A_{LK}` である（Lean だけの段の補題。冒頭の説明を見よ）。 -/
theorem matrix_conf_transpose_apply {M : ℕ} (A : Matrix (Conf M) (Conf M) ℂ) (K L : Conf M) :
    Aᵀ K L = A L K :=
  rfl                                                     -- mathlib の行列の転置は成分の位置を入れ替える

/-- **`def_matrix_difference`**: Lean の `Matrix (Conf M) (Conf M) ℂ`（本文の `Mat(2^M, ℂ)`）の差の成分は、本文の `(A - B)_{ik} := A_{ik} - B_{ik}` を
番号 `i = ν(I)`・`k = ν(K)` で読んだもの `(A - B)_{IK} = A_{IK} - B_{IK}` である（Lean だけの段の補題。冒頭の説明を見よ）。 -/
theorem matrix_conf_sub_apply {M : ℕ} (A B : Matrix (Conf M) (Conf M) ℂ) (I K : Conf M) :
    (A - B) I K = A I K - B I K :=
  rfl                                                     -- mathlib の行列の差は成分ごと

/-- **`def_matrix_difference`**（左の項を `Matrix (Conf M) (Conf M) ℂ`、右の項を略記 `TensorPow M` で書いた形）: 上の補題の書き方を変えたもの
（mathlib の行列の積の値の型は `Matrix (Conf M) (Conf M) ℂ` と書かれるので、左の項が積である差（`AB - C` など）がこの書き方になる）。 -/
theorem matrix_conf_sub_tensorPow_apply {M : ℕ} (A : Matrix (Conf M) (Conf M) ℂ) (B : TensorPow M) (I K : Conf M) :
    (A - B) I K = A I K - B I K :=
  matrix_conf_sub_apply A B I K

/-- **`def_matrix_difference`**（上の補題の差の値を略記 `TensorPow M` と書いた形）: 差を `TensorPow M` の元として書く主張
（`H = Σ … - YZ` の右辺など）がこの書き方になる。主張の `HSub.hSub (γ := TensorPow M) A B` は `A - B` の値の型をそう書いたものである。 -/
theorem matrix_conf_sub_tensorPow_apply_as_tensorPow {M : ℕ} (A : Matrix (Conf M) (Conf M) ℂ) (B : TensorPow M) (I K : Conf M) :
    (HSub.hSub (γ := TensorPow M) A B) I K = A I K - B I K :=
  matrix_conf_sub_tensorPow_apply A B I K

/-- **`def_matrix_difference`**（左の項を略記 `TensorPow M`、右の項を `Matrix (Conf M) (Conf M) ℂ` で書いた形）: 上の補題の左右の書き方を入れ替えたもの
（右の項が積である差（`Q - 2(nQ)` など）がこの書き方になる）。 -/
theorem tensorPow_sub_matrix_conf_apply {M : ℕ} (A : TensorPow M) (B : Matrix (Conf M) (Conf M) ℂ) (I K : Conf M) :
    (A - B) I K = A I K - B I K :=
  matrix_conf_sub_tensorPow_apply_as_tensorPow A B I K

/-- **`def_matrix_difference`**（`TensorPow M` と書いた形）: 上の補題を、両方の項を略記 `TensorPow M` で書いたもの。 -/
theorem tensorPow_sub_apply {M : ℕ} (A B : TensorPow M) (I K : Conf M) :
    (A - B) I K = A I K - B I K :=
  tensorPow_sub_matrix_conf_apply A B I K

/-- **`mat_mult`**: Lean の `Matrix (Conf M) (Conf M) ℂ`（略記 `TensorPow M`）の積の成分を `ν^{-1}` で番号へ移すと、本文の `(AB)_{ik} := Σ_{j=1}^{n} A_{ij} B_{jk}`（`n = 2^M`）の
右辺に等しい（Lean だけの段の補題。冒頭の説明を見よ）。mathlib の積の成分は `𝓘_M`（Lean の `Conf M`）の上の和で、それを番号の上の和へ移すのは
`def_finite_sum_of_complex_numbers_over_multi_indices`（`finset_sum_conf_complex_eq_finite_sum_over_multi_indices`）である。 -/
theorem matrix_conf_mul_apply_eq_mat_mult (M : ℕ) :
    ∀ (n : ℕ), (∀ I : Conf M, ∃ k : Fin n, kroneckerNumbering I = finIndexToZZ n k) →
      ∀ (σ : Fin n → Conf M), (∀ k, kroneckerNumbering (σ k) = finIndexToZZ n k) →
        ∀ (A B : Matrix (Conf M) (Conf M) ℂ) (i k : Fin n),
          (A * B) (σ i) (σ k) = ∑ j : Fin n, A (σ i) (σ j) * B (σ j) (σ k) := by
  intro n hord σ hσ A B i k
  calc (A * B) (σ i) (σ k)
      = ∑ J : Conf M, A (σ i) J * B J (σ k) := Matrix.mul_apply  -- mathlib の行列の積の成分
    _ = ∑ j : Fin n, A (σ i) (σ j) * B (σ j) (σ k) :=
        finset_sum_conf_complex_eq_finite_sum_over_multi_indices M n hord σ hσ _
                                                            -- `def_finite_sum_of_complex_numbers_over_multi_indices`

/-- **`mat_mult`**（`TensorPow M` と書いた形）: 上の補題を、`Matrix (Conf M) (Conf M) ℂ` の略記 `TensorPow M` で書いたもの。 -/
theorem tensorPow_mul_apply_eq_mat_mult (M : ℕ) :
    ∀ (n : ℕ), (∀ I : Conf M, ∃ k : Fin n, kroneckerNumbering I = finIndexToZZ n k) →
      ∀ (σ : Fin n → Conf M), (∀ k, kroneckerNumbering (σ k) = finIndexToZZ n k) →
        ∀ (A B : TensorPow M) (i k : Fin n),
          (A * B) (σ i) (σ k) = ∑ j : Fin n, A (σ i) (σ j) * B (σ j) (σ k) :=
  matrix_conf_mul_apply_eq_mat_mult M

/-- **`mat_mult`**（`𝓘_M` の添字の形）: `TensorPow M` の積の成分は `(AB)_{IK} = Σ_{J∈𝓘_M} A_{IJ} B_{JK}` である。
`I = ν^{-1}(i)`・`K = ν^{-1}(k)` と書いて `tensorPow_mul_apply_eq_mat_mult` で番号の上の和にし、
`def_finite_sum_of_complex_numbers_over_multi_indices` で `𝓘_M` の上の和へ戻す（Lean だけの段。本文の和の添字を `𝓘_M` の元で書く証明の段が使う）。 -/
theorem tensorPow_mul_apply {M : ℕ} (A B : TensorPow M) (I K : Conf M) :
    (A * B) I K = ∑ J : Conf M, A I J * B J K := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  -- `ν^{-1}` の全射（`kronecker_numbering_injective`）: `I = σ(i)`・`K = σ(k)`
  obtain ⟨i, hi⟩ := hord I
  obtain ⟨k, hk⟩ := hord K
  have hI : σ i = I := kronecker_numbering_injective _ _ (by rw [hσ, hi])
  have hK : σ k = K := kronecker_numbering_injective _ _ (by rw [hσ, hk])
  subst hI hK
  calc (A * B) (σ i) (σ k)
      = ∑ j : Fin n, A (σ i) (σ j) * B (σ j) (σ k) :=
        tensorPow_mul_apply_eq_mat_mult M n hord σ hσ A B i k  -- `mat_mult`
    _ = ∑ J : Conf M, A (σ i) J * B J (σ k) :=
        (finset_sum_conf_complex_eq_finite_sum_over_multi_indices M n hord σ hσ
          (fun J => A (σ i) J * B J (σ k))).symm
                                                            -- `def_finite_sum_of_complex_numbers_over_multi_indices`

/-- **`mat_mult`**（左の因子を `Matrix (Conf M) (Conf M) ℂ`、右の因子を略記 `TensorPow M` で書いた形）: 二つは同じ型なので、
証明は `matrix_conf_mul_apply_eq_mat_mult` と同じである（Lean だけの段の補題。mathlib の行列の積の値の型は `Matrix (Conf M) (Conf M) ℂ` と書かれるので、
積にさらに `TensorPow M` の行列を右から掛けた `(AB)C` の外側の積がこの書き方になる）。 -/
theorem matrix_conf_mul_tensorPow_apply_eq_mat_mult (M : ℕ) :
    ∀ (n : ℕ), (∀ I : Conf M, ∃ k : Fin n, kroneckerNumbering I = finIndexToZZ n k) →
      ∀ (σ : Fin n → Conf M), (∀ k, kroneckerNumbering (σ k) = finIndexToZZ n k) →
        ∀ (A : Matrix (Conf M) (Conf M) ℂ) (B : TensorPow M) (i k : Fin n),
          (A * B) (σ i) (σ k) = ∑ j : Fin n, A (σ i) (σ j) * B (σ j) (σ k) :=
  matrix_conf_mul_apply_eq_mat_mult M

/-- **`mat_mult`**（左の因子を略記 `TensorPow M`、右の因子を `Matrix (Conf M) (Conf M) ℂ` で書いた形）: 上の補題の左右を入れ替えた書き方
（`TensorPow M` の行列に積 `BC` を右から掛けた `A(BC)` の外側の積がこの書き方になる）。 -/
theorem tensorPow_mul_matrix_conf_apply_eq_mat_mult (M : ℕ) :
    ∀ (n : ℕ), (∀ I : Conf M, ∃ k : Fin n, kroneckerNumbering I = finIndexToZZ n k) →
      ∀ (σ : Fin n → Conf M), (∀ k, kroneckerNumbering (σ k) = finIndexToZZ n k) →
        ∀ (A : TensorPow M) (B : Matrix (Conf M) (Conf M) ℂ) (i k : Fin n),
          (A * B) (σ i) (σ k) = ∑ j : Fin n, A (σ i) (σ j) * B (σ j) (σ k) :=
  matrix_conf_mul_apply_eq_mat_mult M

/-- **`mat_mult`**（`𝓘_M` の添字の形、左の因子を `Matrix (Conf M) (Conf M) ℂ` で書いた形）: `tensorPow_mul_apply` と同じ段を
`matrix_conf_mul_tensorPow_apply_eq_mat_mult` で辿る。 -/
theorem matrix_conf_mul_tensorPow_apply {M : ℕ} (A : Matrix (Conf M) (Conf M) ℂ) (B : TensorPow M) (I K : Conf M) :
    (A * B) I K = ∑ J : Conf M, A I J * B J K := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  -- `ν^{-1}` の全射（`kronecker_numbering_injective`）: `I = σ(i)`・`K = σ(k)`
  obtain ⟨i, hi⟩ := hord I
  obtain ⟨k, hk⟩ := hord K
  have hI : σ i = I := kronecker_numbering_injective _ _ (by rw [hσ, hi])
  have hK : σ k = K := kronecker_numbering_injective _ _ (by rw [hσ, hk])
  subst hI hK
  calc (A * B) (σ i) (σ k)
      = ∑ j : Fin n, A (σ i) (σ j) * B (σ j) (σ k) :=
        matrix_conf_mul_tensorPow_apply_eq_mat_mult M n hord σ hσ A B i k  -- `mat_mult`
    _ = ∑ J : Conf M, A (σ i) J * B J (σ k) :=
        (finset_sum_conf_complex_eq_finite_sum_over_multi_indices M n hord σ hσ
          (fun J => A (σ i) J * B J (σ k))).symm
                                                            -- `def_finite_sum_of_complex_numbers_over_multi_indices`

/-- **`mat_mult`**（`𝓘_M` の添字の形、右の因子を `Matrix (Conf M) (Conf M) ℂ` で書いた形）: `tensorPow_mul_apply` と同じ段を
`tensorPow_mul_matrix_conf_apply_eq_mat_mult` で辿る。 -/
theorem tensorPow_mul_matrix_conf_apply {M : ℕ} (A : TensorPow M) (B : Matrix (Conf M) (Conf M) ℂ) (I K : Conf M) :
    (A * B) I K = ∑ J : Conf M, A I J * B J K := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  -- `ν^{-1}` の全射（`kronecker_numbering_injective`）: `I = σ(i)`・`K = σ(k)`
  obtain ⟨i, hi⟩ := hord I
  obtain ⟨k, hk⟩ := hord K
  have hI : σ i = I := kronecker_numbering_injective _ _ (by rw [hσ, hi])
  have hK : σ k = K := kronecker_numbering_injective _ _ (by rw [hσ, hk])
  subst hI hK
  calc (A * B) (σ i) (σ k)
      = ∑ j : Fin n, A (σ i) (σ j) * B (σ j) (σ k) :=
        tensorPow_mul_matrix_conf_apply_eq_mat_mult M n hord σ hσ A B i k  -- `mat_mult`
    _ = ∑ J : Conf M, A (σ i) J * B J (σ k) :=
        (finset_sum_conf_complex_eq_finite_sum_over_multi_indices M n hord σ hσ
          (fun J => A (σ i) J * B J (σ k))).symm
                                                            -- `def_finite_sum_of_complex_numbers_over_multi_indices`

/-- **`mat_mult`**（`p = 1`）: Lean の `TensorPow M` の行列と数ベクトル `f : Conf M → ℂ` の積の成分を `ν^{-1}` で番号へ移すと、
本文の `(Aa)_{i1} = Σ_{j=1}^{n} A_{ij} a_{j1}`（`n = 2^M`、`def_complex_number_vectors` の第 `j` 成分 `a_j := a_{j1}` が `f (ν^{-1}(j))`）の右辺に等しい
（Lean だけの段の補題。冒頭の説明を見よ）。
mathlib の積の成分は `𝓘_M`（Lean の `Conf M`）の上の和で、それを番号の上の和へ移すのは
`def_finite_sum_of_complex_numbers_over_multi_indices`（`finset_sum_conf_complex_eq_finite_sum_over_multi_indices`）である。 -/
theorem tensorPow_mulVec_apply_eq_mat_mult (M : ℕ) :
    ∀ (n : ℕ), (∀ I : Conf M, ∃ k : Fin n, kroneckerNumbering I = finIndexToZZ n k) →
      ∀ (σ : Fin n → Conf M), (∀ k, kroneckerNumbering (σ k) = finIndexToZZ n k) →
        ∀ (A : TensorPow M) (f : Conf M → ℂ) (i : Fin n),
          (A *ᵥ f) (σ i) = ∑ j : Fin n, A (σ i) (σ j) * f (σ j) := by
  intro n hord σ hσ A f i
  calc (A *ᵥ f) (σ i)
      = ∑ J : Conf M, A (σ i) J * f J := rfl                -- mathlib の行列とベクトルの積の成分
    _ = ∑ j : Fin n, A (σ i) (σ j) * f (σ j) :=
        finset_sum_conf_complex_eq_finite_sum_over_multi_indices M n hord σ hσ _
                                                            -- `def_finite_sum_of_complex_numbers_over_multi_indices`

/-- **`mat_mult`**（`p = 1`、`𝓘_M` の添字の形）: `TensorPow M` の行列と数ベクトルの積の成分は `(Af)_I = Σ_{J∈𝓘_M} A_{IJ} f_J` である。
`I = ν^{-1}(i)` と書いて `tensorPow_mulVec_apply_eq_mat_mult` で番号の上の和にし、
`def_finite_sum_of_complex_numbers_over_multi_indices` で `𝓘_M` の上の和へ戻す（Lean だけの段。本文の和の添字を `𝓘_M` の元で書く証明の段が使う）。 -/
theorem tensorPow_mulVec_apply {M : ℕ} (A : TensorPow M) (f : Conf M → ℂ) (I : Conf M) :
    (A *ᵥ f) I = ∑ J : Conf M, A I J * f J := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  -- `ν^{-1}` の全射（`kronecker_numbering_injective`）: `I = σ(i)`
  obtain ⟨i, hi⟩ := hord I
  have hI : σ i = I := kronecker_numbering_injective _ _ (by rw [hσ, hi])
  subst hI
  calc (A *ᵥ f) (σ i)
      = ∑ j : Fin n, A (σ i) (σ j) * f (σ j) :=
        tensorPow_mulVec_apply_eq_mat_mult M n hord σ hσ A f i  -- `mat_mult` の `p = 1`
    _ = ∑ J : Conf M, A (σ i) J * f J :=
        (finset_sum_conf_complex_eq_finite_sum_over_multi_indices M n hord σ hσ
          (fun J => A (σ i) J * f J)).symm
                                                            -- `def_finite_sum_of_complex_numbers_over_multi_indices`

/-- **`def_trace`**: Lean の `TensorPow M` のトレースを `ν^{-1}` で番号へ移すと、本文の `tr(A) := Σ_{k=1}^{n} A_{kk}`（`n = 2^M`）の
右辺に等しい（Lean だけの段の補題。冒頭の説明を見よ）。mathlib の `Matrix.trace` の定義を開いた対角成分の和は `𝓘_M`（Lean の `Conf M`）の
上の和で、それを番号の上の和へ移すのは `def_finite_sum_of_complex_numbers_over_multi_indices`（`finset_sum_conf_complex_eq_finite_sum_over_multi_indices`）である。 -/
theorem tensorPow_trace_eq_def_trace (M : ℕ) :
    ∀ (n : ℕ), (∀ I : Conf M, ∃ k : Fin n, kroneckerNumbering I = finIndexToZZ n k) →
      ∀ (σ : Fin n → Conf M), (∀ k, kroneckerNumbering (σ k) = finIndexToZZ n k) →
        ∀ (A : TensorPow M), A.trace = ∑ k : Fin n, A (σ k) (σ k) := by
  intro n hord σ hσ A
  calc A.trace
      = ∑ K : Conf M, A K K := rfl                          -- mathlib の `Matrix.trace` の定義を開く（Lean だけの段）
    _ = ∑ k : Fin n, A (σ k) (σ k) :=
        finset_sum_conf_complex_eq_finite_sum_over_multi_indices M n hord σ hσ _
                                                            -- `def_finite_sum_of_complex_numbers_over_multi_indices`

/-- **`def_trace`**（`𝓘_M` の添字の形）: `TensorPow M` のトレースは `tr(A) = Σ_{I∈𝓘_M} A_{II}` である。
`tensorPow_trace_eq_def_trace` で番号の上の和にし、`def_finite_sum_of_complex_numbers_over_multi_indices` で `𝓘_M` の上の和へ戻す
（Lean だけの段。本文の和の添字を `𝓘_M` の元で書く証明の段が使う）。 -/
theorem tensorPow_trace_apply {M : ℕ} (A : TensorPow M) :
    A.trace = ∑ I : Conf M, A I I := by
  obtain ⟨n, σ, hord, hσ⟩ := exists_inverse_of_kronecker_numbering M
  calc A.trace
      = ∑ k : Fin n, A (σ k) (σ k) := tensorPow_trace_eq_def_trace M n hord σ hσ A  -- `def_trace`
    _ = ∑ I : Conf M, A I I :=
        (finset_sum_conf_complex_eq_finite_sum_over_multi_indices M n hord σ hσ (fun I => A I I)).symm
                                                            -- `def_finite_sum_of_complex_numbers_over_multi_indices`

/-- **`def_matrix_power`**（`K = ℂ`、`Mat(2^M, ℂ)`）: Lean の `TensorPow M` の冪 `A ^ m`（mathlib の `Monoid.npow`）は、本文の
`A^0 := I`、`A^{m+1} := A^m A` の二つの式を満たす（Lean だけの段の補題。冒頭の説明を見よ）。右辺の積は `mat_mult`、
`I` は `def_identity_matrix` の具体版（mathlib の `*` と `1`。一致は上の補題）である。mathlib の行列の冪は
`npowRec`（`a^0 := 1`、`a^{m+1} := a^m * a`）で定義されているので、二つの式はどちらも定義を開くだけで成り立つ。 -/
theorem tensorPow_pow_zero_and_succ {M : ℕ} (A : TensorPow M) :
    A ^ 0 = (1 : TensorPow M) ∧ ∀ m : ℕ, A ^ (m + 1) = A ^ m * A :=
  ⟨rfl, fun _ => rfl⟩                                       -- mathlib の冪 `npowRec` の定義を開く

/-- **`def_matrix_power`**（`K = ℂ`、添字が `Fin` の場合）: `A^0 = I`、`A^{m+1} = A^m A`（mathlib の冪 `npowRec` の定義を開く）。 -/
theorem matrix_fin_pow_zero_and_succ {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) :
    A ^ 0 = (1 : Matrix (Fin n) (Fin n) ℂ) ∧ ∀ m : ℕ, A ^ (m + 1) = A ^ m * A :=
  ⟨rfl, fun _ => rfl⟩

/-- **`def_matrix_power`**（`K = ℂ`、`Mat(2^M, ℂ)` を `Matrix (Conf M) (Conf M) ℂ` と書いた形）: `tensorPow_pow_zero_and_succ` と同じく、mathlib の冪は本文の
`A^0 := I`、`A^{m+1} := A^m A` の二つの式を満たす。積と単位行列は `Matrix (Conf M) (Conf M) ℂ` の上のもので、本文との一致は
`matrix_conf_mul_apply_eq_mat_mult`・`matrix_conf_one_apply_eq_identity_matrix` である。行列の積の値の型は mathlib では
`Matrix (Conf M) (Conf M) ℂ` と書かれるので、積の冪（例: `(UAU^{-1})^k`）はこの形になる。 -/
theorem matrix_conf_pow_zero_and_succ {M : ℕ} (A : Matrix (Conf M) (Conf M) ℂ) :
    A ^ 0 = (1 : Matrix (Conf M) (Conf M) ℂ) ∧ ∀ m : ℕ, A ^ (m + 1) = A ^ m * A :=
  ⟨rfl, fun _ => rfl⟩                                       -- mathlib の冪 `npowRec` の定義を開く

end Ising2D
