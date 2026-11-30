/-
# `c(M) ≤ 2 c_+(M)`（成分が非負の `W` と、対合の置換行列 `ε`）（形式化の記録。今の人手の Step 2 の必要十分版ではない）

人手証明のラベル: **`c_between_Lambda_half_and_twice_Lambda_half`** の Step 2（旧 `onsager_exact_solution` の Step 3）
（正本 `structured-latex/content/thermodynamic_limit_column_limit_and_closed_form.ts`）。

本ファイルの `rayleighSup_le_two_mul_evenSectorRayleighSup` は、人手の Step 2 が `W_ℝ`・`ε_ℝ` で書き直される前の形
（Cauchy–Schwarz で `‖v‖² ≤ 4` を出す形）を形式化したもので、**今の人手の Step 2 の必要十分版ではない**。
README 4 節の要件を次のとおり満たさない。

* 要件 1（具体版と同じ手順）: 今の人手と 1 対 1 の具体版 `Ising2D.c_le_twice_c_plus_physical`
  （`Ising2D/ThermodynamicLimit/ColumnLimitAndClosedForm/TheoremOnsagerExactSolution.lean`）と手順が違う。
  本ファイルは `v̂ := v/‖v‖` の代わりに `(1/√‖v‖²)·v` を使い、`v ≠ 0` を `‖v‖² ≥ ‖u‖² = 1` から、`‖v‖² ≤ 4` を
  Cauchy–Schwarz（必要十分版 `psd_cauchy_schwarz` を内積の双線型形式で）から出し、`uᵀWu ≥ xᵀWx` を `quad_le_quad_absVec` で出す。
* 要件 4（具体版が特殊化として得られる）: `c_le_twice_c_plus_physical` は本ファイルから導いていない。
* 要件 2: 本ファイルは `W` の対称性を仮定する（`uᵀWεu = (εu)ᵀWu` の入れ替え）が、今の具体版の鎖は使わない。

**今の具体版 `c_le_twice_c_plus_physical` には必要十分版を置かない。** その証明は、準備で本文の主張
（`W_real_has_positive_entries`・`real_bilinear_value_at_most_value_at_absolute_vector`・
`sum_of_nonnegative_vector_and_its_epsilon_real_image_is_nonzero`・`epsilon_real_fixes_sum_of_vector_and_its_image`・
`norm_squared_of_sum_of_unit_vector_and_its_epsilon_real_image_is_at_most_four`・
`W_real_bilinear_value_at_sum_of_nonnegative_vector_and_its_epsilon_real_image_is_at_least_twice` ほか）を 1 つずつ引き、
それらの結論を上限の性質（`sup 𝓡_+` は `𝓡_+` の上界、`sup 𝓡` は上界のうち最小）と ℝ の四則演算・大小でつなぐだけで、
引いた主張の外に取り払える構造を持たない。`ε_ℝ`・`W_ℝ` のどの性質が効くかは、引いた各主張のファイルが書いている
（同じ章の `sum_of_nonnegative_vector_and_its_epsilon_real_image_is_nonzero`・`epsilon_real_fixes_sum_of_vector_and_its_image`・
`norm_squared_of_sum_of_unit_vector_and_its_epsilon_real_image_is_at_most_four` が必要十分版を置かないのと同じ判断）。

ノルム・`𝓡`・`c(M)`・`𝓡_+`・`c_+(M)` は、具体版と同じ式で必要十分版の側に置いた `vecNorm'`（`RealVectorNorm.lean`）・
`rayleighSet'`・`rayleighSup'`・`evenSectorSet'`・`evenSectorRayleighSup'`（`RayleighSupAndSectorRayleighSup.lean`）で述べ、具体版を参照しない
（具体版と必要十分版は互いを参照しない。`lean/README.md`）。具体版との定義上の一致は導出
`ThermodynamicLimit/RowLimitAndMaxEigenvalue/DefinitionRayleighSupFromNecSuf.lean`・
`ThermodynamicLimit/ColumnLimitAndClosedForm/DefinitionSectorRayleighSupFromNecSuf.lean` だけが述べる。

本ファイルは、`(−)` セクターの記録 `NecSuf/PermSector.lean` と同じく形式化の記録として残し、ビルドは通し続ける。
通しの定理 `Ising2D.onsager_exact_solution_end_to_end` は本ファイルを使わない。本ファイルを使うのは、任意の橋渡しの `W`
について述べた `Ising2D.onsager_step3_c_le_two_c_plus`・`EvenSectorBridge.rayleighSup_le_two_mul_LambdaM`・
`EvenSectorBridge.rayleighSup_sandwich_LambdaM`（導出 `TheoremOnsagerExactSolutionFromNecSuf.lean`）だけで、これらも記録である。

