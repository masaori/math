/-
「非零項の位相は補辺の二次符号と短い対の横断数に等しい」（`claim_tagged_matching_quadratic_crossing_weight`）の
必要十分版。具体版の四つのモジュール（TaggedCycleQuadraticSign・TaggedShortPairCrossingSplit・
TaggedCycleFamilyQuadraticSign・TaggedMatchingQuadraticCrossingWeight）が行う本文の段を、同じ順に次の一般の対象で行う。

* 向き付き辺の型 `V`（線型順序）と反転の対合 `rev`、無向辺の型 `E` と射影 `base`、頂点の型 `N`、方向番号の加法群 `G`、
  方向軸の型 `A`。正方格子・トーラスであることは使わない。
* 閉路の代表元の型 `ι`（線型順序）と有限集合 `s`、閉路 `i` の点列 `c i : ℕ → V` と半周期 `k i`。
  具体版の後続置換・最小周期・軌道の列挙そのものは使わず、本文の準備の段がそれらから読み取る結論だけを受ける。
* 係数は体 `K`（回転位相に `z⁻¹`、整数冪に `z ≠ 0` での指数法則が要る）、多項式側は可換環 `R` と環準同型 `C : K →+* R`。

受ける仮定は、本文の主張の前提、本文が別の主張として引く結論、本文が使う定義の性質だけである。どの仮定がどれに当たるかは
構造体の欄と定理の仮定のコメントに書く。主張自身の段（相異なる閉路の台が交わらないこと、`|P| = Σ_Y k_Y`、
切断線偶奇の和、短い対と通過の一対一対応と横断対の分割、回転位相の冪表示、二次符号の積の書き直し、最後の式鎖）は
ここで示す。
-/
import Ising2DLambda.NecSuf.KacWard.TaggedMatchingQuadraticCrossingWeightSteps

namespace Ising2DLambda.NecSuf.KacWard

open Finset
open scoped Classical

open QuadraticCrossingWeight

/-- 必要十分版: 非零項の位相は補辺の二次符号と短い対の横断数に等しい。
    `M = C(χ(h(P), v(P)) (−1)^{t(D,T)}) X^{|P|}`。本文の証明の段を同じ順に行う: 準備（閉路の点列と閉歩道）、
    台の非交和と `|P| = Σ_Y k_Y`・切断線偶奇の和、短い対と通過の一対一対応と横断対の分割、二次符号の積、最後の式鎖。 -/
