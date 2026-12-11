/-
「接触点分割の回転位相は交差形式で更新される」（`claim_crossing_free_contact_split_phase`）の必要十分版。

具体版と同じ手順で証明する。
- `contact_halfEdge_directions_ne_necSuf`: 本文第一段「接触頂点 `v` で使う四半辺は全て相異なる」。
  一つの通過の二半辺の相異と、`k, l` の通過が半辺を共有しないことから、方向番号の六つの不等式を得る。
- `contact_not_straight_straight_necSuf`: 「元に横断が無いので、二通過がともに直進して軸が異なることはない」。
- `axis_ne_iff_adjacent`・`contact_local_pattern_necSuf`・`contact_local_table_necSuf`: 本文第二段の表
  （四半辺の相異の下での有限な場合分けと、各行の回転差）。
- `contact_split_mutual_crossing_eq_index_necSuf`: 「二本の混合横断」を、`γ_A` の位置と `γ_B` の位置の対から
  元の添字の対へ移して数え直す段。
- `contact_split_index_mutual_crossing_eq_indicator_necSuf`: 「分割は選んだ二接続以外の通過を変えない。
  他の頂点では横断が生じず、選んだ頂点で横断が生じる場合も二本の間だけ」「二本の混合横断は表の最後の値だけ」。
- `contact_phase_sign_necSuf`: 回転差と混合横断の値から位相の等式を得る最後の式鎖。
- `crossing_free_contact_split_phase_necSuf`: 以上を本文の順に合わせる。

格子・トーラス・辺の標識・閉歩道は取り去った。残した構造と、その理由:
- 方向を `ZMod 4` に置き、入る辺 `x` の通過は半辺 `dir x + 2` を、出る辺 `y` は半辺 `dir y` を使う。
  四半辺の相異（六つの不等式）が表の行を四つに絞るので外せない。
- 添字の集合 `ι` は有限で等号が決定可能、混合横断の数え上げの位置の集合 `PA`・`PB` は有限
  （有限集合の濃度で数えるため）。
- 辺 `e : ι → E`、巡回後続 `σ`、交換後の出辺 `f` は、`f k = e (σ l)`、`f l = e (σ k)`、他の添字で
  `f r = e (σ r)` であることだけを使う。
- 接続の関係 `Next`（具体版では非後退の後続）は、元の接続と交換した二接続が `Next` に属すること、
  および `Next` に属する接続で「一歩の回転数が零 ⇔ 方向番号が変わらない」（`hstraight`）と
  「一歩の回転数は方向番号の差 `turn` で決まる」（`hτ`）ことにだけ使う。横断の条件は `Next` を含むので、
  元の横断の否定 `hzero` を交換しない通過へ当てる段で、元の接続の `Next` が要る。
- 一歩の回転数の差の関数 `turn` は `turn 0 = 0`（直進は回らない）と `turn 3 = −turn 1`（右折は左折の逆）
  だけを仮定する。`turn 1 = 1` は使わない（回転差は `±4 · turn 1`、位相は `z ^ (4 · turn 1)` を通してしか
  現れない）。`turn 0 = 0` を外すと横断する型の回転差 `2 · turn 0 − turn 1 − turn 3` が零にならず、
  `turn 3 = −turn 1` を外すと同じ型の回転差 `−(turn 1 + turn 3)` が零にならない。
- 軸は任意の型への写像 `ax` で、隣の方向とは異なり（`hax1`）、向かいの方向とは等しい（`hax2`）。
  元の横断・分割後の横断の条件はこの二つを通してだけ方向番号の差へ翻訳される。
- 位相の住処は零を除いて群をなすもの（`GroupWithZero`）で、`z ≠ 0`。積の可換性は使わない
  （同じ `z` の整数冪どうしが可換であることだけを使う）。`s := z ^ (4 · turn 1)` について `s * s = 1` を仮定する。
  これは回転差 `+4 · turn 1` の型で `s · z ^ (t + 4 · turn 1) = z ^ t` を得るのに要る（具体版では
  `s = ζ_8^4 = −1`）。回転差 `−4 · turn 1` の型では `s ≠ 0` だけで足りる。
