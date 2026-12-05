/-
# `V'` の固有値とトレース（具体版）

対応する人手の主張は、本文から参照用ノート `structured-latex/notes/integer_momentum_route_not_adopted.ts` へ
退避した次のものである（整数運動量の経路を本文から外したため）。本ファイルはその形式化の記録として残す。

* もと `eigenvalues_of_V_009_claim_eigenvalues_of_Vprime`（ラベル `eigenvalues_of_Vprime`）
* もと `eigenvalues_of_V_010_claim_trace_of_Vprime`（ラベル `trace_of_Vprime`）

必要十分版は `Ising2D/NecSuf/JointEigenspace.lean` の
`NecSuf.pow_mul_eq_of_mul_eq_smul`（原文 Step 2）と
`NecSuf.exp_mul_eq_of_mul_eq_smul`（原文 Step 3）。本ファイルはそれを直接 import せず、
Step 2・Step 3 はノートの帰納法と部分和の極限の鎖どおりに具体版で示す。

## `γ(θ_μ)` の扱い

原文の `γ(θ_μ) = arccosh(γ_1(θ_μ))` は mathlib に `Real.arccosh` が無いので、
**非負実数の族 `g : 𝓘 → ℝ` として仮定に持つ**（本章が `γ` について使うのは
`γ(θ_μ) ≥ 0` だけである）。`g` が実際に `arccosh(γ_1(θ_μ))` であることは
008 章の `def_gamma_theta_mu` の内容であり、本章の結論には効かない。
-/
import Ising2D.RoutesNotAdopted.IntegerMomentum.ClaimJointEigenspaceDecomposition
import Ising2D.EigenvalueProblem.DiagonalizationAndExponentialForm.ClaimEigenvaluesCheckVprime
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowScalarMultipleIsAssociative
import Ising2D.MathematicalTools.FiniteMatricesPauliMatricesAndCommutators.ClaimTensorPowDifferenceOfScalarMultiplesOfOneMatrix
import Ising2D.MathematicalTools.VectorAndMatrixNormsAndConvergence.DefinitionMatrixAndComplexSequenceConvergence
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Exponential

namespace Ising2D

open Matrix Filter Topology

namespace FermiSetup

variable {M : ℕ} {K : IsingConst} (F : FermiSetup M K)

/-- **原文 `def_number_operator` の `X`**:
`X = ∑_{μ∈𝓘} γ(θ_μ)(n_μ - (1/2) I)`。 -/
noncomputable def Xop (g : F.Idx → ℝ) : TensorPow M :=
  ∑ i : F.Idx, ((g i : ℂ)) • (F.nOp i - (1 / 2 : ℂ) • 1)

/-- **原文 `def_Vprime` の `V' = exp(X)`**。 -/
noncomputable def Vprime (g : F.Idx → ℝ) : TensorPow M := matExp (F.Xop g)

/-- **原文 `eigenvalues_of_Vprime` の `g(ε)`**:
`g(ε) = ∑_{μ∈𝓘} γ(θ_μ)(ε_μ - 1/2)`。 -/
noncomputable def gval (g : F.Idx → ℝ) (T : Finset F.Idx) : ℝ :=
  ∑ i : F.Idx, g i * ((if i ∈ T then (1 : ℝ) else 0) - 1 / 2)

theorem Xop_neg (g : F.Idx → ℝ) : F.Xop (fun i => -(g i)) = -F.Xop g := by
  simp only [Xop, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Complex.ofReal_neg, neg_smul]

