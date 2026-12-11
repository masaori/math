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
* hshort・hlong を得る段（具体版 `taggedCycle_pair_mate`・`ascendingMatePair_mem_iff_active`・
  `taggedCycle_pairs_short`・`taggedCommonPairs_long`）は、それぞれ `cycle_pair_mate_necSuf`・
  `ascending_mate_pair_short_iff_active_necSuf`・`cycle_pairs_short_necSuf`・`common_pairs_long_necSuf` が
  同じ段で行う。
-/
import Ising2DLambda.NecSuf.KacWard.TaggedMatchingTermOrientation
import Ising2DLambda.NecSuf.KacWard.TaggedAlternatingCycleMatchingSign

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

/-- 閉歩道の辺による読みの必要十分版。偶数番目の点は第一色、奇数番目の点は第二色（本文が引く後続写像の
色の入れ替えから、色の偶奇の段 `iterate_color_parity_necSuf` で読む）なので
c(2r+2) = m₀(c(2r+1)) = ι(c(2r+1)) であり、w_r = ι(c(2r)) と置くと (c(2r), c(2r+1)) = (ι(w_r), w_{r+1})。
さらに 2k が始点への帰還時刻なら（hret、本文の「2k_Y は最小周期」）w_k = w_0 である。 -/
theorem cycle_pairs_walk_necSuf {A K : Type*} (σ : A → A) (first : A → Prop) (π : A → K)
    (m₀ ι : K → K) (μ : A) (hμ : first μ) (hswap : ∀ a, first (σ a) ↔ ¬ first a)
    (hsecond : ∀ a, ¬ first a → π (σ a) = m₀ (π a)) (hm₀ : ∀ x, m₀ x = ι x)
    (hι : ∀ e, ι (ι e) = e) (k : ℕ) (hret : σ^[2 * k] μ = μ) :
    pairChunks ((List.range (2 * k)).map (fun s => π (σ^[s] μ))) =
        (List.range k).map (fun r =>
          (ι (ι (π (σ^[2 * r] μ))), ι (π (σ^[2 * (r + 1)] μ)))) ∧
      ι (π (σ^[2 * k] μ)) = ι (π (σ^[2 * 0] μ)) := by
  -- 偶数番目の点は第一色、奇数番目の点は第二色（色の偶奇の段）。
  have hparity : ∀ s, first (σ^[s] μ) ↔ Even s :=
    iterate_color_parity_necSuf σ first (fun n a => σ^[n] a) (fun _ _ => rfl) hswap μ hμ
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
  refine ⟨?_, ?_⟩
  · rw [pairChunks_map_range]
    apply List.map_congr_left
    intro r _
    rw [hι, show 2 * (r + 1) = 2 * r + 2 by ring, hstep r, hι]
  · rw [hret, Nat.mul_zero, Function.iterate_zero_apply]

