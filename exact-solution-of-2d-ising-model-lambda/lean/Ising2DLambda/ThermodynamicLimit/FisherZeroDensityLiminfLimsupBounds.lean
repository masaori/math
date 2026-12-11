/-
章「Fisher 零点の個数と密度」の主定理「格子点数あたりの Fisher 零点数の下極限と上極限は 0 以上 2 以下である」
（`claim_fisher_zero_density_liminf_limsup_bounds`）の具体版。

  人手証明                                                          このファイル
  準備: 任意の N, M について i_N ≤ ι(ν_K) ≤ s_M（K = max N M）       `fisherZeroDensityTailInf_le_tailSup`
  準備: 0 は T_N の下界なので 0 ≤ i_N                               `fisherZeroDensityTailInf_nonneg`
  準備: 2 は T_N の上界なので s_N ≤ 2                               `fisherZeroDensityTailSup_le_two`
  準備: 各 s_M は {i_N} の上界なので ν_ ≤ s_M、よって ν_ ≤ ν̄        `fisherZeroDensityLiminf_le_limsup`
  0 ≤ i_1 ≤ ν_ ≤ ν̄ ≤ s_1 ≤ 2                                       `fisherZeroDensityLiminf_limsup_bounds`

住処: ℝ（完備性。`sSup`・`sInf` は上限・下限）。列の収束は主張しない。
-/
import Ising2DLambda.ThermodynamicLimit.FisherZeroDensityLimsupLiminf

namespace Ising2DLambda.ThermodynamicLimit

open Ising2DLambda.AlgebraicEigenvalue
open Ising2DLambda.FisherZero

variable (data : RealClosedSubfieldData) (c : ℚ × ℚ) (r : {r : ℚ // 0 < r})

/-- 準備: 尾部の下限は、別の尾部の上限を超えない（`K = max N M` の項が両方の尾部に入る）。 -/
theorem fisherZeroDensityTailInf_le_tailSup (N M : ℕ) :
    sInf (fisherZeroDensityTail data c r N) ≤ sSup (fisherZeroDensityTail data c r M) := by
  have hN : ((fisherZeroDensitySequence data c r (max N M) : ℚ) : ℝ) ∈
      fisherZeroDensityTail data c r N := ⟨max N M, le_max_left N M, rfl⟩
  have hM : ((fisherZeroDensitySequence data c r (max N M) : ℚ) : ℝ) ∈
      fisherZeroDensityTail data c r M := ⟨max N M, le_max_right N M, rfl⟩
  calc sInf (fisherZeroDensityTail data c r N)
      ≤ ((fisherZeroDensitySequence data c r (max N M) : ℚ) : ℝ) :=
        csInf_le (fisherZeroDensityTail_bddBelow data c r N) hN
    _ ≤ sSup (fisherZeroDensityTail data c r M) :=
        le_csSup (fisherZeroDensityTail_bddAbove data c r M) hM

/-- 準備: `0` は尾部 `T_N` の下界なので、下限は `0` 以上。 -/
theorem fisherZeroDensityTailInf_nonneg (N : ℕ) : 0 ≤ sInf (fisherZeroDensityTail data c r N) := by
  refine le_csInf (fisherZeroDensityTail_nonempty data c r N) ?_
  rintro t ⟨L, _, rfl⟩
  have h : ((0 : ℚ) : ℝ) ≤ ((fisherZeroDensitySequence data c r L : ℚ) : ℝ) :=
    Rat.cast_le.mpr (fisherZeroDensitySequence_nonneg data c r L)
  simpa using h

/-- 準備: `2` は尾部 `T_N` の上界なので、上限は `2` 以下。 -/
theorem fisherZeroDensityTailSup_le_two (N : ℕ) : sSup (fisherZeroDensityTail data c r N) ≤ 2 := by
  refine csSup_le (fisherZeroDensityTail_nonempty data c r N) ?_
  rintro t ⟨L, _, rfl⟩
  have h : ((fisherZeroDensitySequence data c r L : ℚ) : ℝ) ≤ ((2 : ℚ) : ℝ) :=
    Rat.cast_le.mpr (fisherZeroDensitySequence_le_two data c r L)
  simpa using h

/-- 準備: 下極限は上極限を超えない。各 `s_M` は `{i_N}` の上界なので `ν_ ≤ s_M`、
よって `ν_` は `{s_M}` の下界で `ν_ ≤ ν̄`。 -/
theorem fisherZeroDensityLiminf_le_limsup :
    fisherZeroDensityLiminf data c r ≤ fisherZeroDensityLimsup data c r := by
  refine le_csInf (fisherZeroDensityTailSupSet_nonempty data c r) ?_
  rintro s ⟨M, _, rfl⟩
  refine csSup_le (fisherZeroDensityTailInfSet_nonempty data c r) ?_
  rintro i ⟨N, _, rfl⟩
  exact fisherZeroDensityTailInf_le_tailSup data c r N M

/-- `claim_fisher_zero_density_liminf_limsup_bounds` の具体版:
`0 ≤ ν_(c,r) ≤ ν̄(c,r) ≤ 2`。人手証明の一続き `0 ≤ i_1 ≤ ν_ ≤ ν̄ ≤ s_1 ≤ 2` と同じ順。 -/
theorem fisherZeroDensityLiminf_limsup_bounds :
    0 ≤ fisherZeroDensityLiminf data c r ∧
      fisherZeroDensityLiminf data c r ≤ fisherZeroDensityLimsup data c r ∧
      fisherZeroDensityLimsup data c r ≤ 2 := by
  -- 0 ≤ i_1
  have h0 : 0 ≤ sInf (fisherZeroDensityTail data c r 1) :=
    fisherZeroDensityTailInf_nonneg data c r 1
  -- i_1 ≤ ν_（上限は元以上）
  have h1 : sInf (fisherZeroDensityTail data c r 1) ≤ fisherZeroDensityLiminf data c r :=
    le_csSup (fisherZeroDensityTailInfSet_bddAbove data c r) ⟨1, le_rfl, rfl⟩
  -- ν_ ≤ ν̄
  have h2 : fisherZeroDensityLiminf data c r ≤ fisherZeroDensityLimsup data c r :=
    fisherZeroDensityLiminf_le_limsup data c r
  -- ν̄ ≤ s_1（下限は元以下）
  have h3 : fisherZeroDensityLimsup data c r ≤ sSup (fisherZeroDensityTail data c r 1) :=
    csInf_le (fisherZeroDensityTailSupSet_bddBelow data c r) ⟨1, le_rfl, rfl⟩
  -- s_1 ≤ 2
  have h4 : sSup (fisherZeroDensityTail data c r 1) ≤ 2 :=
    fisherZeroDensityTailSup_le_two data c r 1
  exact ⟨h0.trans h1, h2, h3.trans h4⟩

end Ising2DLambda.ThermodynamicLimit
