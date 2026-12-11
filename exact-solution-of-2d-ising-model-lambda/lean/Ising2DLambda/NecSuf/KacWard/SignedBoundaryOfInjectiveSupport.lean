import Mathlib.Data.Finset.Sum
import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.KacWard

/-- 本文の通過位置の一意性の段。基底辺を同じくする二つの通過位置 `j, k` について、
向きが等しければ終点が等しく（通過頂点の相異性で `j = k`）、向きが逆なら
`tgt(e_j) = src(e_k) = tgt(e_{k^-})` なので `j = k^-` となり、前後二辺の基底辺の相異に反する。 -/
theorem base_injective_of_distinct_pass_vertices_necSuf {I OE E V : Type*}
    (γ : I → OE) (base : OE → E) (rev : OE → OE) (src tgt : OE → V) (succ : I → I)
    -- 向き付き辺は基底辺と向きで決まる。反転の終点は元の始点。
    (hclass : ∀ a b, base a = base b → b = a ∨ b = rev a)
    (htgtrev : ∀ a, tgt a = src (rev a))
    -- 通過頂点の相異性（`claim_zero_contact_iff_distinct_pass_vertices`）。
    (hinjT : Function.Injective (fun k => tgt (γ k)))
    -- 巡回する直前の位置と、閉じた辺列の接続（`def_closed_nonbacktracking_walk`）。
    (hsurj : ∀ k, ∃ p, succ p = k) (hconn : ∀ p, tgt (γ p) = src (γ (succ p)))
    -- 前後二辺の基底辺の相異（`claim_nonloop_successor_distinct_base`）。
    (hdist : ∀ p, base (γ p) ≠ base (γ (succ p))) :
    Function.Injective (fun k => base (γ k)) := by
  intro j k hbase
  rcases hclass (γ j) (γ k) hbase with heq | hreverse
  · exact hinjT (by simp only [heq])
  · obtain ⟨p, hp⟩ := hsurj k
    have hjp : j = p := hinjT (by
      change tgt (γ j) = tgt (γ p)
      rw [hconn p, hp, hreverse, htgtrev])
    subst hjp
    exact False.elim (hdist j (by rw [hp]; exact hbase))

