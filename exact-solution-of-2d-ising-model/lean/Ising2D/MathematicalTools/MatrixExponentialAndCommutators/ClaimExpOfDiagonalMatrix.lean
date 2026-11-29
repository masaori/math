/-
# 対角行列の指数関数（**具体版**）

対応する人手証明（正本は `structured-latex/content/004_transfer_matrix.ts`）:

* `bridge_003_claim_exp_of_diagonal`（ラベル **`exp_of_diagonal_matrix`**）

原文の主張: `D` が対角行列で対角成分が `d_k` なら
`exp(D)_{kk} = e^{d_k}`, `exp(D)_{kl} = 0 (k ≠ l)`。

**必要十分版**: `Ising2D/NecSuf/ExpDiagonal.lean`。具体版の主張をその特殊化として導くのは
`ClaimExpOfDiagonalMatrixFromNecSuf.lean`（具体版はそれを使わない）。

## 人手証明との対応

`matrixExp_diagonal_apply` の証明の中の `have` が、人手の中間目標と 1 対 1 に対応する。

| 人手 | Lean |
| --- | --- |
| 中間目標「対角行列の積」の `k ≠ l` の 3 行（`mat_mult` → `j ≠ k` の項は `P_{kj} = 0` → `Q_{kl} = 0`） | `hmul_ne` の `calc` の 3 段 |
| 同じく `(PQ)_{kk}` の 2 行（`mat_mult` → `j ≠ k` の項は `P_{kj} = 0`） | `hmul_eq` の `calc` の 2 段 |
| 中間目標「対角行列の冪」の `p = 0` の非対角 3 行・対角 4 行と、`p → p+1` の非対角 2 行・対角 5 行 | `hpow` の `zero`・`succ` の枝の `calc`（同じ段の数） |
| 中間目標「指数級数の部分和の成分」の対角 4 行・非対角 5 行 | `hS_eq` の `calc` の 5 段（最後の段は本文に無い `(1/p!) d_k^p = d_k^p/p!` の書き換え）・`hS_ne` の `calc` の 5 段 |
| 中間目標「極限」の `(S_N)_{kl} → exp(D)_{kl}`（`def_exp` (1)・`exp_converges` (1b)） | `hE`・`hE_kl` |
| 同じく `k ≠ l` の `|(S_N)_{kl} − 0| = |0 − 0| = |0| = 0 → 0` の 4 行と、それが `def_matrix_norm` の `ℂ` の列の収束であること、`scalar_limit_is_unique` | `habs` の `calc` の 3 段と `tendsto_const_nhds`、`hs_ne`（`tendsto_iff_norm_sub_tendsto_zero`）、`tendsto_nhds_unique` |
| 同じく `k = l` の `|(S_N)_{kk} − exp(d_k)| = |Σ_{p=0}^{N} d_k^p/p! − exp(d_k)| → 0` の 2 行（`scalar_exp_is_limit_of_partial_sums`）と、それが `def_matrix_norm` の `ℂ` の列の収束であること、`scalar_limit_is_unique` | `hdiag`（1 段）と `complex_exp_partial_sum_tendsto`、`hs_eq`（`tendsto_iff_norm_sub_tendsto_zero`）、`tendsto_nhds_unique` |
| 主張の「すなわち `exp(D)` も対角行列で、対角成分は `exp(d_k)`」 | `matrixExp_diagonal`（`Matrix.ext`） |

* 人手の `D` は対角成分 `d_k := D_{kk}` を持つ対角行列（`def_diagonal_matrix`）で、Lean は `D := Matrix.diagonal d` と置く。
  `D` が対角行列であることと `D_{kk} = d_k` は `Matrix.diagonal` の定義（`Matrix.diagonal_apply_ne`・`Matrix.diagonal_apply_eq`）である。
