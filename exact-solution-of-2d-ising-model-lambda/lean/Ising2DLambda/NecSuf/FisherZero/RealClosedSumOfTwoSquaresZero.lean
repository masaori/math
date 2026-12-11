/-
「実閉部分体の二つの平方の和が零なら、両方が零である」の必要十分版。

具体版と同じ手順（因数分解、零因子の非存在、零の一意表示を組 `(x,y)` と `(x,-y)` へ当てる）を、
次の構造だけで行う。
- 外側の型 `K` は可換環で零因子を持たない（`IsDomain`）。因数分解の展開と、二因子のどちらかが零であることに使う。
- 内側の型 `R` は環で、`ι : R →+* K` で外側へ送る。`ι(-y) = -ι(y)` と `ι(0) = 0` に使う。
- `ω * ω = -1`。因数分解の第二段に使う。
- 零の一意表示（`0 = ι a + ι b * ω` を満たす組は一つしかない）。部分体であることも、零以外の元の表示も使わない。
代数閉性・三分法・`Qbar` であることは使わない。
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace Ising2DLambda.NecSuf.FisherZero

/-- 零の一意表示から、`0 = ι a + ι b * ω` の組は `(0,0)` だけである（具体版の `zero_decomposition_unique`）。 -/
theorem zero_decomposition_unique_necSuf {R K : Type*} [Ring R] [CommRing K]
    (ι : R →+* K) (ω : K)
    (huniq0 : ∃! ab : R × R, (0 : K) = ι ab.1 + ι ab.2 * ω)
    (a b : R) (h : (0 : K) = ι a + ι b * ω) :
    a = 0 ∧ b = 0 := by
  obtain ⟨ab, _, huniq⟩ := huniq0
  have h1 : (a, b) = ab := huniq (a, b) h
  have h2 : ((0 : R), (0 : R)) = ab := by
    refine huniq (0, 0) ?_
    simp
  have : (a, b) = ((0 : R), (0 : R)) := by rw [h1, ← h2]
  exact ⟨(Prod.mk.injEq .. ▸ this).1, (Prod.mk.injEq .. ▸ this).2⟩

theorem sq_add_sq_eq_zero_necSuf {R K : Type*} [Ring R] [CommRing K] [IsDomain K]
    (ι : R →+* K) (ω : K) (hω : ω * ω = -1)
    (huniq0 : ∃! ab : R × R, (0 : K) = ι ab.1 + ι ab.2 * ω)
    (x y : R) (h : ι x * ι x + ι y * ι y = 0) :
    x = 0 ∧ y = 0 := by
  -- 因数分解して零因子が無いことを使う。
  have hfac : (ι x + ι y * ω) * (ι x - ι y * ω) = 0 := by
    calc (ι x + ι y * ω) * (ι x - ι y * ω)
        = ι x * ι x - ι y * ι y * (ω * ω) := by ring
      _ = ι x * ι x - ι y * ι y * (-1) := by rw [hω]
      _ = ι x * ι x + ι y * ι y := by ring
      _ = 0 := h
  rcases mul_eq_zero.mp hfac with hzero | hzero
  · -- 第 1 の場合: 組 (x, y) へ零の一意表示を当てる。
    exact zero_decomposition_unique_necSuf ι ω huniq0 x y hzero.symm
  · -- 第 2 の場合: x - yω = x + (-y)ω なので組 (x, -y) へ当てる。
    have hzero' : (0 : K) = ι x + ι (-y) * ω := by
      rw [map_neg]
      linear_combination -hzero
    obtain ⟨hx, hy⟩ := zero_decomposition_unique_necSuf ι ω huniq0 x (-y) hzero'
    exact ⟨hx, neg_eq_zero.mp hy⟩

end Ising2DLambda.NecSuf.FisherZero
