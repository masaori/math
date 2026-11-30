/-
# `G''(κ) ≥ (1/2π)log(1/|κ|) − 6/5`（`G''(κ) → +∞` の下からの評価。**具体版**）

対応する人手証明: `structured-latex/notes/claims_unused_by_chapter_goals_not_adopted.ts` の
`note_critical_011_theorem_second_derivative_log_divergence_diverges_to_infinity_unused_by_chapter_goals`
（2026-11-30 に、本文 `second_derivative_log_divergence` の「とくに `G''(κ) → +∞`」の側を参照用ノートへ退避した。
この Lean は形式化の記録として残す）。

ノートの証明の 1 行目（絶対値の評価から下からの評価）だけを形式化する。`+∞` への発散そのものは形式化しない。
本文の到達点の証明は、どれもこの主張を引かない（`specific_heat_log_divergence` は絶対値の評価だけを使う）。
必要十分版は置かない（絶対値の評価の片側を取るだけである）。
-/
import Ising2D.CriticalPoint.CriticalPointAndLogDivergence.TheoremSecondDerivativeLogDivergence

namespace Ising2D

/-- **ノートの証明の 1 行目**: `G''(κ) ≥ (1/2π)log(1/|κ|) - 6/5`（`0 < |κ| ≤ 1/2`）。
根拠は本文 `second_derivative_log_divergence` の絶対値の評価。 -/
theorem Gsecond_ge {κ : ℝ} (h0 : κ ≠ 0) (h1 : |κ| ≤ 1/2) :
    (1 / (2 * Real.pi)) * Real.log (1 / |κ|) - 6/5 ≤ Gsecond κ := by
  have h := second_derivative_log_divergence h0 h1
  have := abs_le.1 h
  linarith [this.1]

end Ising2D