* 添字は一般の有限型 `ι` で、人手の `{1,…,n}` に当たる。`mat_mult`・`def_identity_matrix`・`def_matrix_scalar_multiple` の
  Lean の具体版は添字が `Fin n` か `Conf M` に限るので、添字 `ι` の行列では定義そのもの（`Matrix.mul_apply`・`Matrix.one_apply`・
  `Matrix.smul_apply`）で開く。`def_kronecker_delta` の値は `if` の `if_neg`・`if_pos` である。
  `finite_sum_of_matrices_entrywise` は Lean の具体版が無く、mathlib の `Matrix.sum_apply` を引く。
* 行列の冪 `D^0 := I`・`D^{p+1} := D^p D`（`def_matrix_power`）は、具体版 `matrix_conf_pow_zero_and_succ` の添字が `Conf M` に
  限るので、mathlib の `pow_zero`・`pow_succ` で開く。数の冪 `d_k^0 := 1`・`d_k^{p+1} := d_k^p d_k` も `pow_zero`・`pow_succ` である。部分和の係数は、本文の実数 `1/p!` の ℂ への包含（`inclusion_rr_to_cc`）を、Lean では `(p! : ℂ)⁻¹` と読み替えて置く
  （`Representation.lean` の `matExp_hasSum` の係数と同じ形。両者が等しいことはここでは示していない）。
* `exp_converges` (1b)・`scalar_limit_is_unique`・`complex_minus_zero_is_self`・`abs_basic_properties` は Lean の具体版が無く、部分和の極限は `Representation.lean` の
  `matExp_hasSum` と同じく Frobenius ノルムを入れた `NormedSpace.exp_series_hasSum_exp'` から（完備性は直積 `ι → ι → ℂ` のもの）、極限の一意性は
  mathlib の `tendsto_nhds_unique` から、`0 − 0 = 0`・`|0| = 0` は `sub_zero`・`norm_zero` から得る。
  `scalar_exp_is_limit_of_partial_sums` は具体版 `CheckFermiSetup.complex_exp_partial_sum_tendsto`
  （`EigenvalueProblem/DiagonalizationAndExponentialForm/ClaimEigenvaluesCheckVprime.lean`）を引く。
* 行列の列・数の列の収束（`def_matrix_norm` の意味の `‖A_N − A‖ → 0`）と Lean の `Tendsto … (𝓝 A)` は、
  `tendsto_iff_norm_sub_tendsto_zero` で行き来する（人手の行ではない。収束の定義の読み替え）。
* `(S_N)_{kl} → exp(D)_{kl}` の「成分の列の収束」は、成分を取る写像の連続性（`Continuous.matrix_elem`）で行列の列の収束から得る。
-/
import Ising2D.PartitionFunction.TransferMatrixRepresentation.DefinitionConfigBasisIso
import Ising2D.Representation
import Ising2D.EigenvalueProblem.DiagonalizationAndExponentialForm.ClaimEigenvaluesCheckVprime
import Mathlib.Analysis.Normed.Algebra.MatrixExponential
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Topology.Instances.Matrix

namespace Ising2D

