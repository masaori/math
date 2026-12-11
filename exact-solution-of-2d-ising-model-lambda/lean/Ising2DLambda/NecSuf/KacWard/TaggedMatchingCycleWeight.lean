/-
「非零項は閉歩道ごとのねじれ・回転位相の積に分かれる」の、閉路ごとの比・|T| の符号・共通対の長い寄与・
符号の整理と組み立ての段の必要十分版（向き直しと寄与の読み分けの段は TaggedMatchingTermOrientation と
TaggedCyclePairWalk の必要十分版が担う）。

* 閉路ごとの比: 可換環 K・R、環準同型 C : K →+* R、元 x、対合 ι、重み g・位相 ψ・η : E → K、
  閉じた点列 w（w_{n+1} = w_0）。短い寄与は x C(if 条件 then g ψ(ι ·, ·) else 0) の形であること（hSdef）
  だけを使う。条件 hcond は本文が引く非零項の支持の結論、比 hratio は本文が引く対角変換因子の比の主張、
  hlong は長い対の重みを η で読む本文の式である。hper を外すと短い対の列を巡回の添字へ読み替えられない。
  ι が反転であること、g が対角変換の重みであること、R が多項式環であることは使わない。
* |T| の符号: 有限線型順序 J、完全マッチング D、閉路の点列の列 cs と共通対の列 P。
  hc・hD・hP は W が E_D を重複なく並べることに、hshort・hlong は T の元が閉路の対だけであることに要る。
* 共通対の長い寄与: 基準マッチングの昇順対の段（ReferenceMatchingConstantTerm の必要十分版）と、
  本文が引く基準の長い寄与が一であること（hℓ）だけを使う。
* 符号の整理と組み立て: 可換環 R の元と、添字の列 l の上の写像。仮定は、
  sgn(D) = (-1)^{|l|} ∏ α_D α₀（hsign、本文が引く交互閉路の符号の比較）、α_D² = α₀² = 1（hD・h0）、
  上の段の結論（hcard・hP・hLc）、向き直しと読み分けの段の結論（hT）、η の積（hAD）である。
  hD・h0 のどちらかを外すと、sgn(D)·∏α_D·∏α₀ が (-1)^{|l|} にならない。
  α が ±1 の値をとる整数であることは使わない（平方が一であることだけを使う）。
-/
import Ising2DLambda.NecSuf.KacWard.TaggedCyclePairWalk
import Ising2DLambda.NecSuf.KacWard.ReferenceMatchingConstantTerm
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

/-- 符号の整理と組み立ての必要十分版。 -/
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
  have hone : (l.map (fun m => aD m * a0 m * (-1 : R) ^ k m * aD m * ((-1 : R) ^ k m * a0 m))).prod
      = 1 := by
    apply List.prod_eq_one
    intro x hx
    obtain ⟨m, hm, rfl⟩ := List.mem_map.mp hx
    calc
      aD m * a0 m * (-1 : R) ^ k m * aD m * ((-1 : R) ^ k m * a0 m) =
          (aD m * aD m) * (a0 m * a0 m) * ((-1 : R) ^ k m * (-1) ^ k m) := by ring
      _ = 1 := by rw [hD m hm, h0 m hm, ← mul_pow]; simp
  simp only [List.prod_map_mul] at hone
  have hneg : (l.map (fun m => -Y m)).prod = (-1) ^ l.length * (l.map Y).prod := by
    rw [show (l.map (fun m => -Y m)) = l.map (fun m => (-1) * Y m) from
        List.map_congr_left fun m _ => (neg_one_mul (Y m)).symm,
      List.prod_map_mul, List.map_const', List.prod_replicate]
  rw [hneg, hT, hsign, hcard, hAD, hLc, List.map_congr_left hP, mul_one]
  simp only [List.prod_map_mul]
  linear_combination ((-1) ^ l.length * (l.map Y).prod) * hone

/-- 閉路ごとの比の必要十分版。本文の式鎖の七行を順に行う:
短い寄与の定義で x C(w ε ρ(ι(ι e), f)) と書き（短い条件 hcond は本文が引く非零項の支持から）、
反転の対合性で ρ(e, f) に直し、C の積の保存で分け、添字を巡回させて比の主張 hratio を当て、
長い対の重みを η で読む（hlong）。 -/
theorem cycle_short_product_necSuf {E K R : Type*} [CommRing K] [CommRing R]
    (C : K →+* R) (x : R) (ι : E → E) (hι : ∀ e, ι (ι e) = e) (g ψ : E → E → K) (η : E → K)
    (cond : E × E → Prop) [DecidablePred cond] (S : E × E → R)
    (hSdef : ∀ p, S p = x * C (if cond p then g p.1 p.2 * ψ (ι p.1) p.2 else 0))
    (n : ℕ) (w : ℕ → E) (hper : w (n + 1) = w 0)
    (hcond : ∀ r < n + 1, cond (ι (w r), w (r + 1)))
    (hratio : ∏ r : Fin (n + 1), g (ι (w (r - 1).val)) (w r.val) =
      (-1) ^ (n + 1) * ∏ r : Fin (n + 1), g (w r.val) (ι (w r.val)))
    (hlong : ∀ e, g e (ι e) = η e) :
    ((List.range (n + 1)).map (fun r => S (ι (w r), w (r + 1)))).prod =
      C ((-1) ^ (n + 1) * ∏ r ∈ Finset.range (n + 1), η (w r)) *
        (x ^ (n + 1) * C (∏ r ∈ Finset.range (n + 1), ψ (w r) (w (r + 1)))) := by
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

/-- 本文の「共通対の長い寄与は一」の段。共通対は昇順の反転対なので ((e,0),(e,1)) の形であり
（基準マッチングの昇順対の段）、その長い寄与は本文が引く基準マッチングの主張 hℓ により一である。 -/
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
  obtain ⟨e, he⟩ := (reference_oriented_pairs_necSuf s r hlt hirr ι hι p).mp
    ⟨(hP p hp).1, p.1, by rw [(hP p hp).2]⟩
  rw [← he, hℓ]

end Ising2DLambda.NecSuf.KacWard
