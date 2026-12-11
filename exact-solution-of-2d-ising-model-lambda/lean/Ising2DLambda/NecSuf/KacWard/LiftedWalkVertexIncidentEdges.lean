/-
「持ち上げ点が相異なる閉路の各訪問頂点に接する四辺はそれぞれ高々一度通過される」の必要十分版。

格子から切り離し、本文の段をそのまま運ぶ。頂点の列 `P`、歩 `k` が辺 `x` を通るという関係 `T`、
各頂点に接する四辺 `e v`、通過回数 `cnt` だけを置き、使う性質は次に限る。
各歩は両端に接する四辺のいずれかを通ること、同じ辺を通る二歩は端点が一致するか入れ替わること、
歩の両端は異なること、通られた辺の通過回数は正であること、閉じていること、一周期の頂点が相異なること。
四辺の通過回数の和が訪問回数の二倍であること（頂点に接する辺の通過の偶数性）と、
入る辺の始点と出る辺の終点が異なること（持ち上げた隣接二歩が引き返さないこと）は、引用する主張の結論として受け取る。
-/
import Mathlib

namespace Ising2DLambda.NecSuf.KacWard

/-- 閉路の各訪問頂点に接する四辺の通過回数はそれぞれ高々一である。
訪問回数が一であること、入る辺と出る辺が四辺のうちの相異なる二辺で正の回数通られることを示し、
自然数の和と順序で結ぶ。 -/
theorem four_incident_counts_le_one_necSuf {V Ed : Type*} [DecidableEq V]
    (n : ℕ) (P : ℕ → V) (T : ℕ → Ed → Prop) (e : V → Fin 4 → Ed) (cnt : Ed → ℕ)
    (hclosed : P n = P 0)
    (hdistinct : ∀ k l, k < n → l < n → P k = P l → k = l)
    (hstep : ∀ k < n, P k ≠ P (k + 1))
    (hinc : ∀ k < n, (∃ i, T k (e (P k) i)) ∧ (∃ i, T k (e (P (k + 1)) i)))
    (hends : ∀ k l x, k < n → l < n → T k x → T l x →
      (P k = P l ∧ P (k + 1) = P (l + 1)) ∨ (P k = P (l + 1) ∧ P (k + 1) = P l))
    (hcountPos : ∀ k < n, ∀ x, T k x → 0 < cnt x)
    (j : ℕ) (hj : j < n)
    (hsum : ∑ i, cnt (e (P j) i) =
      2 * ∑ k ∈ Finset.range n, if P k = P j then 1 else 0)
    (hnotrev : P (if j = 0 then n - 1 else j - 1) ≠ P (j + 1)) :
    ∀ i, cnt (e (P j) i) ≤ 1 := by
  -- 一周期で `P j` を訪れる添字は `j` だけである。
  have hvisit : (∑ k ∈ Finset.range n, if P k = P j then 1 else 0) = 1 := by
    rw [Finset.sum_eq_single j]
    · simp
    · intro k hk hkj
      have hk' := Finset.mem_range.mp hk
      simp only [ite_eq_right_iff, one_ne_zero, imp_false]
      exact fun h => hkj (hdistinct k j hk' hj h)
    · intro h
      exact absurd (Finset.mem_range.mpr hj) h
  rw [hvisit] at hsum
  -- 入る辺は歩 `jm`、出る辺は歩 `j` で通られる。
  set jm := if j = 0 then n - 1 else j - 1 with hjm_def
  have hjm : jm < n := by rw [hjm_def]; split_ifs <;> omega
  have hjm_succ : P (jm + 1) = P j := by
    rw [hjm_def]
    split_ifs with h
    · subst h
      rw [show n - 1 + 1 = n by omega, hclosed]
    · rw [show j - 1 + 1 = j by omega]
  obtain ⟨i₁, hi₁⟩ := (hinc jm hjm).2
  rw [hjm_succ] at hi₁
  obtain ⟨i₂, hi₂⟩ := (hinc j hj).1
  -- 入る辺と出る辺は相異なる。
  have hne : i₁ ≠ i₂ := by
    intro h
    rw [h] at hi₁
    rcases hends jm j _ hjm hj hi₁ hi₂ with ⟨_, h2⟩ | ⟨h1, _⟩
    · exact hstep j hj (hjm_succ.symm.trans h2)
    · exact hnotrev h1
  have hpos₁ := hcountPos jm hjm _ hi₁
  have hpos₂ := hcountPos j hj _ hi₂
  -- 総和が二の四つの自然数のうち相異なる二項が正なら、四つとも高々一である。
  have hpart : ∀ s : Finset (Fin 4), ∑ i ∈ s, cnt (e (P j) i) ≤ 2 := by
    intro s
    calc ∑ i ∈ s, cnt (e (P j) i) ≤ ∑ i, cnt (e (P j) i) :=
          Finset.sum_le_sum_of_subset (Finset.subset_univ s)
      _ = 2 := by rw [hsum]
  have hpair := hpart {i₁, i₂}
  rw [Finset.sum_pair hne] at hpair
  intro i
  by_cases h₁ : i = i₁
  · subst h₁; omega
  by_cases h₂ : i = i₂
  · subst h₂; omega
  have htriple := hpart {i, i₁, i₂}
  rw [Finset.sum_insert (by simp [h₁, h₂]), Finset.sum_pair hne] at htriple
  omega

end Ising2DLambda.NecSuf.KacWard