theorem gval_neg (g : F.Idx → ℝ) (T : Finset F.Idx) :
    F.gval (fun i => -(g i)) T = -F.gval g T := by
  simp only [gval, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

/-- **原文 `eigenvalues_of_Vprime` Step 1**: `X Q_ε = g(ε) Q_ε`。 -/
theorem Xop_mul_Qproj (g : F.Idx → ℝ) (T : Finset F.Idx) :
    F.Xop g * F.Qproj T = ((F.gval g T : ℝ) : ℂ) • F.Qproj T := by
  rw [Xop, Finset.sum_mul]
  have hterm : ∀ i : F.Idx,
      ((g i : ℂ)) • (F.nOp i - (1 / 2 : ℂ) • 1) * F.Qproj T
        = ((g i * ((if i ∈ T then (1 : ℝ) else 0) - 1 / 2) : ℝ) : ℂ) • F.Qproj T := by
    intro i
    simp only [sub_mul, smul_mul_assoc, one_mul]
    rw [F.nOp_mul_Qproj i T, ← sub_smul, smul_smul]
    congr 1
    by_cases hT : i ∈ T <;> simp [hT] <;> push_cast <;> ring
  rw [Finset.sum_congr rfl fun i _ => hterm i, gval]
  push_cast
  rw [Finset.sum_smul]

/-- **原文 `eigenvalues_of_Vprime` Step 2**: `X^k Q_ε = g(ε)^k Q_ε`。ノートの帰納法の鎖（`k + 1` の 4 行）と 1 対 1 の calc。
ノートの「冪の定義 `X^{k+1} = X X^k`」は、本文 `def_matrix_power` の `A^{m+1} := A^m A` と左右が逆なので、
mathlib の定理 `pow_succ'`（冪の定義そのものではない）で書く。結合律は具体版 `mat_mult_associative_tensorPow`、
スカラー倍と行列の積の交換は具体版 `mul_smul_matrix_tensorPow`。最後の行の「冪の定義」は、ノートに無いスカラー倍の結合律の段
（具体版 `scalar_multiple_is_associative_tensorPow`）と数の冪 `pow_succ` の 2 段で書く。`k = 0`（ノートの「自明」）は `A^0 = I`（`tensorPow_pow_zero_and_succ`）、
`identity_matrix_mul_tensorPow`、`one_smul`、`pow_zero` で書く。 -/
theorem Xop_pow_mul_Qproj (g : F.Idx → ℝ) (T : Finset F.Idx) (k : ℕ) :
    F.Xop g ^ k * F.Qproj T = (((F.gval g T : ℝ) : ℂ)) ^ k • F.Qproj T := by
  set Q := F.Qproj T
  set X := F.Xop g
  set G : ℂ := ((F.gval g T : ℝ) : ℂ)
  induction k with
  | zero =>
    calc X ^ 0 * Q
        = 1 * Q := by rw [(tensorPow_pow_zero_and_succ X).1]
                                                        -- 冪の定義 `X^0 = I`
      _ = Q := identity_matrix_mul_tensorPow _
                                                        -- 単位行列は左からの積の単位元
      _ = (1 : ℂ) • Q := (one_smul ℂ _).symm
                                                        -- `1` 倍は自分自身（mathlib の `one_smul`）
      _ = G ^ 0 • Q := by rw [pow_zero]
                                                        -- 数の冪 `G^0 = 1`
  | succ k ih =>
    calc X ^ (k + 1) * Q
        = (X * X ^ k) * Q := by rw [pow_succ']
                                                        -- 冪の定義 `X^{k+1} = X X^k`
      _ = X * (X ^ k * Q) := mat_mult_associative_tensorPow _ _ _
                                                        -- 行列の積の結合律
      _ = X * (G ^ k • Q) := by rw [ih]
                                                        -- 帰納法の仮定
      _ = G ^ k • (X * Q) := mul_smul_matrix_tensorPow _ _ _
                                                        -- スカラー倍と行列の積の交換
      _ = G ^ k • (G • Q) := by rw [F.Xop_mul_Qproj g T]
                                                        -- Step 1 の `X Q_ε = g(ε) Q_ε`
      _ = (G ^ k * G) • Q := scalar_multiple_is_associative_tensorPow _ _ _
                                                        -- `scalar_multiple_is_associative`（ノートに無い段。数の積にまとめる）
      _ = G ^ (k + 1) • Q := by rw [pow_succ]
                                                        -- 冪の定義（数の冪 `G^{k+1} = G^k G`）

/-- **原文の部分和 `E_K`**（`eigenvalues_of_Vprime` Step 3 で定める）: `E_K := Σ_{k=0}^{K} (1/k!) X^k`。
ノートの添字 `0` から `K` までの和は `Finset.range (K + 1)` の上の和で書く。 -/
noncomputable def partialExpSum (g : F.Idx → ℝ) (K : ℕ) : TensorPow M :=
  ∑ k ∈ Finset.range (K + 1), (1 / (k.factorial : ℂ)) • F.Xop g ^ k

/-- **原文 `eigenvalues_of_Vprime` Step 3 の部分和の鎖**: `E_K Q_ε = (Σ_{k=0}^{K} g(ε)^k/k!) Q_ε`。ノートの 3 行と 1 対 1 の calc。
1 行目の「`E_K` の定義と行列の積の分配律」は、和の分配（mathlib の `Finset.sum_mul`）と各項のスカラー倍のくくり出し
（具体版 `smul_mul_matrix_tensorPow`）の 2 段で書く。3 行目の「有限和の線型性で `Q_ε` を右へくくり出す」は、
各項のスカラー倍の結合（具体版 `scalar_multiple_is_associative_tensorPow`）と和のくくり出し（mathlib の `Finset.sum_smul`）と
係数の書き換え `(1/k!) z = z/k!`（mathlib の `one_div_mul_eq_div`）で書く。 -/
theorem partialExpSum_mul_Qproj (g : F.Idx → ℝ) (T : Finset F.Idx) (K : ℕ) :
    F.partialExpSum g K * F.Qproj T
      = (∑ k ∈ Finset.range (K + 1), (((F.gval g T : ℝ) : ℂ)) ^ k / (k.factorial : ℂ)) • F.Qproj T := by
  set Q := F.Qproj T
  set X := F.Xop g
  set G : ℂ := ((F.gval g T : ℝ) : ℂ)
  calc F.partialExpSum g K * Q
      = ∑ k ∈ Finset.range (K + 1), ((1 / (k.factorial : ℂ)) • X ^ k) * Q := Finset.sum_mul _ _ _
                                                        -- `E_K` の定義と行列の積の分配律（和の分配）
    _ = ∑ k ∈ Finset.range (K + 1), (1 / (k.factorial : ℂ)) • (X ^ k * Q) :=
        Finset.sum_congr rfl fun k _ => smul_mul_matrix_tensorPow _ _ _
                                                        -- 同（`scalar_multiple_factors_out_of_left_factor` を各項へ）
    _ = ∑ k ∈ Finset.range (K + 1), (1 / (k.factorial : ℂ)) • (G ^ k • Q) :=
        Finset.sum_congr rfl fun k _ => by rw [F.Xop_pow_mul_Qproj g T k]
                                                        -- Step 2 を各項へ適用
    _ = ∑ k ∈ Finset.range (K + 1), ((1 / (k.factorial : ℂ)) * G ^ k) • Q :=
        Finset.sum_congr rfl fun k _ => scalar_multiple_is_associative_tensorPow _ _ _
                                                        -- 有限和の線型性（`scalar_multiple_is_associative` を各項へ）
    _ = (∑ k ∈ Finset.range (K + 1), (1 / (k.factorial : ℂ)) * G ^ k) • Q := Finset.sum_smul.symm
                                                        -- 有限和の線型性で `Q_ε` を右へくくり出す
    _ = (∑ k ∈ Finset.range (K + 1), G ^ k / (k.factorial : ℂ)) • Q := by
          congr 1
          exact Finset.sum_congr rfl fun k _ => one_div_mul_eq_div _ _
                                                        -- 係数 `(1/k!) G^k = G^k/k!`

section Frobenius

attribute [local instance] Matrix.frobeniusNormedAddCommGroup Matrix.frobeniusNormSMulClass

/-- **`matrix_multiplication_continuity`** の `Mat(2^M, ℂ)`（Lean の `TensorPow M`）の場合: `‖A_N − A‖ → 0` なら `‖A_NB − AB‖ → 0`。
本文の具体版 `matrix_mul_right_tendsto`（添字 `Fin n`）と同じ 3 行の鎖 `‖A_NB − AB‖ = ‖(A_N − A)B‖ ≤ ‖A_N − A‖‖B‖ → 0` で示す。
ノルムは `def_matrix_norm` の行列ノルムと値が一致する Frobenius ノルム（`tensorPow_sequence_tendsto_iff` を見よ）。 -/
theorem matrix_mul_right_tendsto_of_tensorPow (B : TensorPow M) (A : ℕ → TensorPow M) (Alim : TensorPow M)
    (h : Tendsto (fun N => ‖A N - Alim‖) atTop (𝓝 0)) :
    Tendsto (fun N => ‖A N * B - Alim * B‖) atTop (𝓝 0) := by
  have hle : ∀ N, ‖A N * B - Alim * B‖ ≤ ‖A N - Alim‖ * ‖B‖ := fun N =>
    calc ‖A N * B - Alim * B‖
        = ‖(A N - Alim) * B‖ := by rw [Matrix.sub_mul]
                                                        -- 行列の積の右分配律
      _ ≤ ‖A N - Alim‖ * ‖B‖ := Matrix.frobenius_norm_mul _ _
                                                        -- `matrix_norm_submultiplicativity`（`A → A_N − A`）
  -- `‖A_N − A‖ → 0` と、収束する実数列に定数を掛けた列の極限
  have h0 : Tendsto (fun N => ‖A N - Alim‖ * ‖B‖) atTop (𝓝 0) := by
    simpa using h.mul_const ‖B‖
  exact squeeze_zero (fun _ => norm_nonneg _) hle h0

/-- **`scalar_sequence_times_matrix_converges`** の `Mat(2^M, ℂ)`（Lean の `TensorPow M`）の場合: `|c_N − c| → 0` なら `‖c_NA − cA‖ → 0`。
本文の具体版 `smul_matrix_tendsto`（添字 `Fin n`）と同じ 3 行の鎖 `‖c_NA − cA‖ = ‖(c_N − c)A‖ = |c_N − c|‖A‖ → 0` で示す。
1 行目は具体版 `smul_sub_smul_tensorPow`（`difference_of_scalar_multiples_of_one_matrix`）、2 行目は Frobenius ノルムの `norm_smul`
（`matrix_norm_triangle_inequality` (2)）。 -/
theorem smul_matrix_tendsto_of_tensorPow (c : ℕ → ℂ) (clim : ℂ) (A : TensorPow M)
    (h : Tendsto (fun N => ‖c N - clim‖) atTop (𝓝 0)) :
    Tendsto (fun N => ‖c N • A - clim • A‖) atTop (𝓝 0) := by
  have heq : ∀ N, ‖c N • A - clim • A‖ = ‖c N - clim‖ * ‖A‖ := fun N =>
    calc ‖c N • A - clim • A‖
        = ‖(c N - clim) • A‖ := by rw [smul_sub_smul_tensorPow]
                                                        -- `difference_of_scalar_multiples_of_one_matrix`（`a → c_N`、`b → c`）
      _ = ‖c N - clim‖ * ‖A‖ := norm_smul _ _
                                                        -- `matrix_norm_triangle_inequality` (2)（`c → c_N − c`）
  -- `|c_N − c| → 0` と、収束する実数列に定数を掛けた列の極限
  simp_rw [heq]
  simpa using h.mul_const ‖A‖

end Frobenius

set_option backward.isDefEq.respectTransparency false in
/-- **原文 `eigenvalues_of_Vprime` Step 3**: `V' Q_ε = e^{g(ε)} Q_ε`。ノートの Step 3 の後半
（左辺 `E_K Q_ε` と右辺 `(Σ g(ε)^k/k!) Q_ε` の `K → ∞` の極限を比べ、極限の一意性で結ぶ）と 1 対 1 の calc。
ノートの `lim_{K→∞}` は mathlib の `limUnder atTop` で書く。
- `E_K → V' = exp(X)`（`def_exp` と `exp_converges`）は、Lean の `def_exp` である `matExp_hasSum`（項 `(k!)^{-1} X^k` の
  `Finset.range n` の上の和が `n → ∞` で収束する）の添字を `K ↦ K + 1` で送ったもの（`Filter.tendsto_add_atTop_nat`）。
- 左辺の収束は `matrix_multiplication_continuity`（上の `matrix_mul_right_tendsto_of_tensorPow`）。
- 右辺の収束は `scalar_exp_is_limit_of_partial_sums`（具体版 `complex_exp_partial_sum_tendsto`、`x → g(ε)`）の極限を仮定に置いた
  `scalar_sequence_times_matrix_converges`（上の `smul_matrix_tendsto_of_tensorPow`）。
- Lean の列の収束 `Tendsto … (𝓝 A)` とノルムの形 `‖A_K − A‖ → 0` の行き来は、`def_matrix_norm` の収束の定義との一致の補題
  `tensorPow_sequence_tendsto_iff`・`complex_sequence_tendsto_iff` と mathlib の `tendsto_iff_norm_sub_tendsto_zero`（ノートの行ではない。収束の定義の読み替え）。
- 極限の一意性は mathlib の `Filter.Tendsto.limUnder_eq`。
- 最後の `exp(g(ε))` を ℝ の指数関数の値として読む段は `complex_exp_of_real_argument`（mathlib の `Complex.ofReal_exp`）。 -/
theorem Vprime_mul_Qproj (g : F.Idx → ℝ) (T : Finset F.Idx) :
    F.Vprime g * F.Qproj T = ((Real.exp (F.gval g T) : ℝ) : ℂ) • F.Qproj T := by
  letI : NormedAddCommGroup (TensorPow M) := Matrix.frobeniusNormedAddCommGroup
  set Q := F.Qproj T
  set G : ℂ := ((F.gval g T : ℝ) : ℂ)
  -- `E_K → V' = exp(X)`（`def_exp`、`exp_converges`）
  have hE : Tendsto (fun K => F.partialExpSum g K) atTop (𝓝 (F.Vprime g)) := by
    have h := ((matExp_hasSum (F.Xop g)).tendsto_sum_nat).comp (tendsto_add_atTop_nat 1)
    refine h.congr fun K => ?_
    simp only [Function.comp_apply, partialExpSum, one_div]
  -- `E_K → V'` を `def_matrix_norm` の `‖E_K − V'‖ → 0` で読み、ノルムの式を Frobenius ノルムへ読み替える（ノートの行ではない）
  have hE0 : Tendsto (fun K => ‖F.partialExpSum g K - F.Vprime g‖) atTop (𝓝 0) :=
    ((tensorPow_sequence_tendsto_iff _ _).1 hE).congr fun K => by
      rw [Matrix.frobenius_norm_def, Real.sqrt_eq_rpow]
      congr 1
      exact Finset.sum_congr rfl fun I _ => Finset.sum_congr rfl fun J _ => (Real.rpow_two _).symm
  -- 左辺 `E_K Q_ε → V' Q_ε`（`matrix_multiplication_continuity`）
  have hEQ : Tendsto (fun K => F.partialExpSum g K * Q) atTop (𝓝 (F.Vprime g * Q)) :=
    tendsto_iff_norm_sub_tendsto_zero.2 (matrix_mul_right_tendsto_of_tensorPow Q _ _ hE0)
  -- 右辺 `(Σ_{k=0}^{K} g(ε)^k/k!) Q_ε → exp(g(ε)) Q_ε`（`scalar_exp_is_limit_of_partial_sums` と `scalar_sequence_times_matrix_converges`）
  have hcQ : Tendsto (fun K => (∑ k ∈ Finset.range (K + 1), G ^ k / (k.factorial : ℂ)) • Q) atTop
      (𝓝 (Complex.exp G • Q)) :=
    tendsto_iff_norm_sub_tendsto_zero.2
      (smul_matrix_tendsto_of_tensorPow _ _ Q
        ((complex_sequence_tendsto_iff _ _).1 (CheckFermiSetup.complex_exp_partial_sum_tendsto G)))
  calc F.Vprime g * Q
      = limUnder atTop (fun K => F.partialExpSum g K * Q) := hEQ.limUnder_eq.symm
                                                        -- 左辺 `E_K Q_ε` は `V' Q_ε` に収束する（極限の一意性）
    _ = limUnder atTop (fun K => (∑ k ∈ Finset.range (K + 1), G ^ k / (k.factorial : ℂ)) • Q) := by
          congr 1; funext K; exact F.partialExpSum_mul_Qproj g T K
                                                        -- 上の部分和の鎖を各 `K` へ
    _ = Complex.exp G • Q := hcQ.limUnder_eq
                                                        -- 右辺は `exp(g(ε)) Q_ε` に収束する（極限の一意性）
    _ = ((Real.exp (F.gval g T) : ℝ) : ℂ) • Q := by rw [Complex.ofReal_exp]
                                                        -- `complex_exp_of_real_argument`（mathlib の `Complex.ofReal_exp`）

/-- **原文 `eigenvalues_of_Vprime` Step 4**: `im Q_ε` の元は固有値 `e^{g(ε)}` の固有ベクトル。 -/
theorem Vprime_mulVec_of_mem_range (g : F.Idx → ℝ) (T : Finset F.Idx) (x : Conf M → ℂ) :
    (F.Vprime g).mulVec ((F.Qproj T).mulVec x)
      = ((Real.exp (F.gval g T) : ℝ) : ℂ) • ((F.Qproj T).mulVec x) := by
  rw [Matrix.mulVec_mulVec, F.Vprime_mul_Qproj g T, Matrix.smul_mulVec]

/-- **原文 `eigenvalues_of_Vprime` 最後**: 固有値はすべて正の実数。 -/
theorem exp_gval_pos (g : F.Idx → ℝ) (T : Finset F.Idx) : 0 < Real.exp (F.gval g T) :=
  Real.exp_pos _

/-! ## `V'` の可逆性とトレース（原文 `trace_of_Vprime`） -/

/-- **原文 `trace_of_Vprime` Step 1**: `V'` を単元として取り出したもの。 -/
noncomputable def VprimeUnits (g : F.Idx → ℝ) : (TensorPow M)ˣ := matExpUnits (F.Xop g)

@[simp]
theorem VprimeUnits_val (g : F.Idx → ℝ) :
    ((F.VprimeUnits g : (TensorPow M)ˣ) : TensorPow M) = F.Vprime g := rfl

/-- **原文 `trace_of_Vprime` Step 1**: `V'^{-1} = exp(-X)`。 -/
theorem VprimeUnits_inv (g : F.Idx → ℝ) :
    (((F.VprimeUnits g)⁻¹ : (TensorPow M)ˣ) : TensorPow M) = F.Vprime (fun i => -(g i)) := by
  rw [VprimeUnits, matExpUnits_inv, Vprime, F.Xop_neg g]

theorem Vprime_mul_Vprime_neg (g : F.Idx → ℝ) :
    F.Vprime g * F.Vprime (fun i => -(g i)) = 1 := by
  rw [← F.VprimeUnits_val g, ← F.VprimeUnits_inv g]
  exact_mod_cast (F.VprimeUnits g).mul_inv

theorem Vprime_neg_mul_Vprime (g : F.Idx → ℝ) :
    F.Vprime (fun i => -(g i)) * F.Vprime g = 1 := by
  rw [← F.VprimeUnits_val g, ← F.VprimeUnits_inv g]
  exact_mod_cast (F.VprimeUnits g).inv_mul

/-- 各因子の展開: `exp(g(ε)) = ∏_μ (μ ∈ T ? e^{γ_μ/2} : e^{-γ_μ/2})`。 -/
theorem exp_gval_eq_prod (g : F.Idx → ℝ) (T : Finset F.Idx) :
    Real.exp (F.gval g T)
      = ∏ i : F.Idx, (if i ∈ T then Real.exp (g i / 2) else Real.exp (-(g i / 2))) := by
  rw [gval, Real.exp_sum]
  refine Finset.prod_congr rfl fun i _ => ?_
  by_cases hT : i ∈ T <;> simp [hT] <;> ring_nf

/-- **原文 `trace_of_Vprime` Step 3**: `∑_ε e^{g(ε)} = ∏_μ 2 cosh(γ(θ_μ)/2)`。 -/
theorem sum_exp_gval (g : F.Idx → ℝ) :
    ∑ T : Finset F.Idx, Real.exp (F.gval g T)
      = ∏ i : F.Idx, (2 * Real.cosh (g i / 2)) := by
  classical
  have hprod : ∏ i : F.Idx, (Real.exp (g i / 2) + Real.exp (-(g i / 2)))
      = ∑ T ∈ (Finset.univ : Finset F.Idx).powerset,
          (∏ i ∈ T, Real.exp (g i / 2)) * ∏ i ∈ Finset.univ \ T, Real.exp (-(g i / 2)) :=
    Finset.prod_add _ _ _
  have hsplit : ∀ T : Finset F.Idx,
      (∏ i : F.Idx, (if i ∈ T then Real.exp (g i / 2) else Real.exp (-(g i / 2))))
        = (∏ i ∈ T, Real.exp (g i / 2)) * ∏ i ∈ Finset.univ \ T, Real.exp (-(g i / 2)) := by
    intro T
    rw [Finset.prod_ite]
    congr 1
    · congr 1
      ext i
      simp
    · congr 1
      ext i
      simp [Finset.mem_sdiff]
  calc ∑ T : Finset F.Idx, Real.exp (F.gval g T)
      = ∑ T : Finset F.Idx,
          (∏ i ∈ T, Real.exp (g i / 2)) * ∏ i ∈ Finset.univ \ T, Real.exp (-(g i / 2)) := by
        refine Finset.sum_congr rfl fun T _ => ?_
        rw [F.exp_gval_eq_prod g T, hsplit T]
    _ = ∏ i : F.Idx, (Real.exp (g i / 2) + Real.exp (-(g i / 2))) := by
        rw [hprod, Finset.powerset_univ]
    _ = ∏ i : F.Idx, (2 * Real.cosh (g i / 2)) := by
        refine Finset.prod_congr rfl fun i _ => ?_
        rw [Real.cosh_eq]
        ring

/-- **原文 `trace_of_Vprime` Step 2〜3**:
`tr(V') = 2^{M-m} ∏_μ 2 cosh(γ(θ_μ)/2)`。 -/
theorem trace_Vprime (g : F.Idx → ℝ) :
    (F.Vprime g).trace
      = ((2 ^ (M - F.I.card) : ℕ) : ℂ) * ((∏ i : F.Idx, (2 * Real.cosh (g i / 2)) : ℝ) : ℂ) := by
  classical
  calc (F.Vprime g).trace
      = (∑ T : Finset F.Idx, F.Vprime g * F.Qproj T).trace := by
        rw [← Finset.mul_sum, F.sum_Qproj, mul_one]
    _ = ∑ T : Finset F.Idx, (F.Vprime g * F.Qproj T).trace := Matrix.trace_sum _ _
    _ = ∑ T : Finset F.Idx,
          ((Real.exp (F.gval g T) : ℝ) : ℂ) * ((2 ^ (M - F.I.card) : ℕ) : ℂ) := by
        refine Finset.sum_congr rfl fun T _ => ?_
        rw [F.Vprime_mul_Qproj g T, Matrix.trace_smul, F.trace_Qproj T, smul_eq_mul]
    _ = ((2 ^ (M - F.I.card) : ℕ) : ℂ)
          * ((∑ T : Finset F.Idx, Real.exp (F.gval g T) : ℝ) : ℂ) := by
        rw [← Finset.sum_mul]
        push_cast
        ring
    _ = ((2 ^ (M - F.I.card) : ℕ) : ℂ)
          * ((∏ i : F.Idx, (2 * Real.cosh (g i / 2)) : ℝ) : ℂ) := by
        rw [F.sum_exp_gval g]

/-- **原文 `trace_of_Vprime` Step 4**: `tr(V'^{-1}) = tr(V')`（`cosh` が偶関数）。 -/
theorem trace_Vprime_inv (g : F.Idx → ℝ) :
    (F.Vprime (fun i => -(g i))).trace = (F.Vprime g).trace := by
  rw [F.trace_Vprime, F.trace_Vprime]
  congr 2
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [show -(g i) / 2 = -(g i / 2) by ring, Real.cosh_neg]

/-- **原文 `trace_of_Vprime` Step 5**: `tr(V') > 0`（`γ ≥ 0` と `cosh ≥ 1`）。 -/
theorem trace_Vprime_pos (g : F.Idx → ℝ) :
    ∃ r : ℝ, 0 < r ∧ (F.Vprime g).trace = (r : ℂ) := by
  refine ⟨(2 ^ (M - F.I.card) : ℕ) * ∏ i : F.Idx, (2 * Real.cosh (g i / 2)), ?_, ?_⟩
  · have hpos : (0 : ℝ) < ∏ i : F.Idx, (2 * Real.cosh (g i / 2)) := by
      refine Finset.prod_pos fun i _ => ?_
      have : (0 : ℝ) < Real.cosh (g i / 2) := Real.cosh_pos _
      linarith
    have : (0 : ℝ) < ((2 ^ (M - F.I.card) : ℕ) : ℝ) := by positivity
    exact mul_pos this hpos
  · rw [F.trace_Vprime g]
    push_cast
    ring

end FermiSetup

end Ising2D