/-- 本文の準備の「c(2r+1) = m_D(c(2r))」の段。偶数番目の点は第一色（色の偶奇の段）で、第一色では後続写像は
D の相手へ進む（hfirst、本文の後続写像の定義の第一色の場合）。区切った対の第一成分は閉路の点、すなわち π の像
（具体版では活動点）である。 -/
theorem cycle_pair_mate_necSuf {A K : Type*} (σ : A → A) (first : A → Prop) (π : A → K)
    (mD : K → K) (μ : A) (hμ : first μ) (hswap : ∀ a, first (σ a) ↔ ¬ first a)
    (hfirst : ∀ a, first a → π (σ a) = mD (π a)) (k : ℕ) :
    ∀ p ∈ pairChunks ((List.range (2 * k)).map (fun s => π (σ^[s] μ))),
      (∃ a, π a = p.1) ∧ p.2 = mD p.1 := by
  have hparity : ∀ s, first (σ^[s] μ) ↔ Even s :=
    iterate_color_parity_necSuf σ first (fun n a => σ^[n] a) (fun _ _ => rfl) hswap μ hμ
  intro p hp
  rw [pairChunks_map_range] at hp
  obtain ⟨r, _, rfl⟩ := List.mem_map.mp hp
  have hcol := (hparity (2 * r)).mpr (even_two_mul r)
  refine ⟨⟨σ^[2 * r] μ, rfl⟩, ?_⟩
  simp only
  rw [Function.iterate_succ_apply']
  exact hfirst _ hcol

/-- claim_ascending_mate_pair_short_iff_active の必要十分版。具体版と同じ四段で行う: asc(e, m_D(e)) は
E_D の元でその二元集合は {e, m_D(e)}（E_D の定義 hED と、m_D(e) ≠ e・{e, m_D(e)} が D の対であること）、
E_D の元が T に属することは二元集合が短い標識の族 T' に属することと同値（hT、本文の標識付き対称差の定義）、
二元集合を {e, m_D(e)} に書き換え、それは活動点であることと同値（hactive、本文が引く
claim_tagged_symmetric_difference_active_vertices の結論で、その主張自身に必要十分版がある）。
hne を外すと asc が昇順の対にならず E_D に入らない。 -/
theorem ascending_mate_pair_short_iff_active_necSuf {K : Type*} [LinearOrder K]
    (Dval : Set (Set K)) (mD : K → K) (hne : ∀ e, mD e ≠ e)
    (hmate : ∀ e, ({e, mD e} : Set K) ∈ Dval)
    (ED : Set (K × K)) (hED : ∀ p, p ∈ ED ↔ p.1 < p.2 ∧ ({p.1, p.2} : Set K) ∈ Dval)
    (t : Finset (K × K)) (T' : Set (Set K))
    (hT : ∀ p ∈ ED, ({p.1, p.2} : Set K) ∈ T' ↔ p ∈ t)
    (active : K → Prop) (hactive : ∀ e, active e ↔ ({e, mD e} : Set K) ∈ T') (e : K) :
    ascendingPairOf (e, mD e) ∈ t ↔ active e := by
  -- 具体版の ascendingMatePair_spec: 二元集合は {e, m_D(e)} で、昇順なので E_D の元である。
  have hset : ({(ascendingPairOf (e, mD e)).1, (ascendingPairOf (e, mD e)).2} : Set K) =
      {e, mD e} := by
    unfold ascendingPairOf
    split_ifs
    · rfl
    · exact Set.pair_comm _ _
  have hmem : ascendingPairOf (e, mD e) ∈ ED := by
    refine (hED _).mpr ⟨?_, by rw [hset]; exact hmate e⟩
    unfold ascendingPairOf
    split_ifs with hlt
    · exact hlt
    · exact lt_of_le_of_ne (not_lt.mp hlt) (hne e)
  calc
    ascendingPairOf (e, mD e) ∈ t ↔
        ({(ascendingPairOf (e, mD e)).1, (ascendingPairOf (e, mD e)).2} : Set K) ∈ T' :=
      (hT _ hmem).symm
    _ ↔ ({e, mD e} : Set K) ∈ T' := by rw [hset]
    _ ↔ active e := (hactive e).symm

/-- 本文の「閉路の点は活動点なので、閉路の D の対は T の元」の段。対 p が (e, m_D(e)) の形で e が活動点なら、
本文が引く「昇順に直した相手との対が T に在ることと活動点であることの同値」（hiff）により昇順の p は T に在る。 -/
theorem cycle_pairs_short_necSuf {K : Type*} [LinearOrder K] (mD : K → K) (active : K → Prop)
    (t : Finset (K × K)) (hiff : ∀ e, ascendingPairOf (e, mD e) ∈ t ↔ active e)
    (p : K × K) (hact : active p.1) (hmate : p.2 = mD p.1) :
    ascendingPairOf p ∈ t := by
  have hp : p = (p.1, mD p.1) := Prod.ext rfl hmate
  rw [hp]
  exact (hiff p.1).mpr hact

/-- 本文の「共通対は活動点でないので長い標識を持ち、𝒟₀ の対なので (e, ι(e)) の形」の段。共通対は活動点でない e
から作った (e, m_D(e)) である。hiff により昇順の対は T に無く、本文が引く「活動点でない e では m_𝒟₀(e) = m_D(e)」
（hout）と「m_𝒟₀ は反転」（hm₀）により第二成分は ι(e) である。 -/
theorem common_pairs_long_necSuf {K : Type*} [LinearOrder K] (mD m₀ ι : K → K)
    (active : K → Prop) (t : Finset (K × K))
    (hiff : ∀ e, ascendingPairOf (e, mD e) ∈ t ↔ active e)
    (hout : ∀ e, ¬ active e → m₀ e = mD e) (hm₀ : ∀ e, m₀ e = ι e)
    (l : List K) (hl : ∀ e ∈ l, ¬ active e) :
    ∀ p ∈ l.map (fun e => (e, mD e)), ascendingPairOf p ∉ t ∧ p.2 = ι p.1 := by
  intro p hp
  obtain ⟨e, he, rfl⟩ := List.mem_map.mp hp
  refine ⟨fun h => hl e he ((hiff e).mp h), ?_⟩
  calc
    mD e = m₀ e := (hout e (hl e he)).symm
    _ = ι e := hm₀ e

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
