/-
「辺を共有しない二本の閉歩道の混合横断数は交差形式に等しい」
（`claim_disjoint_walk_mutual_crossing_intersection`）の必要十分版。

具体版と同じ手順で証明する。
- `halfEdgeUse_local_crossing`: 同じ頂点の二通過について、横断の指示子が
  局所項「左を `C`・上を `D`」+「下を `C`・右を `D`」に等しい（四半辺の場合分け）。
- `mutualCrossing_parity`: 通過の対の和へ頂点の和を差し込み、分配して
  頂点ごとの半辺の使用回数の積の和にする（有限和）。
- `vertexHalfEdgeUse_four_directions`: 各頂点で四つの半辺の使用回数の和は零（台が偶辺鎖であること）。
- `mutualCrossing_eq_intersection_necSuf`: 頂点を座標の対 `(i, j)` に取り、半辺の使用回数を台の係数で書き、
  頂点の和を二重和に分け、`j` をずらして交差形式 `I_L` の和の形へ並べ替える（式変形の二行目まで）。
本文の式変形の最後の段（`claim_even_edge_chain_intersection` を引く段）は、その主張自身の必要十分版を持つので、
ここには置かない。導出はその主張の導出を引いて得る。

格子・トーラス・辺の標識は取り去った。残した仮定と、その理由:
- 方向を `ZMod 4` に置き、入辺は `a + 2`、出辺は `a'` の半辺を使うとする。四半辺のうち
  左（2）・上（3）・下（1）・右（0）を局所項が名指すので、四方向の構造は外せない。
- 共通の頂点で二本の使う半辺が交わらないこと。外すと `a = a' = 0`（直進）と
  `b = 0, b' = 3`（左の半辺を共有する）で、横断しないのに局所項が一になる。
- 係数は `𝔽₂`。`a = 0, a' = 1` と `b = 1, b' = 0` のように二本がともに曲がると、
  局所項の二つの真偽値がともに一になり、和 `2` を零と読む必要がある。
- 座標は有限加法群 `G` の元の対。隣の座標へのずれ `o`（具体版では `1`）による係数のずらしと、
  `j ↦ j - o` の全単射による和の付け替えに加法群が要る。`G` の乗法と `o = 1` は使わない。半辺と台の係数の対応（どの辺が頂点の左・上・下・右か）は
  格子の幾何なので、使用回数と係数の等式として受ける。
- 非後退 `a' ≠ a + 2` は仮定しない。局所の場合分けは、半辺が交わらなければ非後退なしで通る
  （具体版で非後退を使うのは、一歩の回転数が零であることを `a' = a` へ直す段だけである）。
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

namespace Ising2DLambda.NecSuf.KacWard

open Finset

/-- 方向 `d ∈ ℤ/4ℤ` の軸（横 0・縦 1）。 -/
def halfEdgeAxis (d : ZMod 4) : ZMod 2 := (d.val : ZMod 2)