- 本文が他の主張を引く段は仮定で受ける: 接触頂点の通過が `k, l` だけであること `hpasses`
  （`claim_crossing_free_contact_split_children`）、`k, l` の通過が半辺を共有しないこと `hshare` と一つの通過の
  二半辺の相異 `hown`（同じ主張の証明の第一・第二）、`k, l` の区間の帰属 `hlA`・`hkB`
  （`def_smoothing_index_blocks`）、和の等式 `hsum`（`claim_contact_split_turning_update`）、混合横断数の偶奇
  `hI`（`claim_disjoint_walk_mutual_crossing_intersection`）、二本の位置と添字の対応
  （`claim_edge_simple_contact_split`）。
-/
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Group.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Ring

namespace Ising2DLambda.NecSuf.KacWard

/-- 隣の方向と軸が異なり、向かいの方向と軸が等しいなら、軸が異なることは方向番号の差が `1` か `3`
であることと同値である。 -/
theorem axis_ne_iff_adjacent {B : Type*} (ax : ZMod 4 → B)
    (hax1 : ∀ d, ax (d + 1) ≠ ax d) (hax2 : ∀ d, ax (d + 2) = ax d) (a b : ZMod 4) :
    ax b ≠ ax a ↔ (b = a + 1 ∨ b = a + 3) := by
  have hcases : ∀ a b : ZMod 4, b = a ∨ b = a + 1 ∨ b = a + 2 ∨ b = a + 3 := by decide
  have h0 : ∀ a : ZMod 4, ¬ (a = a + 1 ∨ a = a + 3) := by decide
  have h2 : ∀ a : ZMod 4, ¬ (a + 2 = a + 1 ∨ a + 2 = a + 3) := by decide
  rcases hcases a b with rfl | rfl | rfl | rfl
  · exact ⟨fun h => (h rfl).elim, fun h => (h0 b h).elim⟩
  · exact ⟨fun _ => Or.inl rfl, fun _ => hax1 a⟩
  · exact ⟨fun h => (h (hax2 a)).elim, fun h => (h2 a h).elim⟩
  · refine ⟨fun _ => Or.inr rfl, fun _ => ?_⟩
    have h3 : a + 3 = (a + 1) + 2 := by ring
    rw [h3, hax2]
    exact hax1 a

/-- 接触頂点の型: 四半辺が相異なり、元の二通過がともに直進して隣り合うことはないとき、方向番号の差は
三つの型のどれかである。 -/
theorem contact_local_pattern_necSuf : ∀ a b a' b' : ZMod 4,
    a + 2 ≠ a' → b + 2 ≠ b' → a + 2 ≠ b + 2 → a + 2 ≠ b' → a' ≠ b + 2 → a' ≠ b' →
    ¬ (a' = a ∧ b' = b ∧ (b = a + 1 ∨ b = a + 3)) →
    (b' - a = 0 ∧ a' - b = 0 ∧ ((a' - a = 1 ∧ b' - b = 3) ∨ (a' - a = 3 ∧ b' - b = 1)) ∧
        (a' = b ∧ b' = a ∧ (b = a + 1 ∨ b = a + 3))) ∨
      (b' - a = 3 ∧ a' - b = 3 ∧ a' - a = 1 ∧ b' - b = 1 ∧
        ¬ (a' = b ∧ b' = a ∧ (b = a + 1 ∨ b = a + 3))) ∨
      (b' - a = 1 ∧ a' - b = 1 ∧ a' - a = 3 ∧ b' - b = 3 ∧
        ¬ (a' = b ∧ b' = a ∧ (b = a + 1 ∨ b = a + 3))) := by
  decide

