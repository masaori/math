/-
「非零項は閉歩道ごとのねじれ・回転位相の積に分かれる」の、実際の交互閉路の対を閉歩道の辺で読む段の
必要十分版。具体版と同じ二つの手順（閉路の対を閉歩道の辺で読む、向き直しの列を閉路の対と共通対の
連結に取って寄与を短い・長い標識へ読み分ける）を、次の一般の対象で行う。

* 閉歩道の辺による読み: 型 A 上の後続写像 σ と色 first、読み出し π : A → K、K 上の写像 m₀ と ι、
  始点 μ。点列は c(s) = π(σ^[s](μ)) である。仮定は、始点が第一色であること（hμ）、σ が一歩ごとに色を
  入れ替えること（hswap、claim_matching_pair_successor_color の結論）、第二色の点では σ が m₀ へ進むこと
  （hsecond、def_matching_pair_successor の第二色の場合）、m₀ が ι であること（hm₀、
  claim_reference_long_mate_reversal の結論）、ι が対合であること（hι）だけである。
  偶数番目の点が第一色・奇数番目の点が第二色であることと c(2r+2) = ι(c(2r+1)) は中で示す。
  K が向き付き辺であること、A が活動点であること、σ が置換であることは使わない。
* 寄与の読み分け: 有限線型順序 J の対から可換環 R への二つの写像 ℓ = C ∘ a・𝔰 = x · (C ∘ b)
  （係数 a・b は対の向きを変えると負になる。向き直しの段の符号反転はこれから中で示す）、
  任意の完全マッチング D と昇順対の部分集合 t、偶数長の点列の列 cs と対の列 P。仮定は、
  連結した端点列が完全列挙であること（hc）、各閉路の対と各共通対が D の対であること（hD・hP）、
  閉路の対の昇順が t に在ること（hshort）、共通対の昇順が t に無いこと（hlong）だけである。
  hshort・hlong のどちらかを外すと、その対の寄与が 𝔰 と ℓ のどちらかに決まらない。
  偶数長（hev）を外すと、二つずつ区切った対の端点列が閉路の点列に戻らず、hc から列の完全性が出ない。
  活動点・非零項・射影した閉歩道であることは使わない（具体版ではそれらから hshort・hlong を得る）。
-/
import Ising2DLambda.NecSuf.KacWard.TaggedMatchingTermOrientation

namespace Ising2DLambda.NecSuf.KacWard

open Ising2DLambda.NecSuf.AlgebraicEigenvalue
open scoped Classical

def ascendingPairOf {J : Type*} [LinearOrder J] (p : J × J) : J × J :=
  if p.1 < p.2 then p else (p.2, p.1)

private theorem pairWord_append {K : Type*} (l r : List (K × K)) :
    matchingPairWord (l ++ r) = matchingPairWord l ++ matchingPairWord r := by
  simp [matchingPairWord, List.flatMap_append]

private theorem pairWord_flatten {K : Type*} :
    ∀ ls : List (List (K × K)),
      matchingPairWord ls.flatten = (ls.map matchingPairWord).flatten
  | [] => rfl
  | l :: ls => by
      rw [List.flatten_cons, pairWord_append, pairWord_flatten ls]
      rfl

private theorem pairWord_pairChunks_of_even {K : Type*} :
    ∀ (c : List K), Even c.length →
      Ising2DLambda.NecSuf.AlgebraicEigenvalue.matchingPairWord (pairChunks c) = c
  | [], _ => rfl
  | [_], h => by simp at h
  | a :: b :: rest, h => by
      have hr : Even rest.length := by
        obtain ⟨k, hk⟩ := h
        refine ⟨k - 1, ?_⟩
        simp only [List.length_cons] at hk
        omega
      simpa [pairChunks, matchingPairWord] using
        congrArg (fun l => a :: b :: l) (pairWord_pairChunks_of_even rest hr)