/-- 本文の主張。通過位置の一意性、通過位置の個数と境界係数の対応、最初の辺の符号 `ε`、
係数の等式をこの中で辿る。仮定は、辺列と向き付き辺の基本の性質、本文が引く主張の結論
（通過頂点の相異性、前後二辺の基底辺の相異、境界係数の値と偶奇、境界の伝播）と、
向きの符号の定義の値だけである。 -/
theorem signed_boundary_of_injective_support {I OE E V : Type*} [Fintype I] [DecidableEq E]
    (γ : I → OE) (baseOE : OE → E) (rev : OE → OE) (src tgt : OE → V) (succ : I → I)
    (hclass : ∀ a b, baseOE a = baseOE b → b = a ∨ b = rev a)
    (htgtrev : ∀ a, tgt a = src (rev a))
    (hinjT : Function.Injective (fun k => tgt (γ k)))
    (hsurj : ∀ k, ∃ p, succ p = k) (hconn : ∀ p, tgt (γ p) = src (γ (succ p)))
    (hdist : ∀ p, baseOE (γ p) ≠ baseOE (γ (succ p)))
    (sign : I → ℤ) (boundary : E → ℤ) (first : I)
    -- 境界係数の値（`claim_height_one_boundary_support`）と偶奇（`claim_height_one_boundary_all_edges_parity`）。
    (hvalues : ∀ edge, boundary edge ∈ ({-1, 0, 1} : Finset ℤ))
    (hparity : ∀ edge, boundary edge ≠ 0 ↔
      (∑ k : I, if baseOE (γ k) = edge then 1 else 0) % 2 = 1)
    (hsign : ∀ k, sign k ∈ ({-1, 1} : Finset ℤ))
    -- 境界の伝播（`claim_vertex_simple_boundary_nonloop_propagation`）。
    (hconstant : ∀ k, boundary (baseOE (γ k)) * sign k =
      boundary (baseOE (γ first)) * sign first) :
    ∃ ε : ℤ, ε ∈ ({-1, 1} : Finset ℤ) ∧
      ∀ edge, boundary edge =
        ε * ∑ k : I, if baseOE (γ k) = edge then sign k else 0 := by
  classical
  let base : I → E := fun k => baseOE (γ k)
  have hinj : Function.Injective base :=
    base_injective_of_distinct_pass_vertices_necSuf γ baseOE rev src tgt succ hclass htgtrev
      hinjT hsurj hconn hdist
  -- 通過位置の個数は高々一つなので、境界係数が零でないことは通過することと同値
  have hsupport (edge : E) : boundary edge ≠ 0 ↔ ∃ k, base k = edge := by
    rw [hparity edge]
    constructor
    · intro hp
      by_contra hn
      push_neg at hn
      have hs : (∑ k : I, if baseOE (γ k) = edge then 1 else 0) = 0 := by
        simp [base] at hn
        simp [hn]
      rw [hs] at hp
      exact absurd hp (by norm_num)
    · rintro ⟨k, hk⟩
      rw [← hk]
      have hs : (∑ j : I, if baseOE (γ j) = base k then 1 else 0) = 1 := by
        rw [Finset.sum_eq_single k]
        · simp [base]
        · intro j _ hj
          simp only [ite_eq_right_iff, one_ne_zero, imp_false]
          exact hinj.ne hj
        · simp
      rw [hs]
  classical
  have hfirst : boundary (base first) ≠ 0 :=
    (hsupport (base first)).mpr ⟨first, rfl⟩
  have hvalue : boundary (base first) ∈ ({-1, 1} : Finset ℤ) := by
    have hv := hvalues (base first)
    simp only [Finset.mem_insert, Finset.mem_singleton] at hv ⊢
    rcases hv with hneg | hzero | hone
    · exact Or.inl hneg
    · exact False.elim (hfirst hzero)
    · exact Or.inr hone
  let ε := boundary (base first) * sign first
  refine ⟨ε, ?_, ?_⟩
  · have hs := hsign first
    simp only [Finset.mem_insert, Finset.mem_singleton] at hs hvalue ⊢
    rcases hvalue with hc | hc <;> rcases hs with hd | hd <;> simp [ε, hc, hd]
  intro edge
  change boundary edge = ε * ∑ k : I, if base k = edge then sign k else 0
  by_cases hpass : ∃ k, base k = edge
  · obtain ⟨k, hk⟩ := hpass
    have hsum : (∑ j : I, if base j = edge then sign j else 0) = sign k := by
      rw [Finset.sum_eq_single k]
      · simp [hk]
      · intro j _ hj
        have hne : base j ≠ edge := by
          rw [← hk]
          exact hinj.ne hj
        simp [hne]
      · simp
    have hsquare : sign k * sign k = 1 := by
      have hs := hsign k
      simp only [Finset.mem_insert, Finset.mem_singleton] at hs
      rcases hs with hneg | hone
      · simp [hneg]
      · simp [hone]
    have hcoeff : boundary edge = ε * sign k := by
      rw [← hk]
      calc
        boundary (base k) = (boundary (base k) * sign k) * sign k := by
          rw [mul_assoc, hsquare, mul_one]
        _ = ε * sign k := by rw [hconstant k]
    simpa [hsum] using hcoeff
  · have hzero : boundary edge = 0 := by
      by_contra hc
      exact hpass ((hsupport edge).mp hc)
    have hsum : (∑ k : I, if base k = edge then sign k else 0) = 0 := by
      simp [not_exists.mp hpass]
    rw [hzero, hsum]
    ring

end Ising2DLambda.NecSuf.KacWard
