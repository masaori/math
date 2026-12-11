/-
「非零項の位相は補辺の二次符号と短い対の横断数に等しい」（`claim_tagged_matching_quadratic_crossing_weight`）の必要十分版の
段を担う構造体と補題（通過の幾何、閉路の点列、台、短い対と閉路）。主張の組み立ては TaggedMatchingQuadraticCrossingWeight.lean が行う。
-/
import Ising2DLambda.NecSuf.KacWard.TaggedMatchingQuadraticCrossingWeightCycleSupportCard

namespace Ising2DLambda.NecSuf.KacWard.QuadraticCrossingWeight

open Finset
open scoped Classical


/-! ### 順序のない対の数え上げ（具体版 TaggedShortPairCrossingSplit の Counting と同じ） -/

/-- 対称な重みの、相異なる順序付き対にわたる和は、鍵の小さい側を先に置いた対にわたる和の二倍である。 -/
theorem sum_ne_pairs_eq_two_mul_key {κ β : Type*} [DecidableEq κ] [LinearOrder β]
    (s : Finset κ) (f : κ → β) (hf : Set.InjOn f s) (H : κ → κ → ℕ)
    (hH : ∀ a b, H a b = H b a) :
    ∑ p ∈ (s ×ˢ s).filter (fun p => p.1 ≠ p.2), H p.1 p.2 =
      2 * ∑ p ∈ (s ×ˢ s).filter (fun p => f p.1 < f p.2), H p.1 p.2 := by
  have hsplit : (s ×ˢ s).filter (fun p => p.1 ≠ p.2) =
      (s ×ˢ s).filter (fun p => f p.1 < f p.2) ∪ (s ×ˢ s).filter (fun p => f p.2 < f p.1) := by
    ext p
    simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_product]
    constructor
    · rintro ⟨⟨h1, h2⟩, hne⟩
      rcases lt_or_gt_of_ne (fun h => hne (hf h1 h2 h)) with h | h
      · exact Or.inl ⟨⟨h1, h2⟩, h⟩
      · exact Or.inr ⟨⟨h1, h2⟩, h⟩
    · rintro (⟨hm, h⟩ | ⟨hm, h⟩)
      · exact ⟨hm, fun he => (ne_of_lt h) (by rw [he])⟩
      · exact ⟨hm, fun he => (ne_of_lt h) (by rw [he])⟩
  have hdisj : Disjoint ((s ×ˢ s).filter (fun p => f p.1 < f p.2))
      ((s ×ˢ s).filter (fun p => f p.2 < f p.1)) := by
    rw [Finset.disjoint_left]
    intro p hp hq
    exact lt_asymm (Finset.mem_filter.mp hp).2 (Finset.mem_filter.mp hq).2
  have hswap : ∑ p ∈ (s ×ˢ s).filter (fun p => f p.2 < f p.1), H p.1 p.2 =
      ∑ p ∈ (s ×ˢ s).filter (fun p => f p.1 < f p.2), H p.1 p.2 := by
    refine Finset.sum_nbij' Prod.swap Prod.swap ?_ ?_ ?_ ?_ ?_
    · intro p hp
      simp only [Finset.mem_filter, Finset.mem_product, Prod.fst_swap,
        Prod.snd_swap] at hp ⊢
      exact ⟨⟨hp.1.2, hp.1.1⟩, hp.2⟩
    · intro p hp
      simp only [Finset.mem_filter, Finset.mem_product, Prod.fst_swap,
        Prod.snd_swap] at hp ⊢
      exact ⟨⟨hp.1.2, hp.1.1⟩, hp.2⟩
    · intro p _
      exact Prod.swap_swap p
    · intro p _
      exact Prod.swap_swap p
    · intro p _
      exact hH p.1 p.2
  rw [hsplit, Finset.sum_union hdisj, hswap, two_mul]

/-- 対称な関係について、相異なる順序付き対の個数は、鍵の小さい側を先に置いた対の個数の二倍である。 -/
theorem card_ne_pairs_eq_two_mul_key {κ β : Type*} [DecidableEq κ] [LinearOrder β]
    (s : Finset κ) (f : κ → β) (hf : Set.InjOn f s) (r : κ → κ → Prop)
    (hr : ∀ a b, r a b → r b a) :
    ((s ×ˢ s).filter (fun p => p.1 ≠ p.2 ∧ r p.1 p.2)).card =
      2 * ((s ×ˢ s).filter (fun p => f p.1 < f p.2 ∧ r p.1 p.2)).card := by
  have h := sum_ne_pairs_eq_two_mul_key s f hf (fun a b => if r a b then 1 else 0)
    (fun a b => by
      by_cases hab : r a b
      · rw [if_pos hab, if_pos (hr a b hab)]
      · have hba : ¬ r b a := fun h => hab (hr b a h)
        rw [if_neg hab, if_neg hba])
  simp only [Finset.sum_boole, Nat.cast_id, Finset.filter_filter] at h
  exact h

/-- 二点を昇順に並べた対（具体版の `ascendingPair` と同じ定義）。 -/
def ascending {J : Type*} [LinearOrder J] (p : J × J) : J × J :=
  if p.1 < p.2 then p else (p.2, p.1)

theorem ascending_eq_or_swap {J : Type*} [LinearOrder J] (p : J × J) :
    ascending p = p ∨ ascending p = p.swap := by
  unfold ascending
  split_ifs
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- 相異なる二点の昇順対は、二点の並べ方によらない。 -/
theorem ascending_swap_of_ne {J : Type*} [LinearOrder J] {x y : J} (hxy : x ≠ y) :
    ascending (y, x) = ascending (x, y) := by
  unfold ascending
  simp only
  split_ifs with h1 h2 h2
  · exact absurd (lt_asymm h1) (not_not.mpr h2)
  · rfl
  · rfl
  · exact absurd (lt_or_gt_of_ne hxy) (by
      rintro (h | h)
      · exact h2 h
      · exact h1 h)

/-- 周期 `p` の列の値は、添字を `p` で割った余りの値に等しい。 -/
theorem periodic_eq_mod {α : Type*} (w : ℕ → α) (p : ℕ) (hper : ∀ r, w (r + p) = w r) (r : ℕ) :
    w r = w (r % p) := by
  have key : ∀ q r, w (r + p * q) = w r := by
    intro q
    induction q with
    | zero => intro r; simp
    | succ q ih =>
      intro r
      rw [Nat.mul_succ, ← Nat.add_assoc, hper, ih]
  conv_lhs => rw [← Nat.mod_add_div r p]
  exact key _ _

/-! ### 通過の幾何（本文の「短い対の二点のどちらを先に書いても横断の条件は変わらない」の段） -/