open NormedSpace Filter Topology

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **`exp_of_diagonal_matrix`**: `exp(D)_{kl} = exp(d_k)`（`k = l`）、`0`（`k ≠ l`）。人手の中間目標
（対角行列の積・冪・指数級数の部分和の成分・極限）を証明の中の `have` で順にたどる。 -/
theorem matrixExp_diagonal_apply (d : ι → ℂ) (k l : ι) :
    exp (Matrix.diagonal d) k l = if k = l then Complex.exp (d k) else 0 := by
  set D : Matrix ι ι ℂ := Matrix.diagonal d with hDdef
  -- `D` は対角行列で、対角成分は `d_k := D_{kk}`（`def_diagonal_matrix`）
  have hD : ∀ i j : ι, i ≠ j → D i j = 0 := fun i j h => Matrix.diagonal_apply_ne d h
  have hDd : ∀ i : ι, D i i = d i := fun i => Matrix.diagonal_apply_eq d i
  -- 中間目標: 対角行列の積（`k ≠ l` の成分）
  have hmul_ne : ∀ P Q : Matrix ι ι ℂ, (∀ i j : ι, i ≠ j → P i j = 0) → (∀ i j : ι, i ≠ j → Q i j = 0) →
      ∀ i j : ι, i ≠ j → (P * Q) i j = 0 := by
    intro P Q hP hQ i j hij
    calc (P * Q) i j
        = ∑ m, P i m * Q m j := Matrix.mul_apply                             -- `mat_mult`
      _ = P i i * Q i j :=
          Finset.sum_eq_single i (fun m _ hm => by rw [hP i m (Ne.symm hm), zero_mul])
            (fun h => absurd (Finset.mem_univ i) h)                          -- `j ≠ k` の項は `P_{kj} = 0`
      _ = 0 := by rw [hQ i j hij, mul_zero]                                  -- `k ≠ l` より `Q_{kl} = 0`
  -- 中間目標: 対角行列の積（対角成分）
  have hmul_eq : ∀ P Q : Matrix ι ι ℂ, (∀ i j : ι, i ≠ j → P i j = 0) →
      ∀ i : ι, (P * Q) i i = P i i * Q i i := by
    intro P Q hP i
    calc (P * Q) i i
        = ∑ m, P i m * Q m i := Matrix.mul_apply                             -- `mat_mult`
      _ = P i i * Q i i :=
          Finset.sum_eq_single i (fun m _ hm => by rw [hP i m (Ne.symm hm), zero_mul])
            (fun h => absurd (Finset.mem_univ i) h)                          -- `j ≠ k` の項は `P_{kj} = 0`
  -- 中間目標: 対角行列の冪（`p` に関する帰納法）
  have hpow : ∀ p : ℕ, (∀ i j : ι, i ≠ j → (D ^ p) i j = 0) ∧ ∀ i : ι, (D ^ p) i i = d i ^ p := by
    intro p
    induction p with
    | zero =>
      refine ⟨fun i j hij => ?_, fun i => ?_⟩
      · calc (D ^ 0) i j
            = (1 : Matrix ι ι ℂ) i j := by rw [pow_zero]                     -- `D^0 := I`（`def_matrix_power`）
          _ = if i = j then 1 else 0 := Matrix.one_apply                     -- `def_identity_matrix`（`δ_{kl}`）
          _ = 0 := if_neg hij                                                -- `def_kronecker_delta`（`k ≠ l`）
      · calc (D ^ 0) i i
            = (1 : Matrix ι ι ℂ) i i := by rw [pow_zero]                     -- `D^0 := I`（`def_matrix_power`）
          _ = if i = i then 1 else 0 := Matrix.one_apply                     -- `def_identity_matrix`（`δ_{kk}`）
          _ = 1 := if_pos rfl                                                -- `def_kronecker_delta`（`k = k`）
          _ = d i ^ 0 := (pow_zero (d i)).symm                               -- `d_k^0 := 1_ℂ`
    | succ p ih =>
      refine ⟨fun i j hij => ?_, fun i => ?_⟩
      · calc (D ^ (p + 1)) i j
            = (D ^ p * D) i j := by rw [pow_succ]                            -- `D^{p+1} := D^p D`（`def_matrix_power`）
          _ = 0 := hmul_ne _ _ ih.1 hD i j hij           -- 対角行列の積を `P := D^p`, `Q := D` に
      · calc (D ^ (p + 1)) i i
            = (D ^ p * D) i i := by rw [pow_succ]                            -- `D^{p+1} := D^p D`（`def_matrix_power`）
          _ = (D ^ p) i i * D i i := hmul_eq _ _ ih.1 i  -- 対角行列の積を `P := D^p`, `Q := D` に
          _ = d i ^ p * D i i := by rw [ih.2 i]                              -- 帰納法の仮定
          _ = d i ^ p * d i := by rw [hDd i]                                 -- `d_k := D_{kk}`
          _ = d i ^ (p + 1) := (pow_succ (d i) p).symm                       -- `d_k^{p+1} := d_k^p d_k`
  -- 部分和 `S_N := Σ_{p=0}^{N} (1/p!) D^p`
  set S : ℕ → Matrix ι ι ℂ := fun N => ∑ p ∈ Finset.range (N + 1), ((p.factorial : ℂ))⁻¹ • D ^ p with hSdef
  -- 中間目標: 指数級数の部分和の成分（対角成分）
  have hS_eq : ∀ (N : ℕ) (i : ι), S N i i = ∑ p ∈ Finset.range (N + 1), d i ^ p / (p.factorial : ℂ) := by
    intro N i
    calc S N i i
        = (∑ p ∈ Finset.range (N + 1), ((p.factorial : ℂ))⁻¹ • D ^ p) i i := rfl   -- `S_N` の定義
      _ = ∑ p ∈ Finset.range (N + 1), (((p.factorial : ℂ))⁻¹ • D ^ p) i i := by
          rw [Matrix.sum_apply]                                              -- `finite_sum_of_matrices_entrywise`
      _ = ∑ p ∈ Finset.range (N + 1), ((p.factorial : ℂ))⁻¹ * (D ^ p) i i := by
          simp only [Matrix.smul_apply, smul_eq_mul]     -- `def_matrix_scalar_multiple` を各項へ同時に
      _ = ∑ p ∈ Finset.range (N + 1), ((p.factorial : ℂ))⁻¹ * d i ^ p := by
          refine Finset.sum_congr rfl fun p _ => ?_
          rw [(hpow p).2 i]                              -- 上の対角行列の冪を各項へ
      _ = ∑ p ∈ Finset.range (N + 1), d i ^ p / (p.factorial : ℂ) := by
          simp only [inv_mul_eq_div]                     -- `(1/p!) d_k^p = d_k^p/p!` を各項へ（本文は四則の書き換えとして省いている）
  -- 中間目標: 指数級数の部分和の成分（`k ≠ l`）
  have hS_ne : ∀ (N : ℕ) (i j : ι), i ≠ j → S N i j = 0 := by
    intro N i j hij
    calc S N i j
        = (∑ p ∈ Finset.range (N + 1), ((p.factorial : ℂ))⁻¹ • D ^ p) i j := rfl   -- `S_N` の定義
      _ = ∑ p ∈ Finset.range (N + 1), (((p.factorial : ℂ))⁻¹ • D ^ p) i j := by
          rw [Matrix.sum_apply]                                              -- `finite_sum_of_matrices_entrywise`
      _ = ∑ p ∈ Finset.range (N + 1), ((p.factorial : ℂ))⁻¹ * (D ^ p) i j := by
          simp only [Matrix.smul_apply, smul_eq_mul]     -- `def_matrix_scalar_multiple` を各項へ同時に
      _ = ∑ p ∈ Finset.range (N + 1), ((p.factorial : ℂ))⁻¹ * 0 := by
          refine Finset.sum_congr rfl fun p _ => ?_
          rw [(hpow p).1 i j hij]                        -- 対角行列の冪より `D^p` は対角行列
      _ = 0 := by simp only [mul_zero, Finset.sum_const_zero]
  -- 中間目標: 極限。`def_exp` (1) と `exp_converges` (1b): `S_N → exp(D)`
  have hE : Tendsto S atTop (𝓝 (exp D)) := by
    letI : NormedRing (Matrix ι ι ℂ) := Matrix.frobeniusNormedRing
    letI : NormedAlgebra ℂ (Matrix ι ι ℂ) := Matrix.frobeniusNormedAlgebra
    -- 完備性は成分ごとの直積 `ι → ι → ℂ` のものを明示して渡す（インスタンスの探索に任せると、
    -- 有限次元の一般論 `FiniteDimensional.proper_real` を経由した完備性が選ばれる）
    have hc : CompleteSpace (Matrix ι ι ℂ) := inferInstanceAs (CompleteSpace (ι → ι → ℂ))
    exact ((@NormedSpace.exp_series_hasSum_exp' ℂ (Matrix ι ι ℂ) _ _ _ _ _ hc D).tendsto_sum_nat).comp
      (tendsto_add_atTop_nat 1)
  -- 成分ごとに `(S_N)_{kl} → exp(D)_{kl}`
  have hE_kl : Tendsto (fun N => S N k l) atTop (𝓝 (exp D k l)) :=
    ((continuous_id.matrix_elem k l).tendsto (exp D)).comp hE
  by_cases hkl : k = l
  · subst hkl
    rw [if_pos rfl]
    -- `k = l`: 部分和の対角成分と `exp(d_k)` の差の絶対値
    have hdiag : ∀ N : ℕ, ‖S N k k - Complex.exp (d k)‖
        = ‖∑ p ∈ Finset.range (N + 1), d k ^ p / (p.factorial : ℂ) - Complex.exp (d k)‖ := fun N => by
      rw [hS_eq N k]                                     -- 上の部分和の成分
    -- `scalar_exp_is_limit_of_partial_sums`（`x := d_k`）より右辺 → 0。これが `def_matrix_norm` の `ℂ` の列の収束 `(S_N)_{kk} → exp(d_k)` である
    have hs_eq : Tendsto (fun N => S N k k) atTop (𝓝 (Complex.exp (d k))) := by
      rw [tendsto_iff_norm_sub_tendsto_zero]
      simp only [hdiag]
      exact tendsto_iff_norm_sub_tendsto_zero.1 (CheckFermiSetup.complex_exp_partial_sum_tendsto (d k))
    exact tendsto_nhds_unique hE_kl hs_eq                -- `scalar_limit_is_unique`
  · rw [if_neg hkl]
    -- `k ≠ l`: 各項が 0 の列なので `(S_N)_{kl} → 0`
    have habs : ∀ N : ℕ, ‖S N k l - 0‖ = 0 := fun N =>
      calc ‖S N k l - 0‖
          = ‖(0 : ℂ) - 0‖ := by rw [hS_ne N k l hkl]    -- 上の部分和の成分 `(S_N)_{kl} = 0`
        _ = ‖(0 : ℂ)‖ := by rw [sub_zero]                -- `complex_minus_zero_is_self`（`z → 0_ℂ`）
        _ = 0 := norm_zero                               -- `abs_basic_properties` (3)
    -- 各項が 0 の実数列なので `|(S_N)_{kl} − 0| → 0`。これが `def_matrix_norm` の `ℂ` の列の収束 `(S_N)_{kl} → 0` である
    have hs_ne : Tendsto (fun N => S N k l) atTop (𝓝 0) := by
      rw [tendsto_iff_norm_sub_tendsto_zero]
      simp only [habs]
      exact tendsto_const_nhds
    exact tendsto_nhds_unique hE_kl hs_ne                -- `scalar_limit_is_unique`

/-- **`exp_of_diagonal_matrix`** の「すなわち `exp(D)` も対角行列で、対角成分は `exp(d_k)`」: すべての成分が等しい。 -/
theorem matrixExp_diagonal (d : ι → ℂ) :
    exp (Matrix.diagonal d) = Matrix.diagonal (fun I => Complex.exp (d I)) := by
  ext k l
  rw [matrixExp_diagonal_apply]
  by_cases h : k = l
  · subst h
    rw [if_pos rfl, Matrix.diagonal_apply_eq]
  · rw [if_neg h, Matrix.diagonal_apply_ne _ h]

/-- `TensorPow M`（`Mat(2^M, ℂ)`）での言い換え（以降の章で使う形）。 -/
theorem matExp_diagonal {M : ℕ} (d : Conf M → ℂ) :
    matExp (Matrix.diagonal d) = Matrix.diagonal (fun I => Complex.exp (d I)) :=
  matrixExp_diagonal d

end Ising2D
