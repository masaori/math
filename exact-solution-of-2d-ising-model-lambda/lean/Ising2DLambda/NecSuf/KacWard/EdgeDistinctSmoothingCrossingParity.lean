/-
「辺の重複がない閉歩道の平滑化で横断数の偶奇は交差形式に分かれる」
（`claim_edge_distinct_smoothing_crossing_parity`）の必要十分版。

具体版 `Ising2DLambda.KacWard.edge_distinct_smoothing_crossing_parity` と同じ手順:
- 第一段 `n_{v,0} = n_{v,1} = 1`: この主張の第一段の必要十分版
  `crossing_straightVisitCount_eq_one` を、通過の添字・終点・入る方向・出る方向へ適用する。
- `c(γ) + 1 = c_sm + n_{v,0} + n_{v,1}`: 仮定 `hupdate`（`claim_smoothing_crossing_number_update`）。
- `c(γ_A) + c(γ_B) + c_× = c_sm`: 仮定 `hpartition`（`claim_smoothing_split_crossing_partition`）。
- `c_× = c_mut(γ_A, γ_B)`: この主張の証明の段の必要十分版
  `splitMutualCrossingNumber_eq_closedWalkMutual_necSuf` を適用する。
- `c_mut(γ_A, γ_B) mod 2 = I_L(C_A, C_B)`: 仮定 `hintersection`
  （`claim_disjoint_walk_mutual_crossing_intersection`）。
- 自然数の加法の消去律で `c(γ) = c(γ_A) + c(γ_B) + 1 + c_×` とし、像を取って代入する。

格子・トーラス・辺の標識は取り去った。残した仮定と、その理由:
- 辺の型 `E`、接続 `Next`、終点 `target`、方向 `dir : E → ℤ/4ℤ`、直進の関係 `straight`。
  軸は方向から `straightVisitAxis` で読む。第一段が四方向の半辺を尽くすことに依るので、
  方向の値域 `ℤ/4ℤ` は外せない（`crossing_straightVisitCount_eq_one` の仮定の説明を見よ）。
- `hshared`: 同じ頂点で同じ半辺を使う二通過は等しい。具体版で辺の標識が相異なることから従う
  性質で、第一段がこれだけを使う。外すと横断の頂点の直進通過数が二以上になり得る。
- `hk`・`hl`・`hsk`・`hsl`・`hv`・`haxis`: 添字 `k, l` が横断すること（同じ頂点で、ともに直進し、
  出る方向が入る方向に等しく、軸が異なる）。主張の前提である。
- `hexit`: 平滑化後の各出辺が接続であること。`c_× = c_mut` の段が使う（具体版では非後退の後続）。
- `k < l`: 二本の位置の写像の単射性と像に使う。
- 値の側 `R` は自然数からの像が加法を保つこと（`AddMonoidWithOne`）だけを使う。
  標数二も加法の可換性も使わない（消去は ℕ の中で済ませ、像は一度だけ取る）。
-/
import Ising2DLambda.NecSuf.KacWard.EdgeDistinctCrossingStraightVisits
import Ising2DLambda.NecSuf.KacWard.SmoothingSplitMutualCrossing

namespace Ising2DLambda.NecSuf.KacWard

open Finset

/-- 横断の頂点で軸 `a` を直進する通過の個数（具体版の `n_{v,a}(γ)`）。 -/
noncomputable def crossingVertexAxisStraightCount {E V : Type*} {m : ℕ} [DecidableEq V]
    (γ : Fin (m + 1) → E) (target : E → V) (dir : E → ZMod 4)
    (straight : E → E → Prop) [DecidableRel straight] (v : V) (a : ZMod 2) : ℕ :=
  (univ.filter fun r : Fin (m + 1) => target (γ r) = v ∧
    straight (γ r) (γ (cyclicSuccessor r)) ∧ straightVisitAxis (dir (γ r)) = a).card

open Classical in
/-- 横断数の像は、二本の横断数と一の和の像に交差数を足したものになる。 -/
theorem edge_distinct_smoothing_crossing_parity_necSuf {E V R : Type*} [DecidableEq V]
    [AddMonoidWithOne R] {m : ℕ}
    (Next : E → E → Prop) (γ : Fin (m + 1) → E) (target : E → V) (dir : E → ZMod 4)
    (straight : E → E → Prop) [DecidableRel straight]
    (hshared : ∀ r p d, target (γ r) = target (γ p) →
      passUsesHalfEdge (dir (γ r)) (dir (γ (cyclicSuccessor r))) d →
      passUsesHalfEdge (dir (γ p)) (dir (γ (cyclicSuccessor p))) d → r = p)
    {k l : Fin (m + 1)} (hv : target (γ k) = target (γ l))
    (hk : dir (γ (cyclicSuccessor k)) = dir (γ k)) (hl : dir (γ (cyclicSuccessor l)) = dir (γ l))
    (hsk : straight (γ k) (γ (cyclicSuccessor k))) (hsl : straight (γ l) (γ (cyclicSuccessor l)))
    (haxis : straightVisitAxis (dir (γ k)) ≠ straightVisitAxis (dir (γ l)))
    (hexit : ∀ r, Next (γ r) (smoothedSuccessorEdge γ k l r)) (hkl : k < l)
    (crossing smoothed crossingA crossingB : ℕ) (intersection : R)
    (hupdate : crossing + 1 = smoothed
      + crossingVertexAxisStraightCount γ target dir straight (target (γ k)) 0
      + crossingVertexAxisStraightCount γ target dir straight (target (γ k)) 1)
    (hpartition : crossingA + crossingB
      + splitMutualCrossingNumber γ target straight (fun e => straightVisitAxis (dir e)) k l
      = smoothed)
    (hintersection : (closedWalkMutualCrossingNumber
        (straightCrossing Next target straight fun e => straightVisitAxis (dir e))
        (cyclicSegment γ (k.val + 1) (l.val - k.val - 1))
        (cyclicSegment γ (l.val + 1) (m - l.val + k.val)) : R) = intersection) :
    (crossing : R) = ((crossingA + crossingB + 1 : ℕ) : R) + intersection := by
  -- 第一段: n_{v,0} = n_{v,1} = 1
  have hn : ∀ a : ZMod 2,
      crossingVertexAxisStraightCount γ target dir straight (target (γ k)) a = 1 := fun a =>
    crossing_straightVisitCount_eq_one (fun r => target (γ r)) (fun r => dir (γ r))
      (fun r => dir (γ (cyclicSuccessor r))) (fun r => straight (γ r) (γ (cyclicSuccessor r)))
      hshared k l hv hk hl hsk hsl haxis a
  -- c_× = c_mut(γ_A, γ_B)
  have hmutual := (splitMutualCrossingNumber_eq_closedWalkMutual_necSuf Next γ target straight
    (fun e => straightVisitAxis (dir e)) hexit hkl).symm
  rw [hn 0, hn 1] at hupdate
  -- 自然数の加法の消去律: c(γ) = c(γ_A) + c(γ_B) + 1 + c_×
  have hcancel : crossing = crossingA + crossingB + 1
      + splitMutualCrossingNumber γ target straight (fun e => straightVisitAxis (dir e)) k l := by
    omega
  -- 像を取って代入する
  rw [hcancel, Nat.cast_add, hmutual, hintersection]

end Ising2DLambda.NecSuf.KacWard