/-- 通過の横断に要る向き付き辺の局所データ。各欄は本文の定義・別の主張の結論に当たる。 -/
structure PassageGeometry {V : Type*} (rev : V → V) (N G A : Type*) [AddCommGroup G] where
  src : V → N
  tgt : V → N
  /-- 反転の終点は元の始点（向き付き辺の反転の定義）。逆向きの通過も後続であることを示すのに要る。 -/
  tgt_rev : ∀ a, tgt (rev a) = src a
  dir : V → G
  two : G
  /-- `claim_reversal_direction_shift`: 反転は方向番号を二つ進める。 -/
  dir_rev : ∀ a, dir (rev a) = dir a + two
  /-- 方向番号の群で二つ進めることを二回行うと戻る（`ℤ/4ℤ` の `2 + 2 = 0`）。逆向きの通過の方向番号を読むのに要る。 -/
  two_add_two : two + two = 0
  ax : G → A
  /-- `def_direction_axis` の四つの値の表: 方向番号を二つずらしても軸は変わらない。 -/
  ax_add_two : ∀ d, ax (d + two) = ax d
  succ : V → V → Prop
  /-- `def_nonbacktracking_successors`: 終点から始まり、直ちに反転しない辺が後続辺である。 -/
  succ_iff : ∀ e f, succ e f ↔ tgt e = src f ∧ f ≠ rev e
  straight : V → V → Prop
  /-- `def_step_turning`: 後続辺への一歩が直進であることは、方向番号が変わらないことである。 -/
  straight_iff : ∀ e f, succ e f → (straight e f ↔ dir f = dir e)
  cross : V → V → V → V → Prop
  /-- `def_transverse_crossing`: 二つの通過が同じ頂点で、ともに直進し、方向軸が異なる。 -/
  cross_iff : ∀ e f e' f', cross e f e' f' ↔
    succ e f ∧ succ e' f' ∧ tgt e = tgt e' ∧ straight e f ∧ straight e' f' ∧ ax (dir e) ≠ ax (dir e')

namespace PassageGeometry

variable {V N G A : Type*} [AddCommGroup G] {rev : V → V} (Γ : PassageGeometry rev N G A)

/-- 本文の段: 短い対 `{x, y}` の通過を `(ι(x), y)` と `(ι(y), x)` のどちらに取っても横断するかは同じ（第一の通過の側）。
    直進なら `claim_reversal_direction_shift` により `dir(y) = dir(ι(x)) = dir(x) + 2`、従って `dir(x) = dir(ι(y))`。
    `claim_reversal_is_involution` と合わせて逆向きの通過 `ι(y) → x` も同じ頂点で直進し、方向軸も等しい。 -/
