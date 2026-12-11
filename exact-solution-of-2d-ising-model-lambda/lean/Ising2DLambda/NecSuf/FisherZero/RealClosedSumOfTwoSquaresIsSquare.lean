/-
「実閉部分体では二つの平方の和がまた平方である」の必要十分版。

具体版と同じ手順（`x + yω` の平方根 `u` を取る、`u = a + bω` と一意表示する、展開して一意性で
`x = a·a - b·b`、`y = a·b + a·b` を読む、`c := a·a + b·b` として Gauss の恒等式へ代入する）を、
次の構造だけで行う。
- 外側の型 `K` は可換環、内側の型 `R` は可換環で、`ι : R →+* K` で外側へ送る。
- `ω * ω = -1`。展開の段に使う。
- 外側の全ての元の一意表示（第 4 条件）。`u` の表示と、`x + yω` の二つの表示の比較に使う。
- `ι x + ι y * ω` の形の元が平方根を持つこと。具体版はこれを代数閉性から得る。代数閉性のほかの帰結は使わない。
三分法・部分体であること・`Qbar` であることは使わない。
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace Ising2DLambda.NecSuf.FisherZero

theorem sum_of_two_squares_is_square_necSuf {R K : Type*} [CommRing R] [CommRing K]
    (ι : R →+* K) (ω : K) (hω : ω * ω = -1)
    (huniq : ∀ ξ : K, ∃! ab : R × R, ξ = ι ab.1 + ι ab.2 * ω)
    (hsqrt : ∀ x y : R, ∃ u : K, u * u = ι x + ι y * ω)
    (x y : R) :
    ∃ c : R, x * x + y * y = c * c := by
  -- 平方根を取る。
  obtain ⟨u, hu2⟩ := hsqrt x y
  -- 一意表示で u = a + bω。
  obtain ⟨⟨a, b⟩, hab, _⟩ := huniq u
  -- 展開して x + yω = (a·a - b·b) + (a·b + a·b)·ω。
  have hexp : ι x + ι y * ω = ι (a * a - b * b) + ι (a * b + a * b) * ω := by
    simp only [map_sub, map_add, map_mul]
    linear_combination (-1 : K) * hu2 + (u + ι a + ι b * ω) * hab + (ι b * ι b) * hω
  -- 一意性で成分を比べる。
  obtain ⟨cd, _, huniq2⟩ := huniq (ι x + ι y * ω)
  have h1 : ((x, y) : R × R) = cd := huniq2 (x, y) rfl
  have h2 : ((a * a - b * b, a * b + a * b) : R × R) = cd :=
    huniq2 (a * a - b * b, a * b + a * b) hexp
  have hxy : ((x, y) : R × R) = (a * a - b * b, a * b + a * b) := by rw [h1, ← h2]
  have hx : x = a * a - b * b := congrArg Prod.fst hxy
  have hy : y = a * b + a * b := congrArg Prod.snd hxy
  -- Gauss の恒等式へ代入する。
  refine ⟨a * a + b * b, ?_⟩
  rw [hx, hy]
  ring

end Ising2DLambda.NecSuf.FisherZero