theorem tagged_matching_quadratic_crossing_weight_necSuf
    {V ι E N G A K R : Type*} [LinearOrder V] [LinearOrder ι] [AddCommGroup G] [DecidableEq G]
    [Field K] [CommRing R]
    (C : ShortPairCycles V ι) (Γ : PassageGeometry C.rev N G A) (S : CycleSupport C.toCyclePoints E)
    (T : StepTurningData Γ.succ Γ.dir)
    (Cst : K →+* R) (X : R) (z : K) (hz : z ≠ 0) (ε : V → K)
    -- ねじれ符号は零でない（`def_twist_sign` の値は ±1）。閉路ごとの因子の添字のずらしに要る。
    (hε : ∀ x, ε x ≠ 0)
    -- `claim_projected_edge_cycle_nonbacktracking`: 各閉路の閉歩道の隣接二辺は後続辺。
    (hsucc : ∀ i ∈ C.s, ∀ r < C.k i, Γ.succ (C.walk i r) (C.walk i (r + 1)))
    (Q : ℕ → ℕ → K) (chH chV : E → ℕ) (I : ι → ι → ZMod 2) (M : R)
    -- `claim_edge_distinct_walk_quadratic_sign` を各閉路の閉歩道へ適用したもの。
    (hqs : ∀ i ∈ C.s,
      -(∏ r ∈ Finset.range (C.k i), ε (C.walk i r)) *
          z ^ (∑ r ∈ Finset.range (C.k i), T.τ (C.walk i r) (C.walk i (r + 1))) =
        Q ((∑ r ∈ Finset.range (C.k i), chH (S.base (C.walk i r))) % 2)
            ((∑ r ∈ Finset.range (C.k i), chV (S.base (C.walk i r))) % 2) *
          (-1 : K) ^ C.selfCross Γ i)
    -- `claim_walk_family_quadratic_sign_product`（閉路の閉歩道の任意の列について）。
    (hfamily : ∀ l : List ι, (∀ i ∈ l, i ∈ C.s) →
      Q ((l.map fun i => (∑ r ∈ Finset.range (C.k i), chH (S.base (C.walk i r))) % 2).sum % 2)
          ((l.map fun i => (∑ r ∈ Finset.range (C.k i), chV (S.base (C.walk i r))) % 2).sum % 2) =
        (-1 : K) ^ (pairSum I l).val *
          (l.map fun i => Q ((∑ r ∈ Finset.range (C.k i), chH (S.base (C.walk i r))) % 2)
            ((∑ r ∈ Finset.range (C.k i), chV (S.base (C.walk i r))) % 2)).prod)
    -- `claim_disjoint_walk_mutual_crossing_intersection`: 無向辺を共有しない二つの閉歩道の混合横断数の偶奇は交差数。
    (hmutual : ∀ i ∈ C.s, ∀ j ∈ C.s, (∀ r r', S.base (C.walk i r) ≠ S.base (C.walk j r')) →
      ((C.mutualCross Γ i j : ℕ) : ZMod 2) = I i j)
    -- `claim_tagged_matching_cycle_weight`: 非零項は閉路ごとの `−X^{k_Y} C(Φ_Y)` の積。
    (hterm : M = ((C.s.sort (· ≤ ·)).map fun i =>
      -(X ^ C.k i) * Cst (∏ r ∈ Finset.range (C.k i),
        ε (C.walk i (r + 1)) * rotationPhaseOf Γ.dir T.one z (C.walk i r) (C.walk i (r + 1)))).prod) :
    M = Cst (Q ((∑ e ∈ S.P, chH e) % 2) ((∑ e ∈ S.P, chV e) % 2) * (-1 : K) ^ C.crossingCount Γ) *
      X ^ S.P.card := by
  set h : ι → ℕ := fun i => (∑ r ∈ Finset.range (C.k i), chH (S.base (C.walk i r))) % 2 with hh
  set v : ι → ℕ := fun i => (∑ r ∈ Finset.range (C.k i), chV (S.base (C.walk i r))) % 2 with hv
  set F : ι → K := fun i => Q (h i) (v i) * (-1 : K) ^ C.selfCross Γ i with hF
  -- 台の非交和: |P| = Σ_Y k_Y と切断線偶奇の和
  have hcard := S.card_eq
  have hseam1 := S.seam_sum_mod chH
  have hseam2 := S.seam_sum_mod chV
  -- 短い対と通過の一対一対応と横断対の分割
  have hsplit := C.crossingCount_cycleSplit Γ
  -- 二次符号の積（二行目の根拠は相異なる閉路の台が交わらないこと）
  have hfam := cycleFamily_quadraticSign C.s Q h v (C.selfCross Γ) I (C.mutualCross Γ) hfamily
    (fun i hi j hj hij => hmutual i hi j hj (S.walk_edge_ne i j hi hj (ne_of_lt hij)))
  -- 各閉路の因子: −Φ_Y = χ(h(γ_Y), v(γ_Y)) (−1)^{c(γ_Y)}
  have hcycle : ∀ i ∈ C.s, -(∏ r ∈ Finset.range (C.k i),
      ε (C.walk i (r + 1)) * rotationPhaseOf Γ.dir T.one z (C.walk i r) (C.walk i (r + 1))) = F i := by
    intro i hi
    rw [cyclePhase_eq_turning T hz ε hε (C.walk i) (C.k i)
      (by have := C.walk_periodic i 0; rwa [Nat.zero_add] at this) (hsucc i hi), ← neg_mul]
    exact hqs i hi
  -- 列の積を閉路の集合にわたる積へ移す
  have hlist : ∀ (Φ : ι → R), ((C.s.sort (· ≤ ·)).map Φ).prod = ∏ i ∈ C.s, Φ i := by
    intro Φ
    rw [← List.prod_toFinset Φ (Finset.sort_nodup C.s (· ≤ ·)), Finset.sort_toFinset]
  -- 最後の式鎖の一行目（claim_tagged_matching_cycle_weight）
  rw [hterm, hlist]
  calc _
    _ = ∏ i ∈ C.s, X ^ C.k i * Cst (F i) := by
        -- 最後の式鎖の二行目から五行目（各閉路の因子。四行目は C の加法逆元の保存）
        refine Finset.prod_congr rfl fun i hi => ?_
        rw [← hcycle i hi, map_neg]
        ring
    _ = X ^ (∑ i ∈ C.s, C.k i) * Cst (∏ i ∈ C.s, F i) := by
        -- 最後の式鎖の六行目（C の積の保存と有限積の分配律。X の冪の積は指数の和の冪）
        rw [Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, map_prod]
    _ = X ^ S.P.card * Cst (Q ((∑ e ∈ S.P, chH e) % 2) ((∑ e ∈ S.P, chV e) % 2) *
          (-1 : K) ^ C.crossingCount Γ) := by
        -- 最後の式鎖の七行目（二次符号の積: hfam、横断対の分割 hsplit、切断線偶奇の和）と八行目（|P| = Σ_Y k_Y）
        rw [hfam, ← hsplit, hseam1, hseam2, hcard]
    _ = _ := mul_comm _ _

end Ising2DLambda.NecSuf.KacWard