/-- 閉歩道の辺による読みの必要十分版。偶数番目の点は第一色、奇数番目の点は第二色なので
c(2r+2) = m₀(c(2r+1)) = ι(c(2r+1)) であり、w_r = ι(c(2r)) と置くと (c(2r), c(2r+1)) = (ι(w_r), w_{r+1})。 -/
theorem cycle_pairs_walk_necSuf {A K : Type*} (σ : A → A) (first : A → Prop) (π : A → K)
    (m₀ ι : K → K) (μ : A) (hμ : first μ) (hswap : ∀ a, first (σ a) ↔ ¬ first a)
    (hsecond : ∀ a, ¬ first a → π (σ a) = m₀ (π a)) (hm₀ : ∀ x, m₀ x = ι x)
    (hι : ∀ e, ι (ι e) = e) (k : ℕ) :
    pairChunks ((List.range (2 * k)).map (fun s => π (σ^[s] μ))) =
      (List.range k).map (fun r =>
        (ι (ι (π (σ^[2 * r] μ))), ι (π (σ^[2 * (r + 1)] μ)))) := by
  -- 偶数番目の点は第一色、奇数番目の点は第二色（一歩ごとの色の入れ替えについての帰納法）。
  have hparity : ∀ s, first (σ^[s] μ) ↔ Even s := by
    intro s
    induction s with
    | zero => simpa using hμ
    | succ s ih =>
      rw [Function.iterate_succ_apply', hswap, ih, Nat.even_add_one]
  -- c(2r+2) = m₀(c(2r+1)) = ι(c(2r+1))。
  have hstep : ∀ r, π (σ^[2 * r + 2] μ) = ι (π (σ^[2 * r + 1] μ)) := by
    intro r
    have hodd : ¬ first (σ^[2 * r + 1] μ) := by
      rw [hparity]
      exact Nat.not_even_iff_odd.mpr (odd_two_mul_add_one r)
    calc
      π (σ^[2 * r + 2] μ) = π (σ (σ^[2 * r + 1] μ)) := by
        rw [show 2 * r + 2 = (2 * r + 1) + 1 by ring, Function.iterate_succ_apply']
      _ = m₀ (π (σ^[2 * r + 1] μ)) := hsecond _ hodd
      _ = ι (π (σ^[2 * r + 1] μ)) := hm₀ _
  rw [pairChunks_map_range]
  apply List.map_congr_left
  intro r _
  rw [hι, show 2 * (r + 1) = 2 * r + 2 by ring, hstep r, hι]

variable {J K R : Type*} [Fintype J] [LinearOrder J] [CommRing K] [CommRing R]

omit [Fintype J] [LinearOrder J] in
/-- 本文の「W の端点を順に書き出した列は全ての向き付き辺をちょうど一度ずつ含み、W の各対は D の対である」段。
閉路の点列を二つずつ区切った対と共通対を連結した列 W について述べる。 -/
theorem cycle_pair_list_complete_necSuf (D : PerfectMatching J)
    (cs : List (List J)) (P : List (J × J))
    (hev : ∀ c ∈ cs, Even c.length)
    (hc : IsCompleteWord (cs.flatten ++ matchingPairWord P))
    (hD : ∀ c ∈ cs, ∀ p ∈ pairChunks c, ({p.1, p.2} : Set J) ∈ D.val)
    (hP : ∀ p ∈ P, ({p.1, p.2} : Set J) ∈ D.val) :
    IsCompleteWord (matchingPairWord ((cs.map pairChunks).flatten ++ P)) ∧
      ∀ p ∈ (cs.map pairChunks).flatten ++ P, ({p.1, p.2} : Set J) ∈ D.val := by
  have hcycles : (cs.map pairChunks).map matchingPairWord = cs := by
    rw [List.map_map]
    conv_rhs => rw [← List.map_id cs]
    exact List.map_congr_left fun c hc' => pairWord_pairChunks_of_even c (hev c hc')
  have hcw : IsCompleteWord (matchingPairWord ((cs.map pairChunks).flatten ++ P)) := by
    rw [pairWord_append, pairWord_flatten, hcycles]
    exact hc
  have hDl : ∀ p ∈ (cs.map pairChunks).flatten ++ P, ({p.1, p.2} : Set J) ∈ D.val := by
    intro p hp
    rcases List.mem_append.mp hp with hcyc | hcom
    · obtain ⟨l, hl, hpl⟩ := List.mem_flatten.mp hcyc
      obtain ⟨c, hc', rfl⟩ := List.mem_map.mp hl
      exact hD c hc' p hpl
    · exact hP p hcom
  exact ⟨hcw, hDl⟩

/-- 寄与の読み分けの必要十分版。 -/
theorem tagged_cycle_term_split_necSuf (C : K →+* R) (x : R) (a b : J × J → K)
    (ha : ∀ p : J × J, a (p.2, p.1) = -a p) (hb : ∀ p : J × J, b (p.2, p.1) = -b p)
    (ℓ 𝔰 : J × J → R) (hℓdef : ∀ p, ℓ p = C (a p)) (h𝔰def : ∀ p, 𝔰 p = x * C (b p))
    (D : PerfectMatching J) (t : Finset (J × J))
    (ht : t ⊆ Ising2DLambda.NecSuf.AlgebraicEigenvalue.orientedMatchingPairs D)
    (cs : List (List J)) (P : List (J × J))
    (hev : ∀ c ∈ cs, Even c.length)
    (hc : IsCompleteWord (cs.flatten ++ matchingPairWord P))
    (hD : ∀ c ∈ cs, ∀ p ∈ pairChunks c, ({p.1, p.2} : Set J) ∈ D.val)
    (hP : ∀ p ∈ P, ({p.1, p.2} : Set J) ∈ D.val)
    (hshort : ∀ c ∈ cs, ∀ p ∈ pairChunks c, ascendingPairOf p ∈ t)
    (hlong : ∀ p ∈ P, ascendingPairOf p ∉ t) :
    (∏ p ∈ Ising2DLambda.NecSuf.AlgebraicEigenvalue.orientedMatchingPairs D \ t, ℓ p) *
      (∏ p ∈ t, 𝔰 p) =
      (((cs.map pairChunks).flatten ++ P).map (pairOrientationIn R)).prod *
        ((cs.map (fun c => ((pairChunks c).map 𝔰).prod)).prod * (P.map ℓ).prod) := by
  obtain ⟨hcw, hDl⟩ := cycle_pair_list_complete_necSuf D cs P hev hc hD hP
  rw [tagged_matching_term_oriented_from_coefficients_necSuf C x a b ha hb ℓ 𝔰 hℓdef h𝔰def D t ht
    ascendingPairOf (by intro p; rfl) _ hcw hDl]
  congr 1
  have hcyc : ∀ c ∈ cs,
      ((pairChunks c).map (fun p => if ascendingPairOf p ∈ t then 𝔰 p else ℓ p)).prod =
        ((pairChunks c).map 𝔰).prod := by
    intro c hc'
    congr 1
    exact List.map_congr_left fun p hp => if_pos (hshort c hc' p hp)
  have hcom : P.map (fun p => if ascendingPairOf p ∈ t then 𝔰 p else ℓ p) = P.map ℓ :=
    List.map_congr_left fun p hp => if_neg (hlong p hp)
  rw [List.map_append, List.prod_append, List.map_flatten, List.prod_flatten, List.map_map,
    List.map_map, hcom]
  congr 1
  exact congrArg List.prod (List.map_congr_left hcyc)

end Ising2DLambda.NecSuf.KacWard