/-- 入る方向 `a`・出る方向 `a'` の通過が、方向 `d` の半辺を使う回数（𝔽₂）。 -/
def halfEdgeUse (a a' d : ZMod 4) : ZMod 2 :=
  (if a + 2 = d then 1 else 0) + (if a' = d then 1 else 0)

/-- 同じ頂点の二通過の局所の場合分け。横断の指示子は局所項に等しい。 -/
theorem halfEdgeUse_local_crossing (a a' b b' : ZMod 4)
    (hdisj : ∀ d, ¬ ((a + 2 = d ∨ a' = d) ∧ (b + 2 = d ∨ b' = d))) :
    (if a' = a ∧ b' = b ∧ halfEdgeAxis a ≠ halfEdgeAxis b then (1 : ZMod 2) else 0) =
      halfEdgeUse a a' 2 * halfEdgeUse b b' 3 + halfEdgeUse a a' 1 * halfEdgeUse b b' 0 := by
  revert a a' b b'
  unfold halfEdgeUse halfEdgeAxis
  decide

/-- 一つの通過の四つの半辺の使用回数の和は零である（右・左・下・上の順。具体版の台の係数の並び）。 -/
theorem halfEdgeUse_four_directions (a a' : ZMod 4) :
    halfEdgeUse a a' 0 + halfEdgeUse a a' 2 + halfEdgeUse a a' 1 + halfEdgeUse a a' 3 = 0 := by
  revert a a'
  unfold halfEdgeUse
  decide

/-- 頂点 `v` で通過の族が方向 `d` の半辺を使う回数の和。 -/
def vertexHalfEdgeUse {I V : Type*} [Fintype I] [DecidableEq V]
    (p : I → V) (a a' : I → ZMod 4) (v : V) (d : ZMod 4) : ZMod 2 :=
  ∑ r, if p r = v then halfEdgeUse (a r) (a' r) d else 0

/-- 頂点ごとの四半辺の使用回数の和は零（台が偶辺鎖であること）。 -/
theorem vertexHalfEdgeUse_four_directions {I V : Type*} [Fintype I] [DecidableEq V]
    (p : I → V) (a a' : I → ZMod 4) (v : V) :
    vertexHalfEdgeUse p a a' v 0 + vertexHalfEdgeUse p a a' v 2 +
      vertexHalfEdgeUse p a a' v 1 + vertexHalfEdgeUse p a a' v 3 = 0 := by
  unfold vertexHalfEdgeUse
  rw [← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
  apply sum_eq_zero
  intro r _
  split_ifs
  · exact halfEdgeUse_four_directions (a r) (a' r)
  · simp

/-- 混合横断の指示子の和は、頂点ごとの半辺の使用回数の積の和に等しい。 -/
theorem mutualCrossing_parity {I J V : Type*} [Fintype I] [Fintype J] [Fintype V]
    [DecidableEq V]
    (p : I → V) (q : J → V) (a a' : I → ZMod 4) (b b' : J → ZMod 4)
    (hdisj : ∀ r s, p r = q s →
      ∀ d, ¬ ((a r + 2 = d ∨ a' r = d) ∧ (b s + 2 = d ∨ b' s = d))) :
    (∑ r, ∑ s, if p r = q s ∧ a' r = a r ∧ b' s = b s ∧
        halfEdgeAxis (a r) ≠ halfEdgeAxis (b s) then (1 : ZMod 2) else 0) =
      ∑ v, (vertexHalfEdgeUse p a a' v 2 * vertexHalfEdgeUse q b b' v 3 +
        vertexHalfEdgeUse p a a' v 1 * vertexHalfEdgeUse q b b' v 0) := by
  calc
    (∑ r, ∑ s, if p r = q s ∧ a' r = a r ∧ b' s = b s ∧
        halfEdgeAxis (a r) ≠ halfEdgeAxis (b s) then (1 : ZMod 2) else 0)
        = ∑ r, ∑ s, if p r = q s then
            (halfEdgeUse (a r) (a' r) 2 * halfEdgeUse (b s) (b' s) 3 +
              halfEdgeUse (a r) (a' r) 1 * halfEdgeUse (b s) (b' s) 0) else 0 := by
          refine sum_congr rfl fun r _ => sum_congr rfl fun s _ => ?_
          by_cases hv : p r = q s
          · rw [if_pos hv, ← halfEdgeUse_local_crossing _ _ _ _ (hdisj r s hv)]
            simp [hv]
          · simp [hv]
    _ = ∑ r, ∑ s, ∑ v, ((if p r = v then halfEdgeUse (a r) (a' r) 2 else 0) *
            (if q s = v then halfEdgeUse (b s) (b' s) 3 else 0) +
          (if p r = v then halfEdgeUse (a r) (a' r) 1 else 0) *
            (if q s = v then halfEdgeUse (b s) (b' s) 0 else 0)) := by
          -- 具体版と同じ段: 共通の頂点なら頂点の和はその頂点の項だけ、そうでなければ全ての項が零。
          refine sum_congr rfl fun r _ => sum_congr rfl fun s _ => ?_
          by_cases hv : p r = q s
          · rw [if_pos hv, Finset.sum_eq_single (p r)]
            · simp [hv]
            · intro v _ hne
              simp [Ne.symm hne]
            · simp
          · rw [if_neg hv]
            symm
            apply sum_eq_zero
            intro v _
            by_cases h1 : p r = v
            · have h2 : q s ≠ v := fun h => hv (h1.trans h.symm)
              simp [h2]
            · simp [h1]
    _ = ∑ v, ∑ r, ∑ s, ((if p r = v then halfEdgeUse (a r) (a' r) 2 else 0) *
            (if q s = v then halfEdgeUse (b s) (b' s) 3 else 0) +
          (if p r = v then halfEdgeUse (a r) (a' r) 1 else 0) *
            (if q s = v then halfEdgeUse (b s) (b' s) 0 else 0)) := by
          exact (sum_congr rfl fun r _ => sum_comm).trans sum_comm
    _ = ∑ v, (vertexHalfEdgeUse p a a' v 2 * vertexHalfEdgeUse q b b' v 3 +
          vertexHalfEdgeUse p a a' v 1 * vertexHalfEdgeUse q b b' v 0) := by
          refine sum_congr rfl fun v _ => ?_
          simp only [vertexHalfEdgeUse, sum_mul_sum, ← sum_add_distrib]

/-- 頂点の和を座標の二重和に分け、`j` を `o` だけずらして交差形式の和の形へ並べ替える。 -/
theorem vertexSum_eq_coefficientIntersection_necSuf {G K : Type*} [AddCommGroup G] [Fintype G]
    [NonUnitalNonAssocSemiring K] (o : G) (HC VC HD VD : G → G → K) :
    (∑ v : G × G, (HC v.1 (v.2 - o) * VD (v.1 - o) v.2 + VC v.1 v.2 * HD v.1 v.2)) =
      ∑ i : G, ∑ j : G, (HC i j * VD (i - o) (j + o) + VC i j * HD i j) := by
  calc (∑ v : G × G, (HC v.1 (v.2 - o) * VD (v.1 - o) v.2 + VC v.1 v.2 * HD v.1 v.2))
      -- 頂点の和を座標の二重和に分ける
      = ∑ i : G, ∑ j : G, (HC i (j - o) * VD (i - o) j + VC i j * HD i j) :=
        Fintype.sum_prod_type _
      -- 第一項の `j` を `j - o ↦ j` で付け替える
    _ = ∑ i : G, ∑ j : G, (HC i j * VD (i - o) (j + o) + VC i j * HD i j) := by
        refine sum_congr rfl fun i _ => ?_
        rw [sum_add_distrib, sum_add_distrib]
        congr 1
        exact Fintype.sum_equiv (Equiv.subRight o) _ _ (fun j => by simp)

/-- 混合横断の指示子の和は、二つの台の交差形式に等しい（式変形の二行目まで）。 -/
theorem mutualCrossing_eq_intersection_necSuf {I J G : Type*} [Fintype I] [Fintype J]
    [AddCommGroup G] [Fintype G] [DecidableEq G]
    (p : I → G × G) (q : J → G × G) (a a' : I → ZMod 4) (b b' : J → ZMod 4)
    -- 共通の頂点で二本の使う半辺は交わらない（主張の前提「辺を共有しない」から）。
    (hdisj : ∀ r s, p r = q s →
      ∀ d, ¬ ((a r + 2 = d ∨ a' r = d) ∧ (b s + 2 = d ∨ b' s = d)))
    (o : G) (HC VC HD VD : G → G → ZMod 2)
    -- 頂点 `(i, j)` の左・下の半辺の使用回数は、一本目の台の横辺 `(i, j - o)`・縦辺 `(i, j)` の係数。
    -- どの辺が頂点のどの向きの半辺かは格子の幾何なので削れない。
    (hp2 : ∀ i j, vertexHalfEdgeUse p a a' (i, j) 2 = HC i (j - o))
    (hp1 : ∀ i j, vertexHalfEdgeUse p a a' (i, j) 1 = VC i j)
    -- 頂点 `(i, j)` の上・右の半辺の使用回数は、二本目の台の縦辺 `(i - o, j)`・横辺 `(i, j)` の係数。
    (hq3 : ∀ i j, vertexHalfEdgeUse q b b' (i, j) 3 = VD (i - o) j)
    (hq0 : ∀ i j, vertexHalfEdgeUse q b b' (i, j) 0 = HD i j) :
    (∑ r, ∑ s, if p r = q s ∧ a' r = a r ∧ b' s = b s ∧
        halfEdgeAxis (a r) ≠ halfEdgeAxis (b s) then (1 : ZMod 2) else 0) =
      ∑ i : G, ∑ j : G, (HC i j * VD (i - o) (j + o) + VC i j * HD i j) := by
  calc (∑ r, ∑ s, if p r = q s ∧ a' r = a r ∧ b' s = b s ∧
        halfEdgeAxis (a r) ≠ halfEdgeAxis (b s) then (1 : ZMod 2) else 0)
      -- 式変形の一行目: 頂点ごとの局所項の和
      = ∑ v, (vertexHalfEdgeUse p a a' v 2 * vertexHalfEdgeUse q b b' v 3 +
          vertexHalfEdgeUse p a a' v 1 * vertexHalfEdgeUse q b b' v 0) :=
        mutualCrossing_parity p q a a' b b' hdisj
      -- 半辺の使用回数を台の係数で書く
    _ = ∑ v : G × G, (HC v.1 (v.2 - o) * VD (v.1 - o) v.2 + VC v.1 v.2 * HD v.1 v.2) := by
        refine sum_congr rfl fun v _ => ?_
        rcases v with ⟨i, j⟩
        rw [hp2, hq3, hp1, hq0]
      -- 座標の二重和に分けて `j` を付け替える
    _ = ∑ i : G, ∑ j : G, (HC i j * VD (i - o) (j + o) + VC i j * HD i j) :=
        vertexSum_eq_coefficientIntersection_necSuf o HC VC HD VD

end Ising2DLambda.NecSuf.KacWard