/-- 本文の表: 回転差 `D` は、分割後の二通過が横断するなら零、横断しないなら `±4 · turn 1`。 -/
theorem contact_local_table_necSuf (turn : ZMod 4 → ℤ) (h0 : turn 0 = 0) (h3 : turn 3 = -turn 1)
    {B : Type*} (ax : ZMod 4 → B) (hax1 : ∀ d, ax (d + 1) ≠ ax d) (hax2 : ∀ d, ax (d + 2) = ax d)
    (a b a' b' : ZMod 4)
    (d1 : a + 2 ≠ a') (d2 : b + 2 ≠ b') (d3 : a + 2 ≠ b + 2) (d4 : a + 2 ≠ b') (d5 : a' ≠ b + 2)
    (d6 : a' ≠ b') (hnc : ¬ (a' = a ∧ b' = b ∧ ax a ≠ ax b)) :
    ((turn (b' - a) + turn (a' - b)) - (turn (a' - a) + turn (b' - b)) = 0 ∧
        (a' = b ∧ b' = a ∧ ax b ≠ ax a)) ∨
      ((turn (b' - a) + turn (a' - b)) - (turn (a' - a) + turn (b' - b)) = 4 * turn 1 ∧
        ¬ (a' = b ∧ b' = a ∧ ax b ≠ ax a)) ∨
      ((turn (b' - a) + turn (a' - b)) - (turn (a' - a) + turn (b' - b)) = -(4 * turn 1) ∧
        ¬ (a' = b ∧ b' = a ∧ ax b ≠ ax a)) := by
  have hiff := axis_ne_iff_adjacent ax hax1 hax2 a b
  rw [ne_comm, hiff] at hnc
  rw [hiff]
  rcases contact_local_pattern_necSuf a b a' b' d1 d2 d3 d4 d5 d6 hnc with
    ⟨e1, e2, e34 | e34, hP⟩ | ⟨e1, e2, e3, e4, hP⟩ | ⟨e1, e2, e3, e4, hP⟩
  · left
    rw [e1, e2, e34.1, e34.2, h0, h3]
    exact ⟨by ring, hP⟩
  · left
    rw [e1, e2, e34.1, e34.2, h0, h3]
    exact ⟨by ring, hP⟩
  · right; right
    rw [e1, e2, e3, e4, h3]
    exact ⟨by ring, hP⟩
  · right; left
    rw [e1, e2, e3, e4, h3]
    exact ⟨by ring, hP⟩

/-- 回転差 `D` と分割後の混合横断の値 `c` から、`z ^ t = s ^ (1 + c) · z ^ (t_A + t_B)`。 -/
theorem contact_phase_sign_necSuf {G : Type*} [GroupWithZero G] {z s : G} (hz : z ≠ 0) (u : ℤ)
    (hs : z ^ (4 * u) = s) (hss : s * s = 1) (t tA tB D : ℤ) (c : ℕ)
    (hsum : tA + tB - t = D)
    (hcase : (D = 0 ∧ c = 1) ∨ (D = 4 * u ∧ c = 0) ∨ (D = -(4 * u) ∧ c = 0)) :
    z ^ t = s ^ (1 + (c : ZMod 2)).val * z ^ (tA + tB) := by
  -- 同じ `z` の整数冪どうしは可換である。
  have hcomm : s * z ^ t = z ^ t * s := by
    rw [← hs, ← zpow_add₀ hz, ← zpow_add₀ hz, add_comm]
  rcases hcase with ⟨hD, hc⟩ | ⟨hD, hc⟩ | ⟨hD, hc⟩
  · subst hc
    have h11 : ((1 : ZMod 2) + ((1 : ℕ) : ZMod 2)).val = 0 := by decide
    rw [h11, pow_zero, one_mul, show tA + tB = t by omega]
  · subst hc
    have h10 : ((1 : ZMod 2) + ((0 : ℕ) : ZMod 2)).val = 1 := by decide
    rw [h10, pow_one, show tA + tB = t + 4 * u by omega, zpow_add₀ hz, hs, ← mul_assoc, hcomm,
      mul_assoc, hss, mul_one]
  · subst hc
    have h10 : ((1 : ZMod 2) + ((0 : ℕ) : ZMod 2)).val = 1 := by decide
    have hs0 : s ≠ 0 := by
      rw [← hs]
      exact zpow_ne_zero _ hz
    rw [h10, pow_one, show tA + tB = t + -(4 * u) by omega, zpow_add₀ hz, zpow_neg, hs,
      ← mul_assoc, hcomm, mul_assoc, mul_inv_cancel₀ hs0, mul_one]


section Crossing

variable {ι E V B : Type*}

/-- 共通頂点での二つの直進通過の横断のうち、接続の条件を除いた部分（頂点の一致・二つの直進・軸の相異）。 -/
def passCrossingCore (tgt : E → V) (τ : E → E → ℤ) (dir : E → ZMod 4) (ax : ZMod 4 → B)
    (x y x' y' : E) : Prop :=
  tgt x = tgt x' ∧ τ x y = 0 ∧ τ x' y' = 0 ∧ ax (dir x) ≠ ax (dir x')

