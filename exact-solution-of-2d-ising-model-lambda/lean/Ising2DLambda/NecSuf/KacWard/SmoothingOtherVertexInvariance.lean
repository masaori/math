/-
「横断の平滑化は他の頂点の横断数を変えない」
（`claim_smoothing_other_vertex_crossing_invariance`）の必要十分版。
具体版 `Ising2DLambda.KacWard.smoothing_other_vertex_crossing_invariance` と同じ手順
（平滑化後の積表示 → 各軸の直進通過数の不変（`w ≠ v` の場合）→ 平滑化前の積表示）で示す。

仮定の内訳:
- `hafter`・`hbefore`: 平滑化の前後の頂点 `w` の横断数は、その頂点の二軸の直進通過数の積
  （`claim_vertex_crossing_number_factorization` を平滑化の前後の通過族へ適用したもの）。
- `h₀`・`h₁`: `w ≠ v` では各軸の直進通過数は平滑化で変わらない
  （`claim_smoothing_straight_visit_count_update` の `w ≠ v` の場合）。
値の集合 `M` には乗法の演算があればよく、結合・可換・単位元は使わない
（等しい因子どうしの積が等しいことだけを使う）。格子・閉歩道・頂点の構造は使わない。
-/
import Mathlib.Algebra.Group.Defs

namespace Ising2DLambda.NecSuf.KacWard

/-- 二因子の積で書ける量は、二因子がそれぞれ変わらなければ変わらない。 -/
theorem other_vertex_two_factor_invariance_necSuf {M : Type*} [Mul M]
    (c c' n₀ n₁ n₀' n₁' : M)
    (hafter : c' = n₀' * n₁') (h₀ : n₀' = n₀) (h₁ : n₁' = n₁) (hbefore : c = n₀ * n₁) :
    c' = c := by
  calc
    -- 平滑化後の積表示（人手証明の第一の等号）
    c' = n₀' * n₁' := hafter
    -- 各軸の直進通過数の不変（人手証明の第二・第三の等号）
    _ = n₀ * n₁ := by rw [h₀, h₁]
    -- 平滑化前の積表示（人手証明の第四の等号）
    _ = c := hbefore.symm

end Ising2DLambda.NecSuf.KacWard
