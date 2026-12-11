/-
人手証明 `claim_finite_size_scaling_exponent_unique` の具体版。

  人手証明                                                         このファイル
  c := 1/ν、c' := 1/ν'（ℚ の除法）                                  `c`・`c'`
  1/μ < 1/μ' なら ε := (1/μ' − 1/μ)/2 ∈ ℚ_{>0} を取る               `hNotLt` の `ε`・`hε`
  読みの定義を μ と μ' へ当てて N・N' を取る                         `hRead ε hε`・`hRead' ε hε`
  L := N + N' + 2 で 2 ≤ L、N ≤ L、N' ≤ L                           `hL`・`hNL`・`hN'L`
  ι(1/μ') − ι(ε) < a_ρ(L) < ι(1/μ) + ι(ε)（ℝ の順序の推移律）       `hReal`
  ι が和と差を保つ                                                   `hRealSum`
  ι が狭義順序を反映する                                             `hRat`
  (1/μ + ε) − (1/μ' − ε) = 0（ℚ の四則と ε の定義）                  `hZero`
  c < c' と c' < c はどちらも起きない（μ と μ' の役割を入れ替える）    `lt_trichotomy` の三つの枝
  ν = 1/c = 1/c' = ν'                                                結びの `calc`

住処: R（実対数と極限の量化を含む読みの条件だけが実数体に住む。結論 ν = ν' は ℚ の等式）。
-/
import Ising2DLambda.CriticalExponent.FiniteSizeScalingReading

namespace Ising2DLambda.CriticalExponent

open Ising2DLambda.AlgebraicEigenvalue
open Ising2DLambda.FisherZero

/-- 同じ実現データの下で読める指数は一つしかない。 -/
theorem finiteSizeScaling_reads_unique (base : RealClosedSubfieldData)
    (real : RealClosedRealization base) (s : Qbar) (hs : s * s = 2)
    (nu : ℚ) (hnu : 0 < nu) (nu' : ℚ) (hnu' : 0 < nu')
    (hRead : FiniteSizeScalingReads base real s hs nu hnu)
    (hRead' : FiniteSizeScalingReads base real s hs nu' hnu') :
    nu = nu' := by
  -- 人手証明: 1/μ < 1/μ' のとき、μ と μ' の両方が読めることはない。
  have hNotLt : ∀ (mu : ℚ) (hmu : 0 < mu) (mu' : ℚ) (hmu' : 0 < mu'),
      FiniteSizeScalingReads base real s hs mu hmu →
      FiniteSizeScalingReads base real s hs mu' hmu' →
      ¬ (1 / mu < 1 / mu') := by
    intro mu hmu mu' hmu' hReadMu hReadMu' hlt
    -- 人手証明: ε := (1/μ' − 1/μ)/2 ∈ ℚ_{>0}（ℚ の四則と順序）。
    set ε : ℚ := (1 / mu' - 1 / mu) / 2 with hε_def
    have hε : 0 < ε := div_pos (sub_pos.mpr hlt) two_pos
    -- 人手証明: 読みの定義を μ と μ' へ当てて N と N' を取る。
    obtain ⟨N, hN⟩ := hReadMu ε hε
    obtain ⟨N', hN'⟩ := hReadMu' ε hε
    -- 人手証明: L := N + N' + 2。
    have hL : 2 ≤ N + N' + 2 := by omega
    have hNL : N ≤ N + N' + 2 := by omega
    have hN'L : N' ≤ N + N' + 2 := by omega
    -- 人手証明: μ の読みの上側と μ' の読みの下側を ℝ の順序の推移律でつなぐ。
    have hUpper := (hN (N + N' + 2) hL hNL).2
    have hLower := (hN' (N + N' + 2) hL hN'L).1
    have hReal : ((1 / mu' : ℚ) : ℝ) - (ε : ℝ) < ((1 / mu : ℚ) : ℝ) + (ε : ℝ) :=
      hLower.trans hUpper
    -- 人手証明: ι は和と差を保つ。
    have hRealSum : (((1 / mu' - ε : ℚ)) : ℝ) < (((1 / mu + ε : ℚ)) : ℝ) := by
      rw [Rat.cast_sub, Rat.cast_add]
      exact hReal
    -- 人手証明: ι は狭義順序を反映する。
    have hRat : 1 / mu' - ε < 1 / mu + ε := Rat.cast_lt.mp hRealSum
    -- 人手証明: (1/μ + ε) − (1/μ' − ε) = 0（ℚ の四則と ε の定義）。
    have hZero : (1 / mu + ε) - (1 / mu' - ε) = 0 := by
      rw [hε_def]
      ring
    -- 人手証明: 左辺 < 右辺 なのに右辺 − 左辺 = 0 は ℚ の順序に反する。
    have hPos : 0 < (1 / mu + ε) - (1 / mu' - ε) := sub_pos.mpr hRat
    rw [hZero] at hPos
    exact lt_irrefl 0 hPos
  -- 人手証明: c := 1/ν、c' := 1/ν' とし、ℚ の順序の三分法で c = c' を得る。
  set c : ℚ := 1 / nu with hc_def
  set c' : ℚ := 1 / nu' with hc'_def
  have hc : c = c' := by
    rcases lt_trichotomy c c' with hlt | heq | hgt
    · exact absurd hlt (hNotLt nu hnu nu' hnu' hRead hRead')
    · exact heq
    · exact absurd hgt (hNotLt nu' hnu' nu hnu hRead' hRead)
  -- 人手証明: ν = 1/(1/ν) = 1/c = 1/c' = 1/(1/ν') = ν'（ℚ の除法）。
  calc nu = 1 / (1 / nu) := (one_div_one_div nu).symm
    _ = 1 / c := by rw [hc_def]
    _ = 1 / c' := by rw [hc]
    _ = 1 / (1 / nu') := by rw [hc'_def]
    _ = nu' := one_div_one_div nu'

end Ising2DLambda.CriticalExponent