/-- 共通頂点での二つの直進通過の横断（`def_index_pair_crossing` の条件）。 -/
def passTransverseCrossing (Next : E → E → Prop) (tgt : E → V) (τ : E → E → ℤ)
    (dir : E → ZMod 4) (ax : ZMod 4 → B) (x y x' y' : E) : Prop :=
  Next x y ∧ Next x' y' ∧ passCrossingCore tgt τ dir ax x y x' y'

/-- 本文第一段: `k, l` の通過の四半辺は相異なる（方向番号の六つの不等式）。 -/
theorem contact_halfEdge_directions_ne_necSuf (e : ι → E) (σ : ι → ι) (dir : E → ZMod 4)
    {k l : ι} (hown : ∀ r, dir (e r) + 2 ≠ dir (e (σ r)))
    (hshare : ∀ d : ZMod 4, (dir (e k) + 2 = d ∨ dir (e (σ k)) = d) →
      (dir (e l) + 2 = d ∨ dir (e (σ l)) = d) → False) :
    dir (e k) + 2 ≠ dir (e (σ k)) ∧ dir (e l) + 2 ≠ dir (e (σ l)) ∧
      dir (e k) + 2 ≠ dir (e l) + 2 ∧ dir (e k) + 2 ≠ dir (e (σ l)) ∧
      dir (e (σ k)) ≠ dir (e l) + 2 ∧ dir (e (σ k)) ≠ dir (e (σ l)) :=
  ⟨hown k, hown l,
    fun h => hshare _ (Or.inl rfl) (Or.inl h.symm),
    fun h => hshare _ (Or.inl rfl) (Or.inr h.symm),
    fun h => hshare _ (Or.inr rfl) (Or.inl h.symm),
    fun h => hshare _ (Or.inr rfl) (Or.inr h.symm)⟩

/-- 元に横断が無いので、接触対の二通過がともに直進して軸が異なることはない。 -/
theorem contact_not_straight_straight_necSuf (Next : E → E → Prop) (tgt : E → V)
    (τ : E → E → ℤ) (dir : E → ZMod 4) (ax : ZMod 4 → B) (e : ι → E) (σ : ι → ι)
    {k l : ι} (hkl : k ≠ l) (hcontact : tgt (e k) = tgt (e l))
    (hvalid : ∀ r, Next (e r) (e (σ r)))
    (hstraight : ∀ x y, Next x y → (τ x y = 0 ↔ dir y = dir x))
    (hzero : ∀ r s, r ≠ s →
      ¬ passTransverseCrossing Next tgt τ dir ax (e r) (e (σ r)) (e s) (e (σ s))) :
    ¬ (dir (e (σ k)) = dir (e k) ∧ dir (e (σ l)) = dir (e l) ∧
      ax (dir (e k)) ≠ ax (dir (e l))) := by
  rintro ⟨hk, hl, hax⟩
  exact hzero k l hkl ⟨hvalid k, hvalid l, hcontact, (hstraight _ _ (hvalid k)).mpr hk,
    (hstraight _ _ (hvalid l)).mpr hl, hax⟩

/-- 交換した出辺も含め、分割後の出辺は常に `Next` に属する。 -/
theorem contact_exit_next_necSuf [DecidableEq ι] (Next : E → E → Prop) (e f : ι → E)
    (σ : ι → ι) {k l : ι}
    (hf_k : f k = e (σ l)) (hf_l : f l = e (σ k)) (hf_other : ∀ r, r ≠ k → r ≠ l → f r = e (σ r))
    (hvalid : ∀ r, Next (e r) (e (σ r)))
    (hswapK : Next (e k) (e (σ l))) (hswapL : Next (e l) (e (σ k))) (r : ι) :
    Next (e r) (f r) := by
  by_cases hrk : r = k
  · subst hrk
    rw [hf_k]
    exact hswapK
  · by_cases hrl : r = l
    · subst hrl
      rw [hf_l]
      exact hswapL
    · rw [hf_other r hrk hrl]
      exact hvalid r