theorem cross_reverse_left (hrev : Function.Involutive rev) (x y e f : V)
    (h : Γ.cross (rev x) y e f) : Γ.cross (rev y) x e f := by
  obtain ⟨hy, hf, htgt, hst, hst', hax⟩ := (Γ.cross_iff _ _ _ _).mp h
  have hy' := (Γ.succ_iff _ _).mp hy
  have hyx : y ≠ x := by
    intro h
    exact hy'.2 (by rw [h, hrev x])
  have hdir : Γ.dir y = Γ.dir x + Γ.two := by
    rw [(Γ.straight_iff _ _ hy).mp hst, Γ.dir_rev]
  have hx : Γ.succ (rev y) x := by
    refine (Γ.succ_iff _ _).mpr ⟨?_, ?_⟩
    · rw [Γ.tgt_rev, ← hy'.1, Γ.tgt_rev]
    · rw [hrev]
      exact hyx.symm
  have hdx : Γ.dir x = Γ.dir (rev y) := by
    rw [Γ.dir_rev, hdir, add_assoc, Γ.two_add_two, add_zero]
  refine (Γ.cross_iff _ _ _ _).mpr ⟨hx, hf, ?_, ?_, hst', ?_⟩
  · rw [Γ.tgt_rev, ← hy'.1, htgt]
  · exact (Γ.straight_iff _ _ hx).mpr hdx
  · rw [← hdx, ← Γ.ax_add_two, ← Γ.dir_rev]
    exact hax

/-- 横断の関係は二つの通過について対称である（`claim_transverse_crossing_symmetric` の段: 頂点の一致は等号の対称性、
    二つの直進は順序の入れ替え、軸の相異は不等号の対称性）。 -/
theorem cross_symm {e f e' f' : V} (h : Γ.cross e f e' f') : Γ.cross e' f' e f := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := (Γ.cross_iff _ _ _ _).mp h
  exact (Γ.cross_iff _ _ _ _).mpr ⟨h2, h1, h3.symm, h5, h4, Ne.symm h6⟩

end PassageGeometry

/-! ### 閉路の点列（本文の準備の段の結論） -/

/-- 閉路の点列。各欄は本文の準備の段が別の主張から読み取る結論である。 -/
structure CyclePoints (V ι : Type*) where
  rev : V → V
  /-- `claim_reversal_is_involution`。 -/
  rev_involutive : Function.Involutive rev
  s : Finset ι
  k : ι → ℕ
  /-- 最小周期 `2k_Y` は正（`claim_finite_permutation_positive_return`・`claim_matching_pair_even_orbit`）。 -/
  k_pos : ∀ i, 0 < k i
  c : ι → ℕ → V
  /-- `c_Y(s + 2k_Y) = c_Y(s)`（`claim_finite_map_iterate_add` と最小周期）。 -/
  periodic : ∀ i j, c i (j + 2 * k i) = c i j
  /-- 相異なる閉路は点を共有せず、一周期の列挙は各点を一度ずつ並べる（`claim_matching_pair_component_basepoint`・
      `claim_finite_permutation_orbit_enumeration`）。 -/
  inj : ∀ i ∈ s, ∀ i' ∈ s, ∀ j j' : ℕ, j < 2 * k i → j' < 2 * k i' → c i j = c i' j' →
    i = i' ∧ j = j'
  /-- `c_Y(2r+2) = ι(c_Y(2r+1))`（`def_matching_pair_successor` の第二色の場合と `claim_reference_long_mate_reversal`）。 -/
  even_step : ∀ i ∈ s, ∀ r : ℕ, c i (2 * r + 2) = rev (c i (2 * r + 1))

namespace CyclePoints

variable {V ι : Type*} (C : CyclePoints V ι)

/-- 射影した閉歩道の第 `r` 辺 `e_{Y,r} = ι(c_Y(2r))`。 -/
def walk (i : ι) (r : ℕ) : V := C.rev (C.c i (2 * r))

/-- 本文の準備: `c_Y(2r) = ι(e_{Y,r})`（`claim_reversal_is_involution`）。 -/
theorem rev_walk (i : ι) (r : ℕ) : C.rev (C.walk i r) = C.c i (2 * r) :=
  C.rev_involutive _

/-- 本文の準備: `c_Y(2r+1) = ι(c_Y(2r+2)) = e_{Y,r+1}`。 -/
theorem walk_succ (i : ι) (hi : i ∈ C.s) (r : ℕ) : C.walk i (r + 1) = C.c i (2 * r + 1) := by
  unfold walk
  rw [show 2 * (r + 1) = 2 * r + 2 by ring, C.even_step i hi r, C.rev_involutive]

/-- 本文の準備: `e_{Y,r+k_Y} = e_{Y,r}`。 -/
theorem walk_periodic (i : ι) (r : ℕ) : C.walk i (r + C.k i) = C.walk i r := by
  unfold walk
  rw [show 2 * (r + C.k i) = 2 * r + 2 * C.k i by ring, C.periodic]

/-- 閉路の点は、添字を周期で割った余りで読める。 -/
theorem point_mod (i : ι) (j : ℕ) : C.c i j = C.c i (j % (2 * C.k i)) :=
  periodic_eq_mod (C.c i) _ (C.periodic i) j

/-- 相異なる閉路の点は相異なる。 -/
theorem point_ne_of_ne (i i' : ι) (hi : i ∈ C.s) (hi' : i' ∈ C.s) (hne : i ≠ i') (j j' : ℕ) :
    C.c i j ≠ C.c i' j' := by
  intro h
  rw [C.point_mod i j, C.point_mod i' j'] at h
  exact hne (C.inj i hi i' hi' _ _ (Nat.mod_lt _ (by have := C.k_pos i; omega))
    (Nat.mod_lt _ (by have := C.k_pos i'; omega)) h).1

/-- 射影した閉歩道の辺はその閉路の点である: `e_{Y,r} = e_{Y,r+k_Y} = c_Y(2(r + k_Y − 1) + 1)`。 -/
theorem walk_eq_point (i : ι) (hi : i ∈ C.s) (r : ℕ) :
    C.walk i r = C.c i (2 * (r + C.k i - 1) + 1) := by
  have hk := C.k_pos i
  rw [← C.walk_periodic i r]
  have h := C.walk_succ i hi (r + C.k i - 1)
  rw [show r + C.k i - 1 + 1 = r + C.k i by omega] at h
  exact h

/-- 閉路の添字の集合 `{(Y, r) : r < k_Y}`。 -/
def indices : Finset ((_ : ι) × ℕ) := C.s.sigma fun i => Finset.range (C.k i)

end CyclePoints

/-! ### 台の非交和・個数・切断線偶奇の和 -/

/-- 閉路の辺の台。各欄は本文の定義・別の主張の結論に当たる。 -/
structure CycleSupport {V ι : Type*} (C : CyclePoints V ι) (E : Type*) where
  base : V → E
  /-- 無向辺が等しい二つの向き付き辺は、等しいか反転である（向き付き辺は無向辺と向きの組であるという定義）。
      相異なる閉路の台が交わらないことを点の言葉へ移すのに要る。 -/
  base_eq : ∀ x y, base x = base y → x = y ∨ x = C.rev y
  /-- `claim_projected_cycle_distinct_edges`: 各閉路の閉歩道の無向辺は相異なる。 -/
  distinct : ∀ i ∈ C.s, ∀ r r', r < C.k i → r' < C.k i → base (C.walk i r) = base (C.walk i r') → r = r'
  P : Finset E
  /-- `claim_projected_cycle_support_union`: 補辺は閉路の閉歩道の無向辺の全体である（閉路を代表元で読んだ形）。 -/
  union : ∀ e, e ∈ P ↔ ∃ i ∈ C.s, ∃ r < C.k i, base (C.walk i r) = e

namespace CycleSupport

variable {V ι E : Type*} {C : CyclePoints V ι} (S : CycleSupport C E)

/-- 本文の段: 相異なる閉路の閉歩道は無向辺を共有しない。等しければ `e_{Y,r} = e_{Y',r'}` か `e_{Y,r} = ι(e_{Y',r'})` で、
    前者では `c_Y(2r) = c_{Y'}(2r')`、後者では `c_Y(2r) = e_{Y',r'} = c_{Y'}(2(r'+k_{Y'}) − 1)` となる。 -/
theorem walk_edge_ne (i i' : ι) (hi : i ∈ C.s) (hi' : i' ∈ C.s) (hne : i ≠ i') (r r' : ℕ) :
    S.base (C.walk i r) ≠ S.base (C.walk i' r') := by
  intro h
  rcases S.base_eq _ _ h with heq | heq
  · have h2 := congrArg C.rev heq
    rw [C.rev_walk i r, C.rev_walk i' r'] at h2
    exact C.point_ne_of_ne i i' hi hi' hne _ _ h2
  · have h2 := congrArg C.rev heq
    rw [C.rev_involutive, C.rev_walk i r, C.walk_eq_point i' hi' r'] at h2
    exact C.point_ne_of_ne i i' hi hi' hne _ _ h2

/-- 添字 `(Y, r)` から第 `r` 辺の無向辺への写像は単射（各閉路の中は `claim_projected_cycle_distinct_edges`、
    相異なる閉路の間は上の段）。 -/
theorem base_injOn : Set.InjOn (fun a : (_ : ι) × ℕ => S.base (C.walk a.1 a.2)) C.indices := by
  rintro ⟨ia, ra⟩ ha ⟨ib, rb⟩ hb hab
  obtain ⟨hia, hra⟩ := Finset.mem_sigma.mp ha
  obtain ⟨hib, hrb⟩ := Finset.mem_sigma.mp hb
  by_cases hm : ia = ib
  · subst hm
    have hr := S.distinct ia hia ra rb (Finset.mem_range.mp hra) (Finset.mem_range.mp hrb) hab
    subst hr
    rfl
  · exact absurd hab (S.walk_edge_ne ia ib hia hib hm ra rb)

/-- `P = ⊔_Y P_Y`: 閉路の辺の無向辺の全体は補辺に等しい。 -/
theorem image_eq : C.indices.image (fun a => S.base (C.walk a.1 a.2)) = S.P := by
  ext e
  rw [S.union e, Finset.mem_image]
  constructor
  · rintro ⟨⟨i, r⟩, ha, rfl⟩
    obtain ⟨hi, hr⟩ := Finset.mem_sigma.mp ha
    exact ⟨i, hi, r, Finset.mem_range.mp hr, rfl⟩
  · rintro ⟨i, hi, r, hr, rfl⟩
    exact ⟨⟨i, r⟩, Finset.mem_sigma.mpr ⟨hi, Finset.mem_range.mpr hr⟩, rfl⟩

/-- 本文の `|P| = Σ_Y k_Y`: `|P_Y| = k_Y` と `P = ⊔_Y P_Y`。 -/
theorem card_eq : S.P.card = ∑ i ∈ C.s, C.k i :=
  cycle_support_card_necSuf C.s C.k (fun a => S.base (C.walk a.1 a.2)) S.P S.base_injOn S.image_eq

/-- 本文の切断線偶奇の和: 指示子 `ch` の和は台の非交和で加わる。 -/
theorem seam_sum_mod (ch : E → ℕ) :
    (∑ i ∈ C.s, (∑ r ∈ Finset.range (C.k i), ch (S.base (C.walk i r))) % 2) % 2 =
      (∑ e ∈ S.P, ch e) % 2 := by
  rw [← Finset.sum_nat_mod, ← S.image_eq, Finset.sum_image S.base_injOn, CyclePoints.indices,
    Finset.sum_sigma]

end CycleSupport

/-! ### 短い標識の対と通過の一対一対応、横断対の分割 -/

/-- 短い標識の対の集合 `T` と、閉路の点との関係。各欄は本文が別の主張から読む結論である。 -/
structure ShortPairCycles (V ι : Type*) [LinearOrder V] extends CyclePoints V ι where
  mate : V → V
  /-- `claim_perfect_matching_involution`: 相手写像は対合。 -/
  mate_involutive : Function.Involutive mate
  /-- `claim_perfect_matching_involution`: 相手は自分と異なる。 -/
  mate_ne : ∀ x, mate x ≠ x
  /-- `c_Y(2r+1) = m_D(c_Y(2r))`（`def_matching_pair_successor` の第一色の場合）。 -/
  odd_step : ∀ i ∈ s, ∀ r : ℕ, c i (2 * r + 1) = mate (c i (2 * r))
  t : Finset (V × V)
  /-- `T` の元は `E_D` の昇順対で、第二成分は第一成分の相手（`claim_perfect_matching_involution`）。 -/
  t_pairs : ∀ p ∈ t, p.1 < p.2 ∧ p.2 = mate p.1
  act : V → Prop
  /-- `claim_ascending_mate_pair_short_iff_active`。 -/
  act_iff : ∀ x, act x ↔ ascending (x, mate x) ∈ t
  /-- 閉路の点は活動点である（閉路は活動点の上の置換の軌道）。 -/
  point_act : ∀ i ∈ s, ∀ j, act (c i j)
  /-- 活動点はある閉路の一周期の列挙に現れる（`claim_matching_pair_component_basepoint`・
      `claim_matching_pair_reconstructed_orbit`・`claim_finite_permutation_orbit_enumeration`）。 -/
  cover : ∀ x, act x → ∃ i ∈ s, ∃ j < 2 * k i, c i j = x

namespace ShortPairCycles

variable {V ι : Type*} [LinearOrder V] (C : ShortPairCycles V ι)

/-- 閉路 `Y` の第 `r` 通過に対応する短い標識の対 `{ι(e_{Y,r}), e_{Y,r+1}}`（昇順）。 -/
def shortPair (a : (_ : ι) × ℕ) : V × V :=
  ascending (C.rev (C.walk a.1 a.2), C.walk a.1 (a.2 + 1))

/-- 本文の段: `c_Y(2r)` は活動点なので、`{c_Y(2r), c_Y(2r+1)}` を昇順に向けた対は `T` の元である
    （`claim_ascending_mate_pair_short_iff_active`）。 -/
theorem shortPair_mem (a : (_ : ι) × ℕ) (ha : a ∈ C.indices) : C.shortPair a ∈ C.t := by
  obtain ⟨hm, -⟩ := Finset.mem_sigma.mp ha
  unfold shortPair
  rw [C.rev_walk, C.walk_succ a.1 hm, C.odd_step a.1 hm]
  exact (C.act_iff _).mp (C.point_act a.1 hm _)

/-- 本文の段「この対応は単射である」。 -/
theorem shortPair_injOn : Set.InjOn C.shortPair C.indices := by
  intro a ha b hb hab
  obtain ⟨hma, hra⟩ := Finset.mem_sigma.mp ha
  obtain ⟨hmb, hrb⟩ := Finset.mem_sigma.mp hb
  have hra' := Finset.mem_range.mp hra
  have hrb' := Finset.mem_range.mp hrb
  unfold shortPair at hab
  rw [C.rev_walk, C.walk_succ a.1 hma, C.rev_walk, C.walk_succ b.1 hmb] at hab
  have hset : ({C.c a.1 (2 * a.2), C.c a.1 (2 * a.2 + 1)} : Set V) =
      {C.c b.1 (2 * b.2), C.c b.1 (2 * b.2 + 1)} := by
    have h := congrArg (fun p : V × V => ({p.1, p.2} : Set V)) hab
    -- 昇順に並べても二元集合は変わらない
    have hpair : ∀ p : V × V, ({(ascending p).1, (ascending p).2} : Set V) = {p.1, p.2} := by
      intro p
      rcases ascending_eq_or_swap p with hp | hp <;> rw [hp]
      exact Set.pair_comm _ _
    simpa only [hpair] using h
  -- 本文: c_Y(2r) は c_{Y'}(2r') か c_{Y'}(2r'+1) に等しい
  have hx : C.c a.1 (2 * a.2) ∈ ({C.c b.1 (2 * b.2), C.c b.1 (2 * b.2 + 1)} : Set V) := by
    rw [← hset]
    exact Or.inl rfl
  rcases hx with h | h
  · obtain ⟨hm, hr⟩ := C.inj a.1 hma b.1 hmb _ _ (by omega) (by omega) h
    rcases a with ⟨ma, ra⟩
    rcases b with ⟨mb, rb⟩
    simp only at hm hr
    subst hm
    have : ra = rb := by omega
    subst this
    rfl
  · obtain ⟨_, hr⟩ := C.inj a.1 hma b.1 hmb _ _ (by omega) (by omega) h
    omega

/-- 本文の段「この対応は全射でもある」: `T` の元 `(p_1, p_2)` は `p_2 = m_D(p_1)` で `p_1` は活動点。`p_1 = c_Y(j)`
    （`j < 2k_Y`）を取り、`j = 2q` なら像は `(Y, q)` のもの、`j = 2q+1` なら相手写像の対合性により `c_Y(2q) = p_2` で、
    像はやはり `(Y, q)` のもの。 -/
theorem shortPair_surj (p : V × V) (hp : p ∈ C.t) : ∃ a ∈ C.indices, C.shortPair a = p := by
  obtain ⟨hlt, hsnd⟩ := C.t_pairs p hp
  have hpeq : ascending (p.1, C.mate p.1) = p := by
    rw [← hsnd]
    unfold ascending
    simp [hlt]
  have hact : C.act p.1 := (C.act_iff p.1).mpr (by rw [hpeq]; exact hp)
  obtain ⟨m, hm, j, hjlt, hjval⟩ := C.cover p.1 hact
  rcases Nat.even_or_odd j with ⟨q, hq⟩ | ⟨q, hq⟩
  · refine ⟨⟨m, q⟩, Finset.mem_sigma.mpr ⟨hm, Finset.mem_range.mpr (show q < C.k m by omega)⟩, ?_⟩
    unfold shortPair
    simp only
    rw [C.rev_walk, C.walk_succ m hm, C.odd_step m hm, show 2 * q = j by omega, hjval, hpeq]
  · refine ⟨⟨m, q⟩, Finset.mem_sigma.mpr ⟨hm, Finset.mem_range.mpr (show q < C.k m by omega)⟩, ?_⟩
    have hmate : C.mate (C.c m (2 * q)) = p.1 := by
      rw [← C.odd_step m hm, show 2 * q + 1 = j by omega, hjval]
    have hpt : C.c m (2 * q) = C.mate p.1 := by
      rw [← hmate, C.mate_involutive]
    unfold shortPair
    simp only
    rw [C.rev_walk, C.walk_succ m hm, C.odd_step m hm, hpt, C.mate_involutive,
      ascending_swap_of_ne (C.mate_ne p.1).symm, hpeq]

variable {N G A : Type*} [AddCommGroup G] (Γ : PassageGeometry C.rev N G A)

/-- 閉路 `Y` の第 `r` 通過と閉路 `Y'` の第 `r'` 通過が横断すること。 -/
def passesCross (i : ι) (r : ℕ) (i' : ι) (r' : ℕ) : Prop :=
  Γ.cross (C.walk i r) (C.walk i (r + 1)) (C.walk i' r') (C.walk i' (r' + 1))

/-- `t(D,T)`: 横断する短い標識の対の、順序のない対の個数（第一成分の小さい側を先に置いた対で数える）。 -/
noncomputable def crossingCount : ℕ :=
  ((C.t ×ˢ C.t).filter fun pq =>
    pq.1.1 < pq.2.1 ∧ Γ.cross (C.rev pq.1.1) pq.1.2 (C.rev pq.2.1) pq.2.2).card

/-- 同じ閉路内の横断対の個数 `c(γ_Y)`（`def_closed_walk_crossing_number`。添字の小さい側を先に置く）。 -/
noncomputable def selfCross (i : ι) : ℕ :=
  ((Finset.range (C.k i) ×ˢ Finset.range (C.k i)).filter
    fun p => p.1 < p.2 ∧ C.passesCross Γ i p.1 i p.2).card

/-- 二閉路間の横断対の個数 `c_mut(γ_Y, γ_Y')`。 -/
noncomputable def mutualCross (i i' : ι) : ℕ :=
  ((Finset.range (C.k i) ×ˢ Finset.range (C.k i')).filter
    fun p => C.passesCross Γ i p.1 i' p.2).card

theorem mutualCross_symm (i i' : ι) : C.mutualCross Γ i i' = C.mutualCross Γ i' i := by
  unfold mutualCross
  refine Finset.card_nbij' Prod.swap Prod.swap ?_ ?_ ?_ ?_
  · intro p hp
    simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_product, Prod.fst_swap,
      Prod.snd_swap] at hp ⊢
    exact ⟨⟨hp.1.2, hp.1.1⟩, Γ.cross_symm hp.2⟩
  · intro p hp
    simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_product, Prod.fst_swap,
      Prod.snd_swap] at hp ⊢
    exact ⟨⟨hp.1.2, hp.1.1⟩, Γ.cross_symm hp.2⟩
  · intro p _
    exact Prod.swap_swap p
  · intro p _
    exact Prod.swap_swap p

/-- 短い対の横断は、対応する通過の横断である（短い対の二点のどちらを先に書いても横断の条件は変わらない）。 -/
theorem shortPair_transverse_iff (a b : (_ : ι) × ℕ) :
    Γ.cross (C.rev (C.shortPair a).1) (C.shortPair a).2 (C.rev (C.shortPair b).1) (C.shortPair b).2 ↔
      C.passesCross Γ a.1 a.2 b.1 b.2 := by
  have hleft : ∀ (p : V × V) (e f : V),
      Γ.cross (C.rev (ascending p).1) (ascending p).2 e f ↔ Γ.cross (C.rev p.1) p.2 e f := by
    intro p e f
    rcases ascending_eq_or_swap p with h | h <;> rw [h]
    exact ⟨Γ.cross_reverse_left C.rev_involutive _ _ _ _,
      Γ.cross_reverse_left C.rev_involutive _ _ _ _⟩
  have hright : ∀ (q : V × V) (e f : V),
      Γ.cross e f (C.rev (ascending q).1) (ascending q).2 ↔ Γ.cross e f (C.rev q.1) q.2 := by
    intro q e f
    exact ⟨fun h => Γ.cross_symm ((hleft q e f).mp (Γ.cross_symm h)),
      fun h => Γ.cross_symm ((hleft q e f).mpr (Γ.cross_symm h))⟩
  unfold shortPair passesCross
  rw [hleft, hright, C.rev_involutive (C.walk a.1 a.2), C.rev_involutive (C.walk b.1 b.2)]

/-- 本文の段「同じ閉路内のものと相異なる二閉路間のものに重複なく分かれる」を、相異なる順序付き対で数えた形。 -/
theorem indexPairs_split :
    ((C.indices ×ˢ C.indices).filter
        fun p => p.1 ≠ p.2 ∧ C.passesCross Γ p.1.1 p.1.2 p.2.1 p.2.2).card =
      ∑ i ∈ C.s, ((Finset.range (C.k i) ×ˢ Finset.range (C.k i)).filter
            fun p => p.1 ≠ p.2 ∧ C.passesCross Γ i p.1 i p.2).card +
        ∑ q ∈ (C.s ×ˢ C.s).filter (fun q => q.1 ≠ q.2), C.mutualCross Γ q.1 q.2 := by
  set M := C.s
  set R := fun i => Finset.range (C.k i)
  set H : ι → ι → ℕ := fun m m' =>
    ∑ r ∈ R m, ∑ r' ∈ R m',
      if (⟨m, r⟩ : (_ : ι) × ℕ) ≠ ⟨m', r'⟩ ∧ C.passesCross Γ m r m' r' then 1 else 0 with hH
  have hcard : ((C.indices ×ˢ C.indices).filter
        fun p => p.1 ≠ p.2 ∧ C.passesCross Γ p.1.1 p.1.2 p.2.1 p.2.2).card =
      ∑ m ∈ M, ∑ m' ∈ M, H m m' := by
    rw [Finset.card_filter, Finset.sum_product]
    unfold CyclePoints.indices
    rw [Finset.sum_sigma]
    refine Finset.sum_congr rfl fun m _ => ?_
    simp only [Finset.sum_sigma]
    exact Finset.sum_comm
  have hdiag : ∀ m, H m m = ((R m ×ˢ R m).filter
      fun p => p.1 ≠ p.2 ∧ C.passesCross Γ m p.1 m p.2).card := by
    intro m
    rw [Finset.card_filter, Finset.sum_product]
    refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun r' _ => ?_
    have : ((⟨m, r⟩ : (_ : ι) × ℕ) ≠ ⟨m, r'⟩) ↔ r ≠ r' := by
      simp
    simp only [this]
  have hoff : ∀ m m', m ≠ m' → H m m' = C.mutualCross Γ m m' := by
    intro m m' hne
    unfold mutualCross
    rw [Finset.card_filter, Finset.sum_product]
    refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun r' _ => ?_
    have : (⟨m, r⟩ : (_ : ι) × ℕ) ≠ ⟨m', r'⟩ := by
      intro h
      exact hne (Sigma.mk.inj_iff.mp h).1
    simp only [this, ne_eq, not_false_eq_true, true_and]
  have hsplit : ∑ m ∈ M, ∑ m' ∈ M, H m m' =
      ∑ m ∈ M, H m m + ∑ q ∈ (M ×ˢ M).filter (fun q => q.1 ≠ q.2), H q.1 q.2 := by
    rw [← Finset.sum_product' (f := H), ← Finset.sum_filter_add_sum_filter_not (M ×ˢ M)
      (fun q => q.1 = q.2)]
    congr 1
    · refine (Finset.sum_nbij' (fun m => (m, m)) Prod.fst ?_ ?_ ?_ ?_ ?_).symm
      · intro m hm
        simp only [Finset.mem_filter, Finset.mem_product] at hm ⊢
        exact ⟨⟨hm, hm⟩, by simp⟩
      · intro q hq
        simp only [Finset.mem_filter, Finset.mem_product] at hq ⊢
        exact hq.1.1
      · intro m _
        rfl
      · intro q hq
        simp only [Finset.mem_filter] at hq
        exact Prod.ext rfl hq.2
      · intro m _
        rfl
  rw [hcard, hsplit]
  congr 1
  · exact Finset.sum_congr rfl fun m _ => hdiag m
  · exact Finset.sum_congr rfl fun q hq => hoff q.1 q.2 (Finset.mem_filter.mp hq).2

/-- 本文の式 `t(D,T) = Σ_Y c(γ_Y) + Σ_{Y<Y'} c_mut(γ_Y, γ_Y')`（根拠: 短い対と通過の一対一対応と横断対の分割）。 -/
theorem crossingCount_cycleSplit [LinearOrder ι] :
    C.crossingCount Γ =
      ∑ i ∈ C.s, C.selfCross Γ i +
        ∑ q ∈ (C.s ×ˢ C.s).filter (fun q => q.1 < q.2), C.mutualCross Γ q.1 q.2 := by
  have hsplitI := C.indexPairs_split Γ
  set I := C.indices
  set ψ := C.shortPair
  -- 本文: 短い対と通過の一対一対応で、横断する短い対の対を横断する通過の対へ移す
  have htransport : C.crossingCount Γ =
      ((I ×ˢ I).filter fun ab => (ψ ab.1).1 < (ψ ab.2).1 ∧
        C.passesCross Γ ab.1.1 ab.1.2 ab.2.1 ab.2.2).card := by
    unfold crossingCount
    symm
    refine Finset.card_bij (fun ab _ => (ψ ab.1, ψ ab.2)) ?_ ?_ ?_
    · intro ab hab
      obtain ⟨hmem, hlt, hx⟩ := Finset.mem_filter.mp hab
      obtain ⟨h1, h2⟩ := Finset.mem_product.mp hmem
      exact Finset.mem_filter.mpr ⟨Finset.mem_product.mpr
        ⟨C.shortPair_mem _ h1, C.shortPair_mem _ h2⟩, hlt,
        (C.shortPair_transverse_iff Γ ab.1 ab.2).mpr hx⟩
    · intro ab hab cd hcd h
      obtain ⟨hmem, -⟩ := Finset.mem_filter.mp hab
      obtain ⟨hmem', -⟩ := Finset.mem_filter.mp hcd
      simp only [Prod.mk.injEq] at h
      exact Prod.ext
        (C.shortPair_injOn (Finset.mem_product.mp hmem).1 (Finset.mem_product.mp hmem').1 h.1)
        (C.shortPair_injOn (Finset.mem_product.mp hmem).2 (Finset.mem_product.mp hmem').2 h.2)
    · intro pq hpq
      obtain ⟨hmem, hlt, hx⟩ := Finset.mem_filter.mp hpq
      obtain ⟨h1, h2⟩ := Finset.mem_product.mp hmem
      obtain ⟨a, ha, hae⟩ := C.shortPair_surj _ h1
      obtain ⟨b, hb, hbe⟩ := C.shortPair_surj _ h2
      rw [← hae, ← hbe] at hlt hx
      exact ⟨(a, b), Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨ha, hb⟩, hlt,
        (C.shortPair_transverse_iff Γ a b).mp hx⟩, Prod.ext hae hbe⟩
  -- 短い対は第一成分で決まるので、鍵 (ψ a).1 は添字の集合上で単射
  have hkey : Set.InjOn (fun a => (ψ a).1) I := by
    intro a ha b hb h
    apply C.shortPair_injOn ha hb
    have hpa := (C.t_pairs _ (C.shortPair_mem a ha)).2
    have hpb := (C.t_pairs _ (C.shortPair_mem b hb)).2
    exact Prod.ext h (by rw [hpa, hpb]; exact congrArg _ h)
  have hdouble := card_ne_pairs_eq_two_mul_key I (fun a => (ψ a).1) hkey
    (fun a b => C.passesCross Γ a.1 a.2 b.1 b.2) (fun _ _ h => Γ.cross_symm h)
  -- 本文: 同じ閉路内のもの。相異なる順序付き対は c(γ_Y) の二倍
  have hself : ∀ m, ((Finset.range (C.k m) ×ˢ Finset.range (C.k m)).filter
        fun p => p.1 ≠ p.2 ∧ C.passesCross Γ m p.1 m p.2).card = 2 * C.selfCross Γ m := by
    intro m
    exact card_ne_pairs_eq_two_mul_key _ id (Set.injOn_id _)
      (fun r r' => C.passesCross Γ m r m r') (fun _ _ h => Γ.cross_symm h)
  -- 本文: 二閉路間のもの。相異なる閉路の順序付き対は Y < Y' の二倍
  have hmut := sum_ne_pairs_eq_two_mul_key C.s id (Set.injOn_id _)
    (C.mutualCross Γ) (C.mutualCross_symm Γ)
  have htotal : 2 * C.crossingCount Γ =
      2 * (∑ m ∈ C.s, C.selfCross Γ m +
        ∑ q ∈ (C.s ×ˢ C.s).filter (fun q => q.1 < q.2), C.mutualCross Γ q.1 q.2) := by
    -- indexPairs_split は ι の順序を使わずに述べたので、≠ の判定の具体的な実装だけが異なる（convert で揃える）。
    rw [Finset.sum_congr rfl fun m _ => hself m, ← Finset.mul_sum] at hsplitI
    rw [htransport, ← hdouble]
    convert hsplitI using 1
    · congr
    · rw [mul_add]
      congr 1
      convert hmut.symm <;> rfl
  omega

end ShortPairCycles

/-! ### 一つの閉路の位相（最後の式鎖の二行目から五行目） -/

/-- 一歩の回転数と方向番号の進み。各欄は本文の定義・別の主張の結論に当たる。 -/
structure StepTurningData {V G : Type*} [AddCommGroup G] (succ : V → V → Prop) (dir : V → G) where
  one : G
  /-- 方向番号の群で一つ進めると変わる（`ℤ/4ℤ` の `1 ≠ 0`）。`def_rotation_phase` の場合分けを区別するのに要る。 -/
  one_ne_zero : one ≠ 0
  /-- 一つ戻すことと一つ進めることは異なる（`ℤ/4ℤ` の `1 + 1 ≠ 0`）。`def_rotation_phase` の場合分けを区別するのに要る。 -/
  one_add_one_ne_zero : one + one ≠ 0
  τ : V → V → ℤ
  /-- `def_step_turning` の値は `0, 1, −1` のどれか。 -/
  τ_values : ∀ e f, τ e f = 0 ∨ τ e f = 1 ∨ τ e f = -1
  proj : ℤ → G
  /-- 整数から方向番号の群への射影の、三つの値での値。 -/
  proj_zero : proj 0 = 0
  proj_one : proj 1 = one
  proj_neg_one : proj (-1) = -one
  /-- `claim_step_advances_direction`。 -/
  advance : ∀ e f, succ e f → dir f = dir e + proj (τ e f)

/-- `def_rotation_phase`: 方向番号が変わらなければ 1、一つ進めば `z`、一つ戻れば `z⁻¹`、それ以外は 0。 -/
noncomputable def rotationPhaseOf {V G K : Type*} [AddCommGroup G] [DecidableEq G] [Field K]
    (dir : V → G) (one : G) (z : K) (e f : V) : K :=
  if dir f = dir e then 1
  else if dir f = dir e + one then z
  else if dir f = dir e - one then z⁻¹
  else 0

/-- 本文の段「隣接二辺の回転位相は一歩の回転数の冪である」: `ρ(e, f) = z^{τ(e, f)}`。 -/
theorem rotationPhaseOf_eq_zpow {V G K : Type*} [AddCommGroup G] [DecidableEq G] [Field K]
    {succ : V → V → Prop} {dir : V → G} (T : StepTurningData succ dir) (z : K)
    (e f : V) (hf : succ e f) :
    rotationPhaseOf dir T.one z e f = z ^ T.τ e f := by
  have hadv := T.advance e f hf
  rcases T.τ_values e f with h | h | h <;> rw [h] at hadv ⊢
  · rw [T.proj_zero, add_zero] at hadv
    simp [rotationPhaseOf, hadv]
  · rw [T.proj_one] at hadv
    have h1 : dir e + T.one ≠ dir e := fun h => T.one_ne_zero (by simpa using h)
    simp [rotationPhaseOf, hadv, h1]
  · rw [T.proj_neg_one, ← sub_eq_add_neg] at hadv
    have h1 : dir e - T.one ≠ dir e := fun h => T.one_ne_zero (by simpa using h)
    have h2 : dir e - T.one ≠ dir e + T.one := fun h =>
      T.one_add_one_ne_zero (by
        have := congrArg (fun x => x - (dir e - T.one)) h
        simp only [sub_self] at this
        rw [this]
        abel)
    simp [rotationPhaseOf, hadv, h1, h2]

/-- 整数指数の加法則（`Finset.range` 上の有限和）。 -/
theorem zpow_sum_range {K : Type*} [Field K] {z : K} (hz : z ≠ 0) (f : ℕ → ℤ) (k : ℕ) :
    z ^ (∑ r ∈ Finset.range k, f r) = ∏ r ∈ Finset.range k, z ^ f r := by
  induction k with
  | zero => simp
  | succ k ih => rw [Finset.sum_range_succ, Finset.prod_range_succ, zpow_add₀ hz, ih]

/-- 最後の式鎖の二行目（回転位相の冪表示と整数指数の加法則）と三行目（`def_total_turning`・
    `def_cyclic_total_turning`）を一つの閉路について読んだもの:
    `Π_{r<k} ε(w_{r+1}) ρ(w_r, w_{r+1}) = (Π_{r<k} ε(w_r)) z^{Σ_{r<k} τ(w_r, w_{r+1})}`。
    ねじれ符号の積の添字のずらしは `w_k = w_0` による添字の巡回である。 -/
theorem cyclePhase_eq_turning {V G K : Type*} [AddCommGroup G] [DecidableEq G] [Field K]
    {succ : V → V → Prop} {dir : V → G} (T : StepTurningData succ dir) {z : K} (hz : z ≠ 0)
    (ε : V → K)
    -- ねじれ符号は零でない（`def_twist_sign` の値は ±1）。添字のずらしで両辺の w_0 の因子を消すのに要る。
    (hε : ∀ x, ε x ≠ 0)
    (w : ℕ → V) (k : ℕ) (hwrap : w k = w 0)
    -- `claim_projected_edge_cycle_nonbacktracking`: 閉歩道の隣接二辺は後続辺。
    (hsucc : ∀ r < k, succ (w r) (w (r + 1))) :
    (∏ r ∈ Finset.range k, ε (w (r + 1)) * rotationPhaseOf dir T.one z (w r) (w (r + 1))) =
      (∏ r ∈ Finset.range k, ε (w r)) * z ^ (∑ r ∈ Finset.range k, T.τ (w r) (w (r + 1))) := by
  have htwist : (∏ r ∈ Finset.range k, ε (w (r + 1))) = ∏ r ∈ Finset.range k, ε (w r) := by
    have h1 := Finset.prod_range_succ (fun r => ε (w r)) k
    have h2 := Finset.prod_range_succ' (fun r => ε (w r)) k
    rw [hwrap] at h1
    exact mul_right_cancel₀ (hε (w 0)) (h2.symm.trans h1)
  have hphase : (∏ r ∈ Finset.range k, rotationPhaseOf dir T.one z (w r) (w (r + 1))) =
      z ^ (∑ r ∈ Finset.range k, T.τ (w r) (w (r + 1))) := by
    rw [Finset.prod_congr rfl fun r hr =>
      rotationPhaseOf_eq_zpow T z _ _ (hsucc r (Finset.mem_range.mp hr)), ← zpow_sum_range hz]
  rw [Finset.prod_mul_distrib, htwist, hphase]

/-! ### 二次符号の積の書き直し -/

/-- 列の対ごとの交差の和 `Σ_{i<j} I(i, j)`（`𝔽₂`）。 -/
def pairSum {ι : Type*} (I : ι → ι → ZMod 2) : List ι → ZMod 2
  | [] => 0
  | x :: xs => (xs.map (I x)).sum + pairSum I xs

/-- 狭義昇順の列について、列の前後で読んだ `Σ_{i<j} I(i, j)` は、添字の順序で読んだ対の和に等しい。 -/
theorem pairSum_of_pairwise {ι : Type*} [LinearOrder ι] (I : ι → ι → ZMod 2) :
    ∀ l : List ι, l.Pairwise (· < ·) →
      pairSum I l = ∑ a ∈ l.toFinset, ∑ b ∈ l.toFinset, if a < b then I a b else 0
  | [], _ => by simp [pairSum]
  | x :: xs, h => by
    obtain ⟨hx, hxs⟩ := List.pairwise_cons.mp h
    have hnot : x ∉ xs.toFinset := fun hm => lt_irrefl x (hx x (List.mem_toFinset.mp hm))
    have hnd : xs.Nodup := hxs.imp ne_of_lt
    rw [pairSum, pairSum_of_pairwise I xs hxs, List.toFinset_cons, Finset.sum_insert hnot]
    congr 1
    · -- 先頭と残りの対: 先頭は残りのどれよりも小さい
      rw [Finset.sum_insert hnot, if_neg (lt_irrefl x), zero_add, List.sum_toFinset _ hnd]
      congr 1
      refine List.map_congr_left fun b hb => ?_
      simp [hx b hb]
    · -- 残りどうしの対: 先頭との対は順序で落ちる
      refine Finset.sum_congr rfl fun a ha => ?_
      rw [Finset.sum_insert hnot, if_neg (not_lt_of_gt (hx a (List.mem_toFinset.mp ha))), zero_add]

/-- `(−1)` の冪は指数の `𝔽₂` の値の整数代表で読める。 -/
theorem neg_one_pow_zmod_two_val {K : Type*} [Ring K] (n : ℕ) :
    (-1 : K) ^ ((n : ZMod 2).val) = (-1 : K) ^ n := by
  rw [ZMod.val_natCast]
  conv_rhs => rw [← Nat.mod_add_div n 2]
  rw [pow_add, pow_mul, neg_one_sq, one_pow, mul_one]

/-- 本文の二次符号の積の式鎖の一行目と二行目:
    `Π_Y χ(h(γ_Y), v(γ_Y)) (−1)^{c(γ_Y)} = χ(⊕_Y h(γ_Y), ⊕_Y v(γ_Y)) (−1)^{Σ_Y c(γ_Y) + Σ_{Y<Y'} c_mut(γ_Y, γ_Y')}`。 -/
theorem cycleFamily_quadraticSign {ι K : Type*} [LinearOrder ι] [Field K]
    (s : Finset ι) (Q : ℕ → ℕ → K) (h v cr : ι → ℕ) (I : ι → ι → ZMod 2) (mc : ι → ι → ℕ)
    -- `claim_walk_family_quadratic_sign_product`（閉路の閉歩道の任意の列について）。
    (hfamily : ∀ l : List ι, (∀ i ∈ l, i ∈ s) →
      Q ((l.map h).sum % 2) ((l.map v).sum % 2) =
        (-1 : K) ^ (pairSum I l).val * (l.map fun i => Q (h i) (v i)).prod)
    -- `claim_disjoint_walk_mutual_crossing_intersection` を相異なる二閉路へ適用したもの
    -- （台が交わらないことは `CycleSupport.walk_edge_ne` が与える）。
    (hmut : ∀ i ∈ s, ∀ j ∈ s, i < j → ((mc i j : ℕ) : ZMod 2) = I i j) :
    (∏ i ∈ s, Q (h i) (v i) * (-1 : K) ^ cr i) =
      Q ((∑ i ∈ s, h i) % 2) ((∑ i ∈ s, v i) % 2) *
        (-1 : K) ^ (∑ i ∈ s, cr i +
          ∑ q ∈ (s ×ˢ s).filter (fun q => q.1 < q.2), mc q.1 q.2) := by
  set N := ∑ q ∈ (s ×ˢ s).filter (fun q => q.1 < q.2), mc q.1 q.2 with hN
  -- 閉路を代表元の昇順に並べた列
  set l := s.sort (· ≤ ·) with hl
  have hlt : l.Pairwise (· < ·) := List.sortedLT_iff_pairwise.mp (Finset.sortedLT_sort _)
  have hnd : l.Nodup := hlt.imp ne_of_lt
  have hlS : l.toFinset = s := Finset.sort_toFinset _ _
  -- 一行目の根拠（claim_walk_family_quadratic_sign_product を (γ_Y)_Y に適用）
  have hfam := hfamily l (fun i hi => (Finset.mem_sort _).mp hi)
  -- 列にわたる和・積は閉路の集合にわたる和・積
  have hsum1 : (l.map h).sum = ∑ i ∈ s, h i := by rw [← hlS, List.sum_toFinset _ hnd]
  have hsum2 : (l.map v).sum = ∑ i ∈ s, v i := by rw [← hlS, List.sum_toFinset _ hnd]
  have hprod : (l.map fun i => Q (h i) (v i)).prod = ∏ i ∈ s, Q (h i) (v i) := by
    rw [← hlS, List.prod_toFinset _ hnd]
  -- 二行目の根拠: Σ_{Y<Y'} I(P_Y, P_Y') = Σ_{Y<Y'} c_mut(γ_Y, γ_Y')
  have hpair : pairSum I l = ((N : ℕ) : ZMod 2) := by
    rw [pairSum_of_pairwise I l hlt, hN, hlS]
    push_cast
    rw [Finset.sum_filter, Finset.sum_product]
    refine Finset.sum_congr rfl fun i hi => Finset.sum_congr rfl fun j hj => ?_
    split_ifs with hij
    · exact (hmut i hi j hj hij).symm
    · rfl
  rw [hsum1, hsum2, hprod, hpair, neg_one_pow_zmod_two_val] at hfam
  have hsq : (-1 : K) ^ N * (-1 : K) ^ N = 1 := by
    rw [← pow_add, ← two_mul, pow_mul]
    norm_num
  calc (∏ i ∈ s, Q (h i) (v i) * (-1 : K) ^ cr i)
      -- 有限積の分配律と、(−1) の冪の積は指数の和の冪
      = (∏ i ∈ s, Q (h i) (v i)) * (-1 : K) ^ (∑ i ∈ s, cr i) := by
        rw [Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum]
    -- (−1)^N (−1)^N = 1 を挟む
    _ = ((-1 : K) ^ N * ∏ i ∈ s, Q (h i) (v i)) *
          ((-1 : K) ^ (∑ i ∈ s, cr i) * (-1 : K) ^ N) := by
        rw [show ((-1 : K) ^ N * ∏ i ∈ s, Q (h i) (v i)) *
            ((-1 : K) ^ (∑ i ∈ s, cr i) * (-1 : K) ^ N) =
            (∏ i ∈ s, Q (h i) (v i)) * (-1 : K) ^ (∑ i ∈ s, cr i) *
              ((-1 : K) ^ N * (-1 : K) ^ N) by ring, hsq, mul_one]
    -- 一行目・二行目（上の hfam）と指数の加法則
    _ = _ := by
        rw [← hfam, ← pow_add]

end Ising2DLambda.NecSuf.KacWard.QuadraticCrossingWeight
