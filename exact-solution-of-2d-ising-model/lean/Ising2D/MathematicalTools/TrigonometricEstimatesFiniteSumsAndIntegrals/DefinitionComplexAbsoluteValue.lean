/-
# 複素数の絶対値（具体版）

正本: `structured-latex/content/000_calculation_formulae_30_44.ts`
（`calculation_formulae_031_definition_abs_arg`、ラベル **`def_abs_arg`**）

人手は `z ∈ ℂ` について `|z| := pr_1(φ_polar(z))` と定める。`φ_polar`（`def_phi_polar`）は `z = (x, y)` を
六つの場合に分けて極座標表現の同値類 `[(r, θ)]_∼` へ送り、`pr_1`（`first_and_second_projections`）は `[(r, θ)]_∼ ↦ r` である。
したがって `|(x, y)|` は、`φ_polar` の各場合の代表の第 1 成分である:
`x > 0`、`x < 0 ∧ y ≥ 0`、`x < 0 ∧ y < 0` のとき `√(x² + y²)^{(ℝ_{≥0})}`、`x = 0 ∧ y > 0` のとき `y`、
`x = 0 ∧ y < 0` のとき `−y`、`x = 0 ∧ y = 0` のとき `0`。
mathlib の `‖z‖`（`Complex.instNorm`）は `√(normSq z)` として定められており、極座標表現の同値類を経ないので、
Lean の `‖z‖` を人手の `|z|` として使い、`φ_polar` の六つの場合のそれぞれで `‖(x, y)‖` がその場合の代表の第 1 成分に等しいことを
補題一本 `complex_norm_mk_eq_first_component_of_phi_polar` で述べる。人手が型 `|·| : ℂ → ℝ_{≥0}` で述べる `|z| ≥ 0` も、
六つの場合の第 1 成分がどれも非負であることから同じ補題の最後の成分で述べる（人手の証明が `def_abs_arg` の `|z| ∈ ℝ_{≥0}` を引く行は、具体版ではこの成分を引く）。人手の `(x, y) ∈ ℂ` は Lean の `⟨x, y⟩ : ℂ` である
（`DefinitionComplexNumbers.lean`）。極座標表現の同値類・`φ_polar`・`pr_1` の具体版は置いていない（具体版の定義と主張に出ない）。

定義であり、主張に固有の構造は定義の式だけなので、必要十分版は置かない。
-/
import Mathlib.Analysis.Complex.Basic

namespace Ising2D

/-- **`def_abs_arg`**: `‖(x, y)‖` は、`φ_polar(x, y)` の六つの場合のそれぞれの代表 `(r, θ)` の第 1 成分 `r` に等しく、`‖(x, y)‖ ≥ 0`。 -/
theorem complex_norm_mk_eq_first_component_of_phi_polar (x y : ℝ) :
    (x > 0 → ‖(⟨x, y⟩ : ℂ)‖ = Real.sqrt (x ^ 2 + y ^ 2)) ∧
    (x < 0 → y ≥ 0 → ‖(⟨x, y⟩ : ℂ)‖ = Real.sqrt (x ^ 2 + y ^ 2)) ∧
    (x < 0 → y < 0 → ‖(⟨x, y⟩ : ℂ)‖ = Real.sqrt (x ^ 2 + y ^ 2)) ∧
    (x = 0 → y > 0 → ‖(⟨x, y⟩ : ℂ)‖ = y) ∧
    (x = 0 → y < 0 → ‖(⟨x, y⟩ : ℂ)‖ = -y) ∧
    (x = 0 → y = 0 → ‖(⟨x, y⟩ : ℂ)‖ = 0) ∧
    ‖(⟨x, y⟩ : ℂ)‖ ≥ 0 := by
  have hnorm : ‖(⟨x, y⟩ : ℂ)‖ = Real.sqrt (x ^ 2 + y ^ 2) := by
    rw [Complex.norm_def, Complex.normSq_mk, ← sq, ← sq]  -- mathlib の `‖z‖ = √(normSq z)`、`normSq (x, y) = x·x + y·y`
  have h4 : x = 0 → y > 0 → ‖(⟨x, y⟩ : ℂ)‖ = y := by
    intro hx hy
    rw [hnorm, hx, zero_pow two_ne_zero, zero_add, Real.sqrt_sq hy.le]
  have h5 : x = 0 → y < 0 → ‖(⟨x, y⟩ : ℂ)‖ = -y := by
    intro hx hy
    rw [hnorm, hx, zero_pow two_ne_zero, zero_add, ← neg_sq, Real.sqrt_sq (neg_nonneg.mpr hy.le)]
  have h6 : x = 0 → y = 0 → ‖(⟨x, y⟩ : ℂ)‖ = 0 := by
    intro hx hy
    rw [hnorm, hx, hy, zero_pow two_ne_zero, zero_add, Real.sqrt_zero]
  refine ⟨fun _ => hnorm, fun _ _ => hnorm, fun _ _ => hnorm, h4, h5, h6, ?_⟩
  -- 六つの場合の第 1 成分はどれも非負である
  rcases lt_trichotomy x 0 with hx | hx | hx
  · rw [hnorm]; exact Real.sqrt_nonneg _                 -- `x < 0` の二つの場合: `√(x² + y²) ≥ 0`
  · rcases lt_trichotomy y 0 with hy | hy | hy
    · rw [h5 hx hy]; exact (neg_pos.mpr hy).le           -- `x = 0, y < 0`: `−y > 0`
    · rw [h6 hx hy]                                      -- `x = 0, y = 0`: `0`
    · rw [h4 hx hy]; exact hy.le                         -- `x = 0, y > 0`: `y > 0`
  · rw [hnorm]; exact Real.sqrt_nonneg _                 -- `x > 0`: `√(x² + y²) ≥ 0`

end Ising2D