open Classical in
/-- 二本の混合横断数は、`γ_A` の位置と `γ_B` の位置の対を元の添字の対へ送って数えたものに等しい。 -/
theorem contact_split_mutual_crossing_eq_index_necSuf {PA PB : Type*} [Fintype ι] [Fintype PA]
    [Fintype PB] (Next : E → E → Prop) (tgt : E → V) (τ : E → E → ℤ) (dir : E → ZMod 4)
    (ax : ZMod 4 → B) (e f : ι → E) (hnext : ∀ r, Next (e r) (f r)) (SA SB : Set ι)
    (wA : PA → E) (succA : PA → PA) (idxA : PA → ι) (hinjA : Function.Injective idxA)
    (hrangeA : ∀ r, r ∈ SA ↔ ∃ i, idxA i = r)
    (hwA : ∀ i, wA i = e (idxA i)) (hsuccA : ∀ i, wA (succA i) = f (idxA i))
    (wB : PB → E) (succB : PB → PB) (idxB : PB → ι) (hinjB : Function.Injective idxB)
    (hrangeB : ∀ r, r ∈ SB ↔ ∃ j, idxB j = r)
    (hwB : ∀ j, wB j = e (idxB j)) (hsuccB : ∀ j, wB (succB j) = f (idxB j)) :
    ((Finset.univ ×ˢ Finset.univ).filter fun q : PA × PB =>
        passTransverseCrossing Next tgt τ dir ax (wA q.1) (wA (succA q.1))
          (wB q.2) (wB (succB q.2))).card =
      ((Finset.univ ×ˢ Finset.univ).filter fun p : ι × ι =>
        p.1 ∈ SA ∧ p.2 ∈ SB ∧ passCrossingCore tgt τ dir ax (e p.1) (f p.1) (e p.2) (f p.2)).card := by
  apply Finset.card_bij (fun q _ => (idxA q.1, idxB q.2))
  · intro q hq
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and] at hq ⊢
    rw [hsuccA, hsuccB, hwA, hwB] at hq
    exact ⟨(hrangeA _).2 ⟨_, rfl⟩, (hrangeB _).2 ⟨_, rfl⟩, hq.2.2⟩
  · intro q _ q' _ h
    simp only [Prod.mk.injEq] at h
    exact Prod.ext (hinjA h.1) (hinjB h.2)
  · intro p hp
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and] at hp
    obtain ⟨hrA, hsB, hcore⟩ := hp
    obtain ⟨i, hi⟩ := (hrangeA p.1).1 hrA
    obtain ⟨j, hj⟩ := (hrangeB p.2).1 hsB
    refine ⟨(i, j), ?_, ?_⟩
    · simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and]
      rw [hsuccA, hsuccB, hwA, hwB, hi, hj]
      exact ⟨hnext _, hnext _, hcore⟩
    · simp only [hi, hj]

