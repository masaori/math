/-
「非零項は閉歩道ごとのねじれ・回転位相の積に分かれる」の、閉路ごとの比・|T| の符号・共通対の長い寄与・
符号の整理と組み立ての段の必要十分版（向き直しと寄与の読み分けの段は TaggedMatchingTermOrientation と
TaggedCyclePairWalk の必要十分版が担う）。

* 閉路ごとの比: 可換環 K・R、環準同型 C : K →+* R、元 x、対合 ι、重み g・位相 ψ・η : E → K、
  閉じた点列 w（w_{n+1} = w_0）。短い寄与は x C(if 条件 then g ψ(ι ·, ·) else 0) の形であること（hSdef）
  だけを使う。短い寄与が零でないこと hne から定義の第一の場合に当たることを中で示す。比 hratio は本文が引く
  対角変換因子の比の主張、hlong は長い対の重みを η で読む本文の式（`long_pair_weight_orientation_necSuf`）である。hper を外すと短い対の列を巡回の添字へ読み替えられない。
  ι が反転であること、g が対角変換の重みであること、R が多項式環であることは使わない。
* |T| の符号: 有限線型順序 J、完全マッチング D、閉路の点列の列 cs と共通対の列 P。
  hc・hD・hP は W が E_D を重複なく並べることに、hshort・hlong は T の元が閉路の対だけであることに要る。
* 共通対の長い寄与: 具体版と同じく、昇順と p₂ = ι(p₁) から p₁ の向きが 0 であることを読み、本文が引く基準の
  長い寄与が一であること（hℓ）を当てる。
* 具体版の残りの段（長い対の重みの η による読み、昇順へ直した短い寄与からの非零、α₀(Y) の閉歩道による読み、
  α² = 1）は `long_pair_weight_orientation_necSuf`・`short_contribution_ne_zero_of_ascending_necSuf`・
  `cycle_reference_orientation_walk_necSuf`・`pair_orientation_prod_sq_necSuf` が同じ段で行う。
* 符号の整理と組み立て: 可換環 R の元と、添字の列 l の上の写像。仮定は、
  sgn(D) = (-1)^{|l|} ∏ α_D α₀（hsign、本文が引く交互閉路の符号の比較）、α_D² = α₀² = 1（hD・h0）、
  上の段の結論（hcard・hP・hLc）、向き直しと読み分けの段の結論（hT）、η の積（hAD）である。
  hD・h0 のどちらかを外すと、sgn(D)·∏α_D·∏α₀ が (-1)^{|l|} にならない。
  α が ±1 の値をとる整数であることは使わない（平方が一であることだけを使う）。
-/
import Ising2DLambda.NecSuf.KacWard.TaggedCyclePairWalk
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Data.ZMod.Defs

namespace Ising2DLambda.NecSuf.KacWard

