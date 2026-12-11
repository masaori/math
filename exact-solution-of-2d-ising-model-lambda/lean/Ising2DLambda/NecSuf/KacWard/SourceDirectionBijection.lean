/-
「始点と方向は向き付き辺を一意に定める」の必要十分版。

格子の辺の番号から切り離し、本文の段をそのまま運ぶ。座標の有限可換環 `R`、辺の集合 `Ed`、
始点側の座標と向き（横か縦か）から辺を作る写像 `edgeOf`、辺の両端点 `b0`・`b1`、横辺であるという述語を置く。
両端点が `(i, j)` と `(i, j+1)`（横）・`(i+1, j)`（縦）であること（辺の行分割の五つ目の主張）と、
辺の個数が `2 |R|^2` であること（格子の定義）は、引用する結論として受け取る。
始点は向きが `false` なら `b0`、`true` なら `b1`、方向番号は横辺で `0`・`2`、縦辺で `1`・`3` である。
-/
import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

/-- 始点と方向番号の組への写像は全単射である。本文の表の四つの辺で全射を示し、
両辺の個数が `4 |R|^2` で等しいことから全単射を得る。 -/
theorem sourceDirection_bijective_necSuf {R Ed : Type*} [CommRing R] [Fintype R] [Fintype Ed]
    (edgeOf : Bool → R → R → Ed) (b0 b1 : Ed → R × R)
    (horizontal : Ed → Prop) [DecidablePred horizontal]
    (hb0 : ∀ s i j, b0 (edgeOf s i j) = (i, j))
    (hb1h : ∀ i j, b1 (edgeOf false i j) = (i, j + 1))
    (hb1v : ∀ i j, b1 (edgeOf true i j) = (i + 1, j))
    (hh : ∀ i j, horizontal (edgeOf false i j))
    (hv : ∀ i j, ¬ horizontal (edgeOf true i j))
    (hcard : Fintype.card Ed = 2 * Fintype.card R ^ 2) :
    Function.Bijective (fun x : Ed × Bool =>
      ((if x.2 then b1 x.1 else b0 x.1),
        (if horizontal x.1 then (if x.2 then 2 else 0) else (if x.2 then 3 else 1) : ZMod 4))) := by
  -- 本文の表: 方向 0・1 は始点の横辺・縦辺、方向 2・3 は `(i, j-1)` の横辺・`(i-1, j)` の縦辺の終点側。
  have hsurj : Function.Surjective (fun x : Ed × Bool =>
      ((if x.2 then b1 x.1 else b0 x.1),
        (if horizontal x.1 then (if x.2 then 2 else 0) else (if x.2 then 3 else 1) : ZMod 4))) := by
    rintro ⟨⟨i, j⟩, d⟩
    fin_cases d
    · exact ⟨(edgeOf false i j, false), by simp [hb0, hh]; rfl⟩
    · exact ⟨(edgeOf true i j, false), by simp [hb0, hv]; rfl⟩
    · exact ⟨(edgeOf false i (j - 1), true), by simp [hb1h, hh]; rfl⟩
    · exact ⟨(edgeOf true (i - 1) j, true), by simp [hb1v, hv]; rfl⟩
  -- 本文の濃度の式鎖: `|E⃗| = 4 |R|^2 = |V × ℤ/4ℤ|`。
  have hcardEq : Fintype.card (Ed × Bool) = Fintype.card ((R × R) × ZMod 4) := by
    rw [Fintype.card_prod, Fintype.card_bool, hcard, Fintype.card_prod, Fintype.card_prod,
      ZMod.card]
    ring
  exact (Fintype.bijective_iff_surjective_and_card _).mpr ⟨hsurj, hcardEq⟩

end Ising2DLambda.NecSuf.KacWard