## 本ファイルの証明の手順（Step 2 の前の形）

`x`（`‖x‖ = 1`）を任意に取り、`u_k := |x_k|`, `v := u + εu` とおく。

1. `uᵀWu ≥ |xᵀWx| ≥ xᵀWx`（三角不等式と `W_{kl} ≥ 0`）— `quad_le_quad_absVec`
2. `‖εu‖ = ‖u‖ = ‖x‖ = 1`（`ε` は置換行列）— `vecNormSq_permMat_mulVec`, `vecNormSq_absVec`
3. `εv = v`（`ε² = I`）、`v ≠ 0`（`v ≥ u ≥ 0` より `‖v‖² ≥ ‖u‖² = 1 > 0`）
4. `‖v‖² = 2 + 2uᵀεu ≤ 4`（Cauchy–Schwarz `uᵀεu ≤ ‖u‖‖εu‖ = 1`）
5. `vᵀWv = 2uᵀWu + 2uᵀWεu ≥ 2uᵀWu`（`εᵀ = ε`, `εW = Wε`, `ε² = I`, `u, εu ≥ 0`, `W_{kl} ≥ 0`）
6. `c_+ ≥ v̂ᵀWv̂ = vᵀWv/‖v‖² ≥ 2uᵀWu/‖v‖² ≥ 2uᵀWu/4 = uᵀWu/2 ≥ xᵀWx/2`

## 本ファイルの証明に効いている構造

* `ε` が対合 `π` の置換行列であること（`(εx)_k = x_{π(k)}`、`εᵀ = ε`、`ε² = I`、ノルムを保つ）。
  `ε` が `σ^x_1 ⋯ σ^x_M` であることも、添字集合がスピン配置であることも効いていない。
* `W` が対称であること（`uᵀWεu = (εu)ᵀWu` の入れ替え）、`εW = Wε`、
  成分が**非負**であること。半正定値性は効いていない（`c(M)`, `c_+(M)` の上限が定まることは、`𝓡` の上界 `Σ_iΣ_j|W_ij|`
  （`RayleighSupAndSectorRayleighSup.lean` の `rayleighSet'_bddAbove`）から仮定なしに出る）。人手は `W_has_positive_entries`（正）を引くが、使うのは
  `0 ≤ W_{kl}`（三角不等式と `uᵀWεu ≥ 0`）だけである。
* `π` が不動点をもたないことは使っていない。
-/
import Ising2D.NecSuf.PermMatrix
import Ising2D.NecSuf.RayleighSupAndSectorRayleighSup
import Ising2D.NecSuf.PsdCauchySchwarz
import Ising2D.NecSuf.BilinearValueOfSymmetricMatrixIsSymmetric

set_option linter.unusedSectionVars false

namespace Ising2D.NecSuf

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- 内積 `(x, y) ↦ xᵀy` の双線型形式。Cauchy–Schwarz の必要十分版 `psd_cauchy_schwarz`（`NecSuf/PsdCauchySchwarz.lean`）へ
`uᵀεu ≤ ‖u‖‖εu‖` を渡すために置く（記録の前の形は、具体版の `psd_cauchy_schwarz` を単位行列 `P = 1` で引いていた。
`xᵀ1y = xᵀy` なので、同じ双線型形式である）。 -/
def dotProductBilin' : (n → ℝ) →ₗ[ℝ] (n → ℝ) →ₗ[ℝ] ℝ :=
  LinearMap.mk₂ ℝ (fun x y => x ⬝ᵥ y)
    (fun _ _ _ => add_dotProduct _ _ _)
    (fun _ _ _ => smul_dotProduct _ _ _)
    (fun _ _ _ => dotProduct_add _ _ _)
    (fun _ _ _ => dotProduct_smul _ _ _)

@[simp] theorem dotProductBilin'_apply (x y : n → ℝ) : dotProductBilin' x y = x ⬝ᵥ y := rfl

/-- 置換行列の作用はノルムを保つ（成分の並べ替えは二乗和を変えない）。 -/
theorem vecNormSq_permMat_mulVec {π : n → n} (hπ : Function.Involutive π) (x : n → ℝ) :
    vecNormSq' (permMat π *ᵥ x) = vecNormSq' x := by
  rw [vecNormSq'_eq_sum, vecNormSq'_eq_sum]
  simp only [permMat_mulVec]
  exact Equiv.sum_comp (Function.Involutive.toPerm π hπ) (fun i => x i ^ 2)