open Classical in
/-- 分割後の混合横断の数え上げは、`l`（`γ_A` 側、出辺 `e_{σ(k)}`）と `k`（`γ_B` 側、出辺 `e_{σ(l)}`）の
通過がともに直進して軸が異なるとき一、それ以外は零である。接触頂点の通過は `k, l` だけで、`k ∉ A`、
`l ∉ B`。他の頂点の通過は出辺が元と同じなので、そこでの横断は元の横断になり、`hzero` に反する。 -/
theorem contact_split_index_mutual_crossing_eq_indicator_necSuf [Fintype ι]
    (Next : E → E → Prop) (tgt : E → V) (τ : E → E → ℤ) (dir : E → ZMod 4) (ax : ZMod 4 → B)
    (e f : ι → E) (σ : ι → ι) {k l : ι} (hcontact : tgt (e k) = tgt (e l))
    (hf_k : f k = e (σ l)) (hf_l : f l = e (σ k)) (hf_other : ∀ r, r ≠ k → r ≠ l → f r = e (σ r))
    (hvalid : ∀ r, Next (e r) (e (σ r)))
    (hswapK : Next (e k) (e (σ l))) (hswapL : Next (e l) (e (σ k)))
    (hstraight : ∀ x y, Next x y → (τ x y = 0 ↔ dir y = dir x))
    (hpasses : ∀ r, tgt (e r) = tgt (e k) → r = k ∨ r = l)
    (hzero : ∀ r s, r ≠ s →
      ¬ passTransverseCrossing Next tgt τ dir ax (e r) (e (σ r)) (e s) (e (σ s)))
    (SA SB : Set ι) (hlA : l ∈ SA) (hkB : k ∈ SB) (hdisj : ∀ r, r ∈ SA → r ∉ SB) :
    ((Finset.univ ×ˢ Finset.univ).filter fun p : ι × ι =>
        p.1 ∈ SA ∧ p.2 ∈ SB ∧ passCrossingCore tgt τ dir ax (e p.1) (f p.1) (e p.2) (f p.2)).card =
      if dir (e (σ k)) = dir (e l) ∧ dir (e (σ l)) = dir (e k) ∧ ax (dir (e l)) ≠ ax (dir (e k))
      then 1 else 0 := by
  -- 数え上げの集合は `(l, k)` だけを含みうる。
  have hsub : ∀ p : ι × ι, (p.1 ∈ SA ∧ p.2 ∈ SB ∧
      passCrossingCore tgt τ dir ax (e p.1) (f p.1) (e p.2) (f p.2)) → p = (l, k) := by
    rintro ⟨r, s⟩ ⟨hrA, hsB, hv, h1, h2, hax⟩
    have hrs : r ≠ s := fun h => hdisj r hrA (by rw [h]; exact hsB)
    have hrk : r ≠ k := fun h => hdisj r hrA (by rw [h]; exact hkB)
    have hsl : s ≠ l := fun h => hdisj s (by rw [h]; exact hlA) hsB
    by_cases hrv : tgt (e r) = tgt (e k)
    · -- 接触頂点: `r = l`、`s = k`。
      rcases hpasses r hrv with h | h
      · exact (hrk h).elim
      · rcases hpasses s (hv.symm.trans hrv) with h' | h'
        · exact Prod.ext h h'
        · exact (hsl h').elim
    · -- 他の頂点: 出辺は元と同じで、元の横断になる。
      have hrl : r ≠ l := fun h => hrv (by rw [h, hcontact])
      have hsk : s ≠ k := fun h => hrv (by rw [hv, h])
      exfalso
      apply hzero r s hrs
      rw [hf_other r hrk hrl] at h1
      rw [hf_other s hsk hsl] at h2
      exact ⟨hvalid r, hvalid s, hv, h1, h2, hax⟩
  -- `(l, k)` が数えられるのは、表の最後の値が一の型のときである。
  have hlk_iff : (l ∈ SA ∧ k ∈ SB ∧ passCrossingCore tgt τ dir ax (e l) (f l) (e k) (f k)) ↔
      (dir (e (σ k)) = dir (e l) ∧ dir (e (σ l)) = dir (e k) ∧ ax (dir (e l)) ≠ ax (dir (e k))) := by
    unfold passCrossingCore
    rw [hf_k, hf_l, hstraight _ _ hswapL, hstraight _ _ hswapK]
    exact ⟨fun h => ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩,
      fun h => ⟨hlA, hkB, hcontact.symm, h.1, h.2.1, h.2.2⟩⟩
  split_ifs with hP
  · rw [Finset.card_eq_one]
    refine ⟨(l, k), ?_⟩
    ext p
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and,
      Finset.mem_singleton]
    constructor
    · exact hsub p
    · rintro rfl
      exact hlk_iff.mpr hP
  · rw [Finset.card_eq_zero]
    apply Finset.eq_empty_of_forall_notMem
    intro p hp
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and] at hp
    have hpl := hsub p hp
    subst hpl
    exact hP (hlk_iff.mp hp)

end Crossing

