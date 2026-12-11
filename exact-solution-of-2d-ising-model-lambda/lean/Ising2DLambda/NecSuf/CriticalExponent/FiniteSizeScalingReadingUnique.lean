/-
`claim_finite_size_scaling_exponent_unique` の必要十分版。

具体版と同じ手順（ε := (1/μ' − 1/μ)/2、L := N + N' + 2、推移律、ι の反映、ℚ の三分法）のまま、
具体版が使わない構造を外した。
  - 読みの列の値の住処 ℝ は、狭義順序の推移律と和・差の記号だけを持つ型 `K` に置き換える。
    実対数・実現データ・先頭距離は、列 `a` の中身として外へ出る。
  - 包含 ι : ℚ → K に要るのは、和と差を保つことと狭義順序を反映することだけである。
  - 指数の正値性 0 < ν は、読みの条件にも結論にも使わないので仮定に置かない。
残した構造: ε と ν は ℚ を走る。ε を二つの有理数の差の半分に取る段と、ℚ の順序の三分法・
除法 1/(1/ν) = ν が要るからである。
-/
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic.Ring

namespace Ising2DLambda.NecSuf.CriticalExponent

/-- 列 `a` で目標 `c` を ε–N の意味で読めること。 -/
def ReadsTarget {K : Type*} [Preorder K] [Add K] [Sub K] (iota : ℚ → K)
    (a : (L : ℕ) → 2 ≤ L → K) (c : ℚ) : Prop :=
  ∀ ε : ℚ, 0 < ε → ∃ N : ℕ, ∀ L : ℕ, ∀ hL : 2 ≤ L, N ≤ L →
    iota c - iota ε < a L hL ∧ a L hL < iota c + iota ε

/-- 同じ列で目標 1/ν と 1/ν' を読めるなら ν = ν'。 -/
theorem reads_target_unique_necSuf {K : Type*} [Preorder K] [Add K] [Sub K]
    (iota : ℚ → K)
    (iotaAdd : ∀ x y : ℚ, iota (x + y) = iota x + iota y)
    (iotaSub : ∀ x y : ℚ, iota (x - y) = iota x - iota y)
    (iotaReflect : ∀ x y : ℚ, iota x < iota y → x < y)
    (a : (L : ℕ) → 2 ≤ L → K) (nu nu' : ℚ)
    (hRead : ReadsTarget iota a (1 / nu)) (hRead' : ReadsTarget iota a (1 / nu')) :
    nu = nu' := by
  have hNotLt : ∀ mu mu' : ℚ, ReadsTarget iota a (1 / mu) →
      ReadsTarget iota a (1 / mu') → ¬ (1 / mu < 1 / mu') := by
    intro mu mu' hReadMu hReadMu' hlt
    set ε : ℚ := (1 / mu' - 1 / mu) / 2 with hε_def
    have hε : 0 < ε := div_pos (sub_pos.mpr hlt) two_pos
    obtain ⟨N, hN⟩ := hReadMu ε hε
    obtain ⟨N', hN'⟩ := hReadMu' ε hε
    have hL : 2 ≤ N + N' + 2 := by omega
    have hNL : N ≤ N + N' + 2 := by omega
    have hN'L : N' ≤ N + N' + 2 := by omega
    have hUpper := (hN (N + N' + 2) hL hNL).2
    have hLower := (hN' (N + N' + 2) hL hN'L).1
    have hK : iota (1 / mu') - iota ε < iota (1 / mu) + iota ε := lt_trans hLower hUpper
    have hKSum : iota (1 / mu' - ε) < iota (1 / mu + ε) := by
      rw [iotaSub, iotaAdd]
      exact hK
    have hRat : 1 / mu' - ε < 1 / mu + ε := iotaReflect _ _ hKSum
    have hZero : (1 / mu + ε) - (1 / mu' - ε) = 0 := by
      rw [hε_def]
      ring
    have hPos : 0 < (1 / mu + ε) - (1 / mu' - ε) := sub_pos.mpr hRat
    rw [hZero] at hPos
    exact lt_irrefl 0 hPos
  set c : ℚ := 1 / nu with hc_def
  set c' : ℚ := 1 / nu' with hc'_def
  have hc : c = c' := by
    rcases lt_trichotomy c c' with hlt | heq | hgt
    · exact absurd hlt (hNotLt nu nu' hRead hRead')
    · exact heq
    · exact absurd hgt (hNotLt nu' nu hRead' hRead)
  calc nu = 1 / (1 / nu) := (one_div_one_div nu).symm
    _ = 1 / c := by rw [hc_def]
    _ = 1 / c' := by rw [hc]
    _ = 1 / (1 / nu') := by rw [hc'_def]
    _ = nu' := one_div_one_div nu'

end Ising2DLambda.NecSuf.CriticalExponent