/-- 成分が非負の行列と、成分が非負の 2 つのベクトルについて `aᵀWb ≥ 0`。 -/
theorem bilin_nonneg_of_nonneg {W : Matrix n n ℝ} (hW : ∀ k l, 0 ≤ W k l) {a b : n → ℝ}
    (ha : ∀ i, 0 ≤ a i) (hb : ∀ i, 0 ≤ b i) : 0 ≤ a ⬝ᵥ W *ᵥ b := by
  refine Finset.sum_nonneg fun i _ => mul_nonneg (ha i) ?_
  exact Finset.sum_nonneg fun j _ => mul_nonneg (hW i j) (hb j)

/-- 人手 `c_between_Lambda_half_and_twice_Lambda_half` Step 2 の前の形の形式化（記録。今の Step 2 の必要十分版ではない）:
`c(M) ≤ 2 c_+(M)`。 -/
theorem rayleighSup_le_two_mul_evenSectorRayleighSup [Nonempty n] {W : Matrix n n ℝ}
    (hW : W.IsSymm) (hWnn : ∀ k l, 0 ≤ W k l)
    {π : n → n} (hπ : Function.Involutive π) (hcomm : permMat π * W = W * permMat π) :
    rayleighSup' W ≤ 2 * evenSectorRayleighSup' W (permMat π) := by
  refine csSup_le (rayleighSet'_nonempty W) ?_
  rintro r ⟨x, hxn, rfl⟩
  have hx : vecNormSq' x = 1 := vecNormSq'_eq_one_of_vecNorm'_eq_one hxn
  set ε : Matrix n n ℝ := permMat π with hεdef
  set u : n → ℝ := absVec x with hudef
  set v : n → ℝ := u + ε *ᵥ u with hvdef
  have hεsymm : ε.IsSymm := permMat_isSymm hπ
  have hεε : ε * ε = 1 := permMat_mul_self hπ
  -- `u ≥ 0` と `εu ≥ 0`（`ε` は置換行列）
  have hu0 : ∀ i, 0 ≤ u i := fun i => abs_nonneg _
  have hεu0 : ∀ i, 0 ≤ (ε *ᵥ u) i := fun i => by
    rw [hεdef, permMat_mulVec]
    exact hu0 _
  -- `‖u‖ = ‖x‖ = 1`、`‖εu‖ = ‖u‖ = 1`
  have hun : vecNormSq' u = 1 := by rw [hudef, show vecNormSq' (absVec x) = vecNormSq' x from vecNormSq_absVec x, hx]
  have hεun : vecNormSq' (ε *ᵥ u) = 1 := by rw [hεdef, vecNormSq_permMat_mulVec hπ, hun]
  -- `εv = εu + ε²u = εu + u = v`
  have hεv : ε *ᵥ v = v := by
    rw [hvdef, Matrix.mulVec_add, Matrix.mulVec_mulVec, hεε, Matrix.one_mulVec, add_comm]
  -- `v ≥ u ≥ 0` かつ `u ≠ 0` より `v ≠ 0`（ここでは `‖v‖² ≥ ‖u‖² = 1 > 0` の形）
  have hvpos : 0 < vecNormSq' v := by
    have hle : vecNormSq' u ≤ vecNormSq' v := by
      rw [vecNormSq'_eq_sum, vecNormSq'_eq_sum]
      refine Finset.sum_le_sum fun i _ => ?_
      have hi : u i ≤ v i := by
        rw [hvdef, Pi.add_apply]
        linarith [hεu0 i]
      exact pow_le_pow_left₀ (hu0 i) hi 2
    linarith
  -- Cauchy–Schwarz: `uᵀεu ≤ ‖u‖‖εu‖ = 1`
  have hcs : u ⬝ᵥ (ε *ᵥ u) ≤ 1 := by
    have h := psd_cauchy_schwarz (dotProductBilin' (n := n)) (fun a b => dotProduct_comm a b)
      (fun y => vecNormSq'_nonneg y) (ε *ᵥ u) u
    simp only [dotProductBilin'_apply] at h
    rw [show (ε *ᵥ u) ⬝ᵥ (ε *ᵥ u) = 1 from hεun, show u ⬝ᵥ u = 1 from hun, one_mul] at h
    exact le_of_abs_le ((sq_le_one_iff_abs_le_one _).1 h)
  -- `‖v‖² = ‖u‖² + 2uᵀεu + ‖εu‖² = 2 + 2uᵀεu ≤ 4`
  have hvn : vecNormSq' v = 2 + 2 * (u ⬝ᵥ (ε *ᵥ u)) := by
    have h1 : u ⬝ᵥ u = 1 := hun
    have h2 : (ε *ᵥ u) ⬝ᵥ (ε *ᵥ u) = 1 := hεun
    rw [vecNormSq', hvdef, add_dotProduct, dotProduct_add, dotProduct_add,
      dotProduct_comm (ε *ᵥ u) u, h1, h2]
    ring
  have hv4 : vecNormSq' v ≤ 4 := by rw [hvn]; linarith
  -- `(εu)ᵀW(εu) = uᵀεWεu = uᵀWε²u = uᵀWu`
  have hεWε : (ε *ᵥ u) ⬝ᵥ W *ᵥ (ε *ᵥ u) = u ⬝ᵥ W *ᵥ u := by
    rw [← mulVec_dotProduct_selfadjoint' hεsymm u (W *ᵥ (ε *ᵥ u)), Matrix.mulVec_mulVec,
      Matrix.mulVec_mulVec, hcomm, Matrix.mul_assoc, hεε, Matrix.mul_one]
  have hcross : (ε *ᵥ u) ⬝ᵥ W *ᵥ u = u ⬝ᵥ W *ᵥ (ε *ᵥ u) :=
    bilinear_value_of_symmetric_matrix_is_symmetric' W hW _ _
  -- `vᵀWv = 2uᵀWu + 2uᵀWεu ≥ 2uᵀWu`
  have hvW : v ⬝ᵥ W *ᵥ v = 2 * (u ⬝ᵥ W *ᵥ u) + 2 * (u ⬝ᵥ W *ᵥ (ε *ᵥ u)) := by
    rw [hvdef, Matrix.mulVec_add, add_dotProduct, dotProduct_add, dotProduct_add, hεWε, hcross]
    ring
  have hcrossnn : 0 ≤ u ⬝ᵥ W *ᵥ (ε *ᵥ u) := bilin_nonneg_of_nonneg hWnn hu0 hεu0
  have huWu : 0 ≤ u ⬝ᵥ W *ᵥ u := bilin_nonneg_of_nonneg hWnn hu0 hu0
  have hvW2 : 2 * (u ⬝ᵥ W *ᵥ u) ≤ v ⬝ᵥ W *ᵥ v := by rw [hvW]; linarith
  -- `v̂ := v/‖v‖` は `𝓕^{(+)}` の単位ベクトル
  set a : ℝ := vecNormSq' v with hadef
  set c : ℝ := (Real.sqrt a)⁻¹ with hcdef
  have hc2 : c ^ 2 = a⁻¹ := by rw [hcdef, inv_pow, Real.sq_sqrt hvpos.le]
  have hunit : vecNormSq' (c • v) = 1 := by
    rw [vecNormSq'_smul, ← hadef, hc2, inv_mul_cancel₀ hvpos.ne']
  have hsec : ε *ᵥ (c • v) = c • v := by rw [Matrix.mulVec_smul, hεv]
  have hmax : (c • v) ⬝ᵥ W *ᵥ (c • v) ≤ evenSectorRayleighSup' W ε :=
    le_evenSectorRayleighSup' hsec (vecNorm'_eq_one_of_vecNormSq'_eq_one hunit)
  have hchain : x ⬝ᵥ W *ᵥ x / 2 ≤ evenSectorRayleighSup' W ε :=
    calc x ⬝ᵥ W *ᵥ x / 2
        ≤ u ⬝ᵥ W *ᵥ u / 2 := by linarith [quad_le_quad_absVec hWnn x]
      _ = 2 * (u ⬝ᵥ W *ᵥ u) / 4 := by ring
      _ ≤ 2 * (u ⬝ᵥ W *ᵥ u) / a :=
          div_le_div_of_nonneg_left (by linarith) hvpos hv4
      _ ≤ v ⬝ᵥ W *ᵥ v / a := div_le_div_of_nonneg_right hvW2 hvpos.le
      _ = (c • v) ⬝ᵥ W *ᵥ (c • v) := by rw [quad_smul', hc2, div_eq_inv_mul]
      _ ≤ evenSectorRayleighSup' W ε := hmax
  linarith

end Ising2D.NecSuf
