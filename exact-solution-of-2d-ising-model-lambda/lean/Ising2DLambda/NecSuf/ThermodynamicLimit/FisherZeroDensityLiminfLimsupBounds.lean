/-
「格子点数あたりの Fisher 零点数の下極限と上極限は 0 以上 2 以下である」
（`claim_fisher_zero_density_liminf_limsup_bounds`）の必要十分版。

具体版と同じ手順で進む:
  尾部 T_N := { u L | N ≤ L }、s_N := sup T_N、i_N := inf T_N、上極限 := inf {s_N | 1 ≤ N}、下極限 := sup {i_N | 1 ≤ N}。
  準備: i_N ≤ u (max N M) ≤ s_M、a ≤ i_N、s_N ≤ b、下極限 ≤ 上極限。
  一続き: a ≤ i_1 ≤ 下極限 ≤ 上極限 ≤ s_1 ≤ b。
具体版では u L = ι(ν_L(c,r))、a = 0、b = 2。

零点も有理数も実数体であることも本質でない。使うのは、上限・下限の特徴づけ
（上に有界な空でない集合の上限は元以上で上界以下、下限はその逆）と順序の推移律だけで、
条件付き完備束（`ConditionallyCompleteLattice`）で述べる。全順序も体の演算も使わない。
-/
import Mathlib.Order.ConditionallyCompleteLattice.Basic

namespace Ising2DLambda.NecSuf.ThermodynamicLimit

variable {α : Type*} [ConditionallyCompleteLattice α] (u : ℕ → α)

/-- 尾部 `T_N := { u L | N ≤ L }`。 -/
def boundedSequenceTail (N : ℕ) : Set α := {t : α | ∃ L : ℕ, N ≤ L ∧ t = u L}

/-- `{ sup T_N | 1 ≤ N }`。 -/
def boundedSequenceTailSupSet : Set α := {s : α | ∃ N : ℕ, 1 ≤ N ∧ s = sSup (boundedSequenceTail u N)}

/-- `{ inf T_N | 1 ≤ N }`。 -/
def boundedSequenceTailInfSet : Set α := {i : α | ∃ N : ℕ, 1 ≤ N ∧ i = sInf (boundedSequenceTail u N)}

/-- 上極限 `inf { sup T_N | 1 ≤ N }`。 -/
noncomputable def boundedSequenceLimsup : α := sInf (boundedSequenceTailSupSet u)

/-- 下極限 `sup { inf T_N | 1 ≤ N }`。 -/
noncomputable def boundedSequenceLiminf : α := sSup (boundedSequenceTailInfSet u)

/-- 必要十分版: 各項が `a` 以上 `b` 以下の列について、`a ≤ 下極限 ≤ 上極限 ≤ b`。 -/
theorem boundedSequence_liminf_limsup_bounds_necSuf (a b : α)
    (ha : ∀ L, a ≤ u L) (hb : ∀ L, u L ≤ b) :
    a ≤ boundedSequenceLiminf u ∧ boundedSequenceLiminf u ≤ boundedSequenceLimsup u ∧
      boundedSequenceLimsup u ≤ b := by
  -- 尾部は空でなく、a で下に、b で上に有界。
  have hne : ∀ N, (boundedSequenceTail u N).Nonempty := fun N => ⟨u N, N, le_rfl, rfl⟩
  have hbddA : ∀ N, BddAbove (boundedSequenceTail u N) := by
    intro N
    refine ⟨b, ?_⟩
    rintro t ⟨L, _, rfl⟩
    exact hb L
  have hbddB : ∀ N, BddBelow (boundedSequenceTail u N) := by
    intro N
    refine ⟨a, ?_⟩
    rintro t ⟨L, _, rfl⟩
    exact ha L
  -- 準備: i_N ≤ u (max N M) ≤ s_M。
  have hcross : ∀ N M, sInf (boundedSequenceTail u N) ≤ sSup (boundedSequenceTail u M) := by
    intro N M
    calc sInf (boundedSequenceTail u N)
        ≤ u (max N M) := csInf_le (hbddB N) ⟨max N M, le_max_left N M, rfl⟩
      _ ≤ sSup (boundedSequenceTail u M) := le_csSup (hbddA M) ⟨max N M, le_max_right N M, rfl⟩
  -- 準備: a ≤ i_N と s_N ≤ b。
  have hinf : ∀ N, a ≤ sInf (boundedSequenceTail u N) := by
    intro N
    refine le_csInf (hne N) ?_
    rintro t ⟨L, _, rfl⟩
    exact ha L
  have hsup : ∀ N, sSup (boundedSequenceTail u N) ≤ b := by
    intro N
    refine csSup_le (hne N) ?_
    rintro t ⟨L, _, rfl⟩
    exact hb L
  -- {s_N} と {i_N} は空でなく、それぞれ a で下に、b で上に有界。
  have hSne : (boundedSequenceTailSupSet u).Nonempty := ⟨_, 1, le_rfl, rfl⟩
  have hIne : (boundedSequenceTailInfSet u).Nonempty := ⟨_, 1, le_rfl, rfl⟩
  have hSbdd : BddBelow (boundedSequenceTailSupSet u) := by
    refine ⟨a, ?_⟩
    rintro s ⟨N, _, rfl⟩
    exact (hinf N).trans (hcross N N)
  have hIbdd : BddAbove (boundedSequenceTailInfSet u) := by
    refine ⟨b, ?_⟩
    rintro i ⟨N, _, rfl⟩
    exact (hcross N N).trans (hsup N)
  -- 準備: 下極限 ≤ 上極限。
  have h2 : boundedSequenceLiminf u ≤ boundedSequenceLimsup u := by
    refine le_csInf hSne ?_
    rintro s ⟨M, _, rfl⟩
    refine csSup_le hIne ?_
    rintro i ⟨N, _, rfl⟩
    exact hcross N M
  have h1 : sInf (boundedSequenceTail u 1) ≤ boundedSequenceLiminf u :=
    le_csSup hIbdd ⟨1, le_rfl, rfl⟩
  have h3 : boundedSequenceLimsup u ≤ sSup (boundedSequenceTail u 1) :=
    csInf_le hSbdd ⟨1, le_rfl, rfl⟩
  exact ⟨(hinf 1).trans h1, h2, h3.trans (hsup 1)⟩

end Ising2DLambda.NecSuf.ThermodynamicLimit