open Classical in
/-- 合成: `z ^ t = s ^ (1 + I) · z ^ (t_A + t_B)`。四半辺の相異、元の二通過の型、表、和の等式、
混合横断数の数え直しと指示値、その偶奇 `I` を本文の順に合わせる。 -/
theorem crossing_free_contact_split_phase_necSuf {G : Type*} [GroupWithZero G] {z s : G}
    (hz : z ≠ 0) (turn : ZMod 4 → ℤ) (h0 : turn 0 = 0) (h3 : turn 3 = -turn 1)
    (hs : z ^ (4 * turn 1) = s) (hss : s * s = 1)
    {B : Type*} (ax : ZMod 4 → B) (hax1 : ∀ d, ax (d + 1) ≠ ax d) (hax2 : ∀ d, ax (d + 2) = ax d)
    {ι E V PA PB : Type*} [Fintype ι] [DecidableEq ι] [Fintype PA] [Fintype PB]
    (Next : E → E → Prop) (tgt : E → V) (τ : E → E → ℤ) (dir : E → ZMod 4)
    (e f : ι → E) (σ : ι → ι) {k l : ι} (hkl : k ≠ l) (hcontact : tgt (e k) = tgt (e l))
    (hf_k : f k = e (σ l)) (hf_l : f l = e (σ k)) (hf_other : ∀ r, r ≠ k → r ≠ l → f r = e (σ r))
    (hvalid : ∀ r, Next (e r) (e (σ r)))
    (hswapK : Next (e k) (e (σ l))) (hswapL : Next (e l) (e (σ k)))
    (hstraight : ∀ x y, Next x y → (τ x y = 0 ↔ dir y = dir x))
    (hτ : ∀ x y, Next x y → τ x y = turn (dir y - dir x))
    (hown : ∀ r, dir (e r) + 2 ≠ dir (e (σ r)))
    (hshare : ∀ d : ZMod 4, (dir (e k) + 2 = d ∨ dir (e (σ k)) = d) →
      (dir (e l) + 2 = d ∨ dir (e (σ l)) = d) → False)
    (hpasses : ∀ r, tgt (e r) = tgt (e k) → r = k ∨ r = l)
    (hzero : ∀ r s, r ≠ s →
      ¬ passTransverseCrossing Next tgt τ dir ax (e r) (e (σ r)) (e s) (e (σ s)))
    (SA SB : Set ι) (hlA : l ∈ SA) (hkB : k ∈ SB) (hdisj : ∀ r, r ∈ SA → r ∉ SB)
    (wA : PA → E) (succA : PA → PA) (idxA : PA → ι) (hinjA : Function.Injective idxA)
    (hrangeA : ∀ r, r ∈ SA ↔ ∃ i, idxA i = r)
    (hwA : ∀ i, wA i = e (idxA i)) (hsuccA : ∀ i, wA (succA i) = f (idxA i))
    (wB : PB → E) (succB : PB → PB) (idxB : PB → ι) (hinjB : Function.Injective idxB)
    (hrangeB : ∀ r, r ∈ SB ↔ ∃ j, idxB j = r)
    (hwB : ∀ j, wB j = e (idxB j)) (hsuccB : ∀ j, wB (succB j) = f (idxB j))
    (t tA tB : ℤ)
    (hsum : tA + tB - t = (τ (e k) (e (σ l)) + τ (e l) (e (σ k)))
      - (τ (e k) (e (σ k)) + τ (e l) (e (σ l))))
    (I : ZMod 2)
    (hI : ((((Finset.univ ×ˢ Finset.univ).filter fun q : PA × PB =>
        passTransverseCrossing Next tgt τ dir ax (wA q.1) (wA (succA q.1))
          (wB q.2) (wB (succB q.2))).card : ℕ) : ZMod 2) = I) :
    z ^ t = s ^ (1 + I).val * z ^ (tA + tB) := by
  -- 第一段: 四半辺の相異と、元の二通過の型。
  obtain ⟨d1, d2, d3, d4, d5, d6⟩ := contact_halfEdge_directions_ne_necSuf e σ dir hown hshare
  have hnc := contact_not_straight_straight_necSuf Next tgt τ dir ax e σ hkl hcontact hvalid
    hstraight hzero
  -- 二本の混合横断は表の最後の値だけ。
  rw [contact_split_mutual_crossing_eq_index_necSuf Next tgt τ dir ax e f
      (contact_exit_next_necSuf Next e f σ hf_k hf_l hf_other hvalid hswapK hswapL) SA SB
      wA succA idxA hinjA hrangeA hwA hsuccA wB succB idxB hinjB hrangeB hwB hsuccB,
    contact_split_index_mutual_crossing_eq_indicator_necSuf Next tgt τ dir ax e f σ hcontact
      hf_k hf_l hf_other hvalid hswapK hswapL hstraight hpasses hzero SA SB hlA hkB hdisj] at hI
  -- 各行の回転差は四つの `τ` を方向差で評価した値。
  rw [hτ _ _ hswapK, hτ _ _ hswapL, hτ _ _ (hvalid k), hτ _ _ (hvalid l)] at hsum
  rw [← hI]
  apply contact_phase_sign_necSuf hz (turn 1) hs hss t tA tB _ _ hsum
  rcases contact_local_table_necSuf turn h0 h3 ax hax1 hax2 _ _ _ _ d1 d2 d3 d4 d5 d6 hnc with
    ⟨hD, hP⟩ | ⟨hD, hP⟩ | ⟨hD, hP⟩
  · exact Or.inl ⟨hD, by rw [if_pos hP]⟩
  · exact Or.inr (Or.inl ⟨hD, by rw [if_neg hP]⟩)
  · exact Or.inr (Or.inr ⟨hD, by rw [if_neg hP]⟩)

end Ising2DLambda.NecSuf.KacWard