/-- 閉路ごとの比の、短い寄与を x · 重み · 位相に分けた後の段。 -/
theorem cycle_short_product_split_necSuf {K R : Type*} [CommRing R] (ι : K → K) (g : K → K → R)
    (η : K → R) (S : K × K → R) (X : R) (h : ℕ → R) (n : ℕ) (w : ℕ → K)
    (hper : w (n + 1) = w 0)
    (hS : ∀ r < n + 1, S (ι (w r), w (r + 1)) = X * (g (ι (w r)) (w (r + 1)) * h r))
    (hratio : ∏ r : Fin (n + 1), g (ι (w (r - 1).val)) (w r.val) =
      (-1) ^ (n + 1) * ∏ r : Fin (n + 1), g (w r.val) (ι (w r.val)))
    (hlong : ∀ e, g e (ι e) = η e) :
    ((List.range (n + 1)).map (fun r => S (ι (w r), w (r + 1)))).prod =
      ((-1) ^ (n + 1) * ∏ r ∈ Finset.range (n + 1), η (w r)) *
        (X ^ (n + 1) * ∏ r ∈ Finset.range (n + 1), h r) := by
  have hrange : ∀ (f : ℕ → R) (m : ℕ), ((List.range m).map f).prod = ∏ r ∈ Finset.range m, f r := by
    intro f m
    induction m with
    | zero => rfl
    | succ m ih =>
      rw [List.range_succ, List.map_append, List.prod_append, ih, Finset.prod_range_succ]
      simp
  have hγ : ∀ r : Fin (n + 1), w (r.val + 1) = w (r + 1).val := by
    intro r
    rw [Fin.val_add_one]
    split_ifs with hr
    · rw [hr, Fin.val_last, hper]
    · rfl
  have hweight : ∏ r ∈ Finset.range (n + 1), g (ι (w r)) (w (r + 1)) =
      (-1) ^ (n + 1) * ∏ r ∈ Finset.range (n + 1), η (w r) := by
    calc
      ∏ r ∈ Finset.range (n + 1), g (ι (w r)) (w (r + 1)) =
          ∏ r : Fin (n + 1), g (ι (w r.val)) (w (r + 1).val) := by
        rw [← Fin.prod_univ_eq_prod_range (fun r => g (ι (w r)) (w (r + 1)))]
        exact Finset.prod_congr rfl fun r _ => by rw [hγ r]
      _ = ∏ r : Fin (n + 1), g (ι (w (r - 1).val)) (w r.val) := by
        refine (Fintype.prod_equiv (Equiv.subRight (1 : Fin (n + 1))) _ _ (fun r => ?_)).symm
        simp only [Equiv.subRight_apply, sub_add_cancel]
      _ = (-1) ^ (n + 1) * ∏ r : Fin (n + 1), g (w r.val) (ι (w r.val)) := hratio
      _ = (-1) ^ (n + 1) * ∏ r ∈ Finset.range (n + 1), η (w r) := by
        rw [Finset.prod_congr rfl fun r _ => hlong (w r.val),
          Fin.prod_univ_eq_prod_range (fun r => η (w r))]
  calc
    ((List.range (n + 1)).map (fun r => S (ι (w r), w (r + 1)))).prod =
        ∏ r ∈ Finset.range (n + 1), X * (g (ι (w r)) (w (r + 1)) * h r) := by
      rw [hrange]
      exact Finset.prod_congr rfl fun r hr => hS r (Finset.mem_range.mp hr)
    _ = X ^ (n + 1) * ((∏ r ∈ Finset.range (n + 1), g (ι (w r)) (w (r + 1))) *
          ∏ r ∈ Finset.range (n + 1), h r) := by
      rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range]
    _ = _ := by
      rw [hweight]
      ring

