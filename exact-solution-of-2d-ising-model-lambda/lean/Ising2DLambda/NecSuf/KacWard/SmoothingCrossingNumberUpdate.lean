/-
「平滑化後の横断数の全体更新」（`claim_smoothing_crossing_number_update`）の必要十分版。
本文の式変形の段をそのまま辿る。仮定は本文が引く主張の結論だけである。

- `htotal`・`htotal'`: 平滑化の前後の横断数は頂点ごとの横断数の和
  （`claim_crossing_number_vertex_decomposition` を前後の通過の族へ適用したもの）。
- `hbefore`: 横断の頂点での横断数は二軸の直進通過数の積（`claim_vertex_crossing_number_factorization`）。
- `hafter`: 平滑化後のその頂点での横断数は、二軸の直進通過数から一ずつ引いたものの積
  （`claim_smoothing_vertex_crossing_number_update`）。
- `hzero`・`hone`: 二軸の直進通過数はいずれも 1 以上（`claim_smoothing_straight_visit_count_update`）。
- `hother`: 他の頂点の横断数は変わらない（`claim_smoothing_other_vertex_crossing_invariance`）。

`n₀ n₁ + 1 = (n₀ - 1)(n₁ - 1) + n₀ + n₁` の段と、有限和から一つの項を分けて戻す段は、
証明の中で示す。格子・閉歩道・横断の構造は使わない。
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Basic

namespace Ising2DLambda.NecSuf.KacWard

open scoped BigOperators

/-- 横断数の全体更新: `c + 1 = c_sm + n₀ + n₁`。 -/
theorem single_fiber_update_sum_necSuf {V : Type} [Fintype V] [DecidableEq V]
    (total total' : ℕ) (before after : V → ℕ) (v : V) (axisZero axisOne : ℕ)
    (htotal : total = ∑ w : V, before w)
    (htotal' : total' = ∑ w : V, after w)
    (hbefore : before v = axisZero * axisOne)
    (hafter : after v = (axisZero - 1) * (axisOne - 1))
    (hzero : 1 ≤ axisZero) (hone : 1 ≤ axisOne)
    (hother : ∀ w, w ≠ v → after w = before w) :
    total + 1 = total' + axisZero + axisOne := by
  -- 本文の段「n₀ n₁ + 1 = (n₀ - 1)(n₁ - 1) + n₀ + n₁」（n₀, n₁ ≥ 1 と ℕ の分配法則）
  have hlocal : before v + 1 = after v + axisZero + axisOne := by
    rw [hbefore, hafter]
    obtain ⟨a, rfl⟩ : ∃ a, axisZero = a + 1 := ⟨axisZero - 1, by omega⟩
    obtain ⟨b, rfl⟩ : ∃ b, axisOne = b + 1 := ⟨axisOne - 1, by omega⟩
    simp only [Nat.add_sub_cancel, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega
  -- 有限和から v の項を分ける段と、他の項を平滑化後の項へ置き換える段
  have hbeforeSplit : (Finset.univ.erase v).sum before + before v = Finset.univ.sum before :=
    Finset.sum_erase_add (s := Finset.univ) before (Finset.mem_univ v)
  have hafterSplit : (Finset.univ.erase v).sum after + after v = Finset.univ.sum after :=
    Finset.sum_erase_add (s := Finset.univ) after (Finset.mem_univ v)
  have hrest : (Finset.univ.erase v).sum after =
      (Finset.univ.erase v).sum before := by
    apply Finset.sum_congr rfl
    intro w hw
    exact hother w (Finset.ne_of_mem_erase hw)
  change total + 1 = total' + axisZero + axisOne
  rw [htotal, htotal']
  change Finset.univ.sum before + 1 = Finset.univ.sum after + axisZero + axisOne
  rw [← hbeforeSplit, ← hafterSplit, hrest]
  omega

end Ising2DLambda.NecSuf.KacWard