/-- 符号の整理と組み立ての必要十分版。具体版の主鎖と同じ等号を順に行う: 向き直しの等式と η の積を閉路ごとの
α_D の積で読む（hT・hAD）、共通対の長い寄与は一（hLc）、|T| = Σ_Y k_Y（hcard）、閉路ごとの等式（hP）、
積の可換則と指数法則、交互閉路の符号の比較（hsign）、積の並べ替え、α_D² = α₀² = 1 と (-1)^{2k} = 1（hD・h0）。
具体版の「c_D = C(sgn D)」の段は、ここでは sD が既に符号の値なので現れない。 -/
theorem cycle_term_compose_necSuf {ι R : Type*} [CommRing R] (l : List ι)
    (sD Mc AD Lc T : R) (k : ι → ℕ) (aD a0 P Y : ι → R)
    (hsign : sD = (-1) ^ l.length * (l.map (fun m => aD m * a0 m)).prod)
    (hD : ∀ m ∈ l, aD m * aD m = 1) (h0 : ∀ m ∈ l, a0 m * a0 m = 1)
    (hcard : Mc = (l.map (fun m => (-1 : R) ^ k m)).prod)
    (hAD : AD = (l.map aD).prod)
    (hP : ∀ m ∈ l, P m = ((-1) ^ k m * a0 m) * Y m)
    (hLc : Lc = 1)
    (hT : T = sD * (Mc * (AD * ((l.map P).prod * Lc)))) :
    T = (l.map (fun m => -Y m)).prod := by
  calc
    T = sD * (Mc * ((l.map (fun m => aD m * P m)).prod * Lc)) := by
      -- 具体版の二行目: 向き直しの等式（hT）と、W の η の積を閉路ごとの α_D の積で読むこと（hAD）。
      rw [hT, hAD, List.prod_map_mul]
      ring
    _ = sD * (Mc * (l.map (fun m => aD m * P m)).prod) := by
      -- 三行目: 共通対の長い寄与は一。
      rw [hLc, mul_one]
    _ = sD * (l.map (fun m => (-1 : R) ^ k m * aD m * P m)).prod := by
      -- 四行目: |T| = Σ_Y k_Y。
      rw [hcard, ← List.prod_map_mul]
      simp only [mul_assoc]
    _ = sD * (l.map (fun m => (-1 : R) ^ k m * aD m * ((-1) ^ k m * a0 m * Y m))).prod := by
      -- 五行目: 閉路ごとの等式。
      rw [List.map_congr_left (fun m hm => by rw [hP m hm])]
    _ = sD * (l.map (fun m => (-1 : R) ^ (2 * k m) * (aD m * a0 m) * Y m)).prod := by
      -- 六行目: 積の可換則と指数法則。
      refine congrArg (fun q => sD * q) ?_
      apply congrArg List.prod
      apply List.map_congr_left
      intro m _
      ring
    _ = ((-1) ^ l.length * (l.map (fun m => aD m * a0 m)).prod) *
          (l.map (fun m => (-1 : R) ^ (2 * k m) * (aD m * a0 m) * Y m)).prod := by
      -- 八行目: 交互閉路の符号の比較。
      rw [hsign]
    _ = (l.map (fun m => -((-1 : R) ^ (2 * k m) * (aD m * aD m * (a0 m * a0 m)) * Y m))).prod := by
      -- 九行目: 有限積の並べ替え。
      rw [show (l.map (fun m => -((-1 : R) ^ (2 * k m) * (aD m * aD m * (a0 m * a0 m)) * Y m))).prod =
            (l.map (fun _ => (-1 : R))).prod *
              ((l.map (fun m => aD m * a0 m)).prod *
                (l.map (fun m => (-1 : R) ^ (2 * k m) * (aD m * a0 m) * Y m)).prod) by
          rw [← List.prod_map_mul, ← List.prod_map_mul]
          apply congrArg List.prod
          apply List.map_congr_left
          intro m _
          ring]
      rw [List.map_const', List.prod_replicate]
      ring
    _ = (l.map (fun m => -Y m)).prod := by
      -- 十行目: α_D² = α₀² = 1 と (-1)^{2k} = 1。
      apply congrArg List.prod
      apply List.map_congr_left
      intro m hm
      rw [hD m hm, h0 m hm, pow_mul]
      simp

/-- 閉路ごとの比の必要十分版。本文の式鎖の七行を順に行う:
短い寄与の定義で x C(w ε ρ(ι(ι e), f)) と書き（第一の場合に当たることは、短い寄与が零でないこと hne から
定義の第二の場合を退けて示す）、
反転の対合性で ρ(e, f) に直し、C の積の保存で分け、添字を巡回させて比の主張 hratio を当て、
長い対の重みを η で読む（hlong）。 -/
theorem cycle_short_product_necSuf {E K R : Type*} [CommRing K] [CommRing R]
    (C : K →+* R) (x : R) (ι : E → E) (hι : ∀ e, ι (ι e) = e) (g ψ : E → E → K) (η : E → K)
    (cond : E × E → Prop) [DecidablePred cond] (S : E × E → R)
    (hSdef : ∀ p, S p = x * C (if cond p then g p.1 p.2 * ψ (ι p.1) p.2 else 0))
    (n : ℕ) (w : ℕ → E) (hper : w (n + 1) = w 0)
    (hne : ∀ r < n + 1, S (ι (w r), w (r + 1)) ≠ 0)
    (hratio : ∏ r : Fin (n + 1), g (ι (w (r - 1).val)) (w r.val) =
      (-1) ^ (n + 1) * ∏ r : Fin (n + 1), g (w r.val) (ι (w r.val)))
    (hlong : ∀ e, g e (ι e) = η e) :
    ((List.range (n + 1)).map (fun r => S (ι (w r), w (r + 1)))).prod =
      C ((-1) ^ (n + 1) * ∏ r ∈ Finset.range (n + 1), η (w r)) *
        (x ^ (n + 1) * C (∏ r ∈ Finset.range (n + 1), ψ (w r) (w (r + 1)))) := by
  -- 本文の「W の向きの短い寄与も第一の場合に当たる」: 短い寄与が零でなければ条件が成り立つ
  -- （条件が偽なら寄与の定義の第二の場合で x C(0) = 0）。
  have hcond : ∀ r < n + 1, cond (ι (w r), w (r + 1)) := by
    intro r hr
    by_contra hc
    apply hne r hr
    rw [hSdef, if_neg hc, map_zero, mul_zero]
  have hS : ∀ r < n + 1, S (ι (w r), w (r + 1)) =
      x * (C (g (ι (w r)) (w (r + 1))) * C (ψ (w r) (w (r + 1)))) := by
    intro r hr
    calc
      S (ι (w r), w (r + 1)) = x * C (g (ι (w r)) (w (r + 1)) * ψ (ι (ι (w r))) (w (r + 1))) := by
        -- 具体版と同じ一行目: 寄与の定義の第一の場合。
        rw [hSdef, if_pos (hcond r hr)]
      _ = x * C (g (ι (w r)) (w (r + 1)) * ψ (w r) (w (r + 1))) := by
        -- 二行目: 反転の対合性。
        rw [hι]
      _ = x * (C (g (ι (w r)) (w (r + 1))) * C (ψ (w r) (w (r + 1)))) := by
        -- 三行目: 定数埋込みの積の保存。
        rw [map_mul]
  have hratioC : ∏ r : Fin (n + 1), C (g (ι (w (r - 1).val)) (w r.val)) =
      (-1) ^ (n + 1) * ∏ r : Fin (n + 1), C (g (w r.val) (ι (w r.val))) := by
    rw [← map_prod, hratio, map_mul, map_pow, map_neg, map_one, map_prod]
  rw [cycle_short_product_split_necSuf ι (fun e f => C (g e f)) (fun e => C (η e)) S x
    (fun r => C (ψ (w r) (w (r + 1)))) n w hper hS hratioC (fun e => by rw [hlong]),
    map_mul, map_pow, map_neg, map_one, map_prod, map_prod]

open Ising2DLambda.NecSuf.AlgebraicEigenvalue in
/-- 本文の「|T| = Σ_Y k_Y」の段を符号で述べたもの。T の元はちょうど閉路の D の対を昇順へ直したもので、
共通対は T に入らない。 -/
theorem tagged_cycle_card_sign_necSuf {J R : Type*} [Fintype J] [LinearOrder J] [CommRing R]
    (D : PerfectMatching J) (t : Finset (J × J))
    (ht : t ⊆ Ising2DLambda.NecSuf.AlgebraicEigenvalue.orientedMatchingPairs D)
    (cs : List (List J)) (P : List (J × J))
    (hev : ∀ c ∈ cs, Even c.length)
    (hc : IsCompleteWord (cs.flatten ++ matchingPairWord P))
    (hD : ∀ c ∈ cs, ∀ p ∈ pairChunks c, ({p.1, p.2} : Set J) ∈ D.val)
    (hP : ∀ p ∈ P, ({p.1, p.2} : Set J) ∈ D.val)
    (hshort : ∀ c ∈ cs, ∀ p ∈ pairChunks c, ascendingPairOf p ∈ t)
    (hlong : ∀ p ∈ P, ascendingPairOf p ∉ t) :
    (-1 : R) ^ t.card = (cs.map (fun c => (-1 : R) ^ (pairChunks c).length)).prod := by
  classical
  obtain ⟨hcw, hDl⟩ := cycle_pair_list_complete_necSuf D cs P hev hc hD hP
  obtain ⟨hnd, hfin⟩ := oriented_list_enumeration_necSuf D ascendingPairOf (fun _ => rfl)
    _ hcw hDl
  let F : J × J → R := fun q => if q ∈ t then -1 else 1
  have hcyc : ∀ c ∈ cs, ((pairChunks c).map (fun p => F (ascendingPairOf p))).prod =
      (-1 : R) ^ (pairChunks c).length := by
    intro c hc'
    rw [List.map_congr_left (fun p hp => (if_pos (hshort c hc' p hp) : F (ascendingPairOf p) = -1)),
      List.map_const', List.prod_replicate]
  have hcom : (P.map (fun p => F (ascendingPairOf p))).prod = 1 :=
    List.prod_eq_one fun _ hx => by
      obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hx
      exact if_neg (hlong p hp)
  calc
    (-1 : R) ^ t.card = ∏ q ∈ t, (-1 : R) := (Finset.prod_const _).symm
    _ = ∏ q ∈ Ising2DLambda.NecSuf.AlgebraicEigenvalue.orientedMatchingPairs D, F q := by
      rw [Finset.prod_ite_mem, Finset.inter_eq_right.mpr ht]
    _ = ((((cs.map pairChunks).flatten ++ P).map ascendingPairOf).map F).prod := by
      rw [hfin, List.prod_toFinset _ hnd]
    _ = (cs.map (fun c => ((pairChunks c).map (fun p => F (ascendingPairOf p))).prod)).prod *
          (P.map (fun p => F (ascendingPairOf p))).prod := by
      simp only [List.map_map, List.map_append, List.prod_append, List.map_flatten,
        List.prod_flatten, Function.comp_def]
    _ = _ := by rw [List.map_congr_left hcyc, hcom, mul_one]

/-- 本文の「共通対の長い寄与は一」の段。共通対 p は昇順で p₂ = ι(p₁) なので、比較 r の定義（hlt）と ≺ の
非反射性（hirr）から p₁ の向きは 0 であり、p = ((e,0),(e,1)) の形である。その長い寄与は本文が引く基準マッチングの
主張 hℓ により一である。r が辞書式であること（hlt）を外すと、昇順から向き 0 が出ない。 -/
theorem common_long_contribution_necSuf {E R : Type*} [CommMonoid R] (s : E → E → Prop)
    (r : E × Bool → E × Bool → Prop)
    (hlt : ∀ x y : E × Bool, r x y ↔ s x.1 y.1 ∨ x.1 = y.1 ∧ x.2 < y.2)
    (hirr : ∀ e, ¬ s e e) (ι : E × Bool → E × Bool) (hι : ∀ x, ι x = (x.1, !x.2))
    (ℓ : (E × Bool) × (E × Bool) → R) (hℓ : ∀ e, ℓ ((e, false), (e, true)) = 1)
    (P : List ((E × Bool) × (E × Bool))) (hP : ∀ p ∈ P, r p.1 p.2 ∧ p.2 = ι p.1) :
    (P.map ℓ).prod = 1 := by
  apply List.prod_eq_one
  intro y hy
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hy
  obtain ⟨hr, hrev⟩ := hP p hp
  -- 本文: 共通対は昇順の (e, ι(e)) なので、基準マッチングの昇順対 ((e,0),(e,1)) である。
  have hb : p.1.2 = false := by
    have h := (hlt p.1 p.2).mp hr
    rw [hrev, hι] at h
    rcases h with h | ⟨_, h⟩
    · exact absurd h (hirr _)
    · by_contra hc
      have htrue : p.1.2 = true := by simpa using hc
      rw [htrue] at h
      simp only [Bool.not_true] at h
      exact absurd h (by decide)
  have hpref : p = ((p.1.1, false), (p.1.1, true)) :=
    Prod.ext (Prod.ext rfl hb) (by rw [hrev, hι, hb]; rfl)
  -- 本文: 基準マッチングの主張によりその長い寄与は一である。
  calc
    ℓ p = ℓ ((p.1.1, false), (p.1.1, true)) := congrArg ℓ hpref
    _ = 1 := hℓ p.1.1

/-- 本文の「長い対の重みは昇順へ直す符号で書ける」: w_{e,ι(e)} = η(e, ι(e))。基準マッチングの昇順対
((d,0),(d,1)) では本文が引く基準マッチングの主張 h1 により重みは一、逆向き ((d,1),(d,0)) では本文が引く長い係数の
反対称性 hskew により負の一である。η は比較 r が成り立てば一、成り立たなければ負の一（hη1・hη2）。
r が向き 0 から 1 への対で成り立ち逆では成り立たないこと（hr・hr'）だけを使い、辞書式であることは使わない。 -/
theorem long_pair_weight_orientation_necSuf {E K : Type*} [DecidableEq E] [CommRing K]
    (r : E × Bool → E × Bool → Prop)
    (hr : ∀ d, r (d, false) (d, true)) (hr' : ∀ d, ¬ r (d, true) (d, false))
    (ι : E × Bool → E × Bool) (hι : ∀ x, ι x = (x.1, !x.2))
    (g : E × Bool → E × Bool → K) (η : (E × Bool) × (E × Bool) → K)
    (hη1 : ∀ p, r p.1 p.2 → η p = 1) (hη2 : ∀ p, ¬ r p.1 p.2 → η p = -1)
    (h1 : ∀ d, g (d, false) (d, true) = 1)
    (hskew : ∀ e f, (if f = ι e then g e f else 0) = -(if e = ι f then g f e else 0))
    (e : E × Bool) :
    g e (ι e) = η (e, ι e) := by
  have hft : ∀ d, ι (d, false) = (d, true) := fun d => by rw [hι]; rfl
  have htf : ∀ d, ι (d, true) = (d, false) := fun d => by rw [hι]; rfl
  have hfalse : ∀ d, g (d, false) (ι (d, false)) = η ((d, false), ι (d, false)) := by
    intro d
    rw [hft]
    calc
      g (d, false) (d, true) = 1 := h1 d
      _ = η ((d, false), (d, true)) := (hη1 _ (hr d)).symm
  have htrue : ∀ d, g (d, true) (ι (d, true)) = η ((d, true), ι (d, true)) := by
    intro d
    have hsk := hskew (d, true) (d, false)
    rw [if_pos (htf d).symm, if_pos (hft d).symm, h1 d] at hsk
    rw [htf]
    calc
      g (d, true) (d, false) = -1 := hsk
      _ = η ((d, true), (d, false)) := (hη2 _ (hr' d)).symm
  obtain ⟨d, b⟩ := e
  cases b
  · exact hfalse d
  · exact htrue d

/-- 本文の「非零項なので T の各短い寄与は零でなく、反転で符号だけが変わる」: 昇順へ直した対の短い寄与が零でなければ、
元の向きの短い寄与も零でない。S の反対称性 hS は向き直しの段の寄与の符号反転の結論である。 -/
theorem short_contribution_ne_zero_of_ascending_necSuf {J R : Type*} [LinearOrder J] [AddGroup R]
    (S : J × J → R) (hS : ∀ p : J × J, S (p.2, p.1) = -S p) (p : J × J)
    (h : S (ascendingPairOf p) ≠ 0) : S p ≠ 0 := by
  unfold ascendingPairOf at h
  split_ifs at h
  · exact h
  · intro h0
    apply h
    rw [hS, h0, neg_zero]

private theorem list_range_map_prod {M : Type*} [CommMonoid M] (f : ℕ → M) :
    ∀ n : ℕ, ((List.range n).map f).prod = ∏ r ∈ Finset.range n, f r
  | 0 => rfl
  | n + 1 => by
      rw [List.range_succ, List.map_append, List.prod_append, list_range_map_prod f n,
        Finset.prod_range_succ]
      simp

/-- 本文の閉路ごとの等式の最後の行（α₀(Y) の定義と e_{Y,k} = e_{Y,0}）。α₀ は一つ左へ巡回移動した点列の
二つずつの区切り (c(2r+1), c(2r+2)) の η の積で、c(2r+1) = w_{r+1}、c(2r+2) = ι(w_{r+1})（閉歩道の辺による
読みの段）なので、w_k = w_0 により添字を一つ戻すと閉歩道の長い対 (w_r, ι(w_r)) の η の積になる。
添字を戻すのに η(w_0, ι(w_0)) を約すので、η の値が零でないこと（hη）と零因子のない可換モノイドを要する。 -/
theorem cycle_reference_orientation_walk_necSuf {A K M : Type*} [CommMonoidWithZero M] [IsCancelMulZero M]
    (σ : A → A) (first : A → Prop) (π : A → K) (m₀ ι : K → K) (μ : A)
    (hμ : first μ) (hswap : ∀ a, first (σ a) ↔ ¬ first a)
    (hsecond : ∀ a, ¬ first a → π (σ a) = m₀ (π a)) (hm₀ : ∀ x, m₀ x = ι x)
    (hι : ∀ e, ι (ι e) = e) (η : K × K → M) (hη : ∀ x, η (x, ι x) ≠ 0)
    (k : ℕ) (hpos : 0 < 2 * k) (hret : σ^[2 * k] μ = μ) :
    ((pairChunks (((List.range (2 * k)).map (fun s => π (σ^[s] μ))).rotate 1)).map η).prod =
      ∏ r ∈ Finset.range k, η (ι (π (σ^[2 * r] μ)), ι (ι (π (σ^[2 * r] μ)))) := by
  let f : ℕ → K := fun s => π (σ^[s] μ)
  let w : ℕ → K := fun r => ι (f (2 * r))
  let G : ℕ → M := fun r => η (w r, ι (w r))
  have hparity : ∀ s, first (σ^[s] μ) ↔ Even s :=
    iterate_color_parity_necSuf σ first (fun n a => σ^[n] a) (fun _ _ => rfl) hswap μ hμ
  have hfper : f (2 * k) = f 0 := by
    simp only [f]
    rw [hret]
    rfl
  -- 本文の準備: c(2r+2) = m_𝒟₀(c(2r+1)) = ι(c(2r+1))。
  have hstep : ∀ r, f (2 * r + 2) = ι (f (2 * r + 1)) := by
    intro r
    have hodd : ¬ first (σ^[2 * r + 1] μ) := by
      rw [hparity]
      exact Nat.not_even_iff_odd.mpr (odd_two_mul_add_one r)
    calc
      f (2 * r + 2) = π (σ (σ^[2 * r + 1] μ)) := by
        simp only [f]
        rw [show 2 * r + 2 = (2 * r + 1) + 1 by ring, Function.iterate_succ_apply']
      _ = m₀ (f (2 * r + 1)) := hsecond _ hodd
      _ = ι (f (2 * r + 1)) := hm₀ _
  have hodd : ∀ r, f (2 * r + 1) = w (r + 1) := by
    intro r
    simp only [w]
    rw [show 2 * (r + 1) = 2 * r + 2 by ring, hstep, hι]
  have heven : ∀ r, f (2 * r + 1 + 1) = ι (w (r + 1)) := by
    intro r
    simp only [w]
    rw [hι, show 2 * r + 1 + 1 = 2 * (r + 1) by ring]
  -- 本文の e_{Y,k} = e_{Y,0}（閉歩道の辺による読みの段）。
  have hwk : w k = w 0 :=
    (cycle_pairs_walk_necSuf σ first π m₀ ι μ hμ hswap hsecond hm₀ hι k hret).2
  have hG : G k = G 0 := by
    simp only [G]
    rw [hwk]
  have hshift : ∏ r ∈ Finset.range k, G (r + 1) = ∏ r ∈ Finset.range k, G r := by
    have h := (Finset.prod_range_succ' G k).symm.trans (Finset.prod_range_succ G k)
    rw [hG] at h
    exact mul_right_cancel₀ (hη (w 0)) h
  calc
    ((pairChunks (((List.range (2 * k)).map f).rotate 1)).map η).prod =
        ((pairChunks ((List.range (2 * k)).map (fun r => f (r + 1)))).map η).prod := by
      rw [rotate_range_of_period (2 * k) f hpos hfper]
    _ = ((List.range k).map (fun r => η (f (2 * r + 1), f (2 * r + 1 + 1)))).prod := by
      rw [pairChunks_map_range, List.map_map]
      rfl
    _ = ∏ r ∈ Finset.range k, G (r + 1) := by
      rw [list_range_map_prod]
      exact Finset.prod_congr rfl fun r _ => by simp only [G, hodd, heven]
    _ = ∏ r ∈ Finset.range k, G r := hshift

/-- 本文の α_D(Y), α₀(Y) ∈ {-1, 1} から従う、η の列の積の平方は一である。各因子の平方が一であることだけを使う。 -/
theorem pair_orientation_prod_sq_necSuf {J R : Type*} [Fintype J] [LinearOrder J] [CommRing R]
    (l : List (J × J)) :
    (l.map (pairOrientationIn R)).prod * (l.map (pairOrientationIn R)).prod = 1 := by
  rw [← List.prod_map_mul]
  apply List.prod_eq_one
  intro x hx
  obtain ⟨p, _, rfl⟩ := List.mem_map.mp hx
  unfold pairOrientationIn
  split_ifs <;> simp

end Ising2DLambda.NecSuf.KacWard
