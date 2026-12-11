import Ising2DLambda.NecSuf.KacWard.ProjectedClosedEdgeCycleCore

namespace Ising2DLambda.NecSuf.KacWard

open Ising2DLambda.NecSuf.AlgebraicEigenvalue
attribute [local instance] Classical.propDecidable

variable {J : Type*} [Fintype J]

/-- 本文の局所の段: 活動点 `e` の短い相手 `mate e` は `Next(ι(e))` に入る。
`e` を含む `D` の昇順対 `(g, f)`（`claim_perfect_matching_enumeration_complete`）は、
`{g, f} = {e, mate e}`（相手の相手は自分）なので短い標識を持つ
（`claim_tagged_symmetric_difference_active_vertices`）。`(g, f) = (e, mate e)` なら
`claim_tagged_short_pair_successor`、`(g, f) = (mate e, e)` なら始点の共有と相異
（`claim_tagged_matching_nonzero_support`）と `tgt(ι(e)) = src(e)`（`claim_terminal_matrix_entries`）と
非後退の後続の定義から従う。 -/
theorem shortMate_next_necSuf {E X : Type*} (rev mate : E → E) (src tgt : E → X)
    (nextE : E → E → Prop)
    (hnextdef : ∀ a b, nextE a b ↔ tgt a = src b ∧ b ≠ rev a)
    (hrev : Function.Involutive rev) (htgt : ∀ e, tgt (rev e) = src e)
    (hmateinv : Function.Involutive mate)
    (pairD : E → E → Prop) (hcover : ∀ e, ∃ g f, pairD g f ∧ (e = g ∨ e = f))
    (hpairmate : ∀ g f, pairD g f → mate g = f)
    (ShSet : Set E → Prop) (Ppair : E → E → Prop)
    (hiff : ∀ g f, pairD g f → (ShSet {g, f} ↔ Ppair g f))
    (hsucc : ∀ g f, Ppair g f → nextE (rev g) f)
    (hsupp : ∀ g f, Ppair g f → src f = src g ∧ f ≠ g)
    (e : E) (hactive : ShSet {e, mate e}) :
    nextE (rev e) (mate e) := by
  obtain ⟨g, f, hpair, hcov⟩ := hcover e
  have hmate : mate g = f := hpairmate g f hpair
  have hback : mate f = g := by rw [← hmate]; exact hmateinv g
  have hset : ({g, f} : Set E) = {e, mate e} := by
    rcases hcov with rfl | rfl
    · rw [hmate]
    · rw [hback, Set.pair_comm]
  have hP : Ppair g f := (hiff g f hpair).mp (hset ▸ hactive)
  rcases hcov with rfl | rfl
  · rw [hmate]
    exact hsucc _ f hP
  · rw [hback]
    obtain ⟨hsrc, hne⟩ := hsupp g _ hP
    refine (hnextdef _ _).mpr ⟨?_, ?_⟩
    · rw [htgt, hsrc]
    · rw [hrev]
      exact hne.symm

/-- 本文の主張。帰還等式（`claim_projected_edge_cycle_closure` の必要十分版の核）、
偶数番目の点が第一色であること、局所の段（`shortMate_next_necSuf`）をこの中で辿る。 -/
theorem projectedCycle_nonbacktracking {E X : Type*}
    (σ : Equiv.Perm J) (τ υ : J → J)
    (C : J → Prop) (hflip : ∀ j, C (σ j) ↔ ¬ C j)
    (hsecond : ∀ j, ¬ C j → σ j = υ j)
    (hfirst : ∀ j, C j → σ j = τ j)
    (reverse : J → J)
    (hreverse : Function.Involutive reverse)
    (hlong : ∀ j, υ j = reverse j)
    -- 辺の側: `J` の点が表す辺、反転、相手、始点と終点、非後退の後続の定義。
    (val : J → E) (rev mate : E → E) (src tgt : E → X) (nextE : E → E → Prop)
    (hreval : ∀ j, val (reverse j) = rev (val j))
    (hτval : ∀ j, val (τ j) = mate (val j))
    (hnextdef : ∀ a b, nextE a b ↔ tgt a = src b ∧ b ≠ rev a)
    (hrev : Function.Involutive rev) (htgt : ∀ e, tgt (rev e) = src e)
    (hmateinv : Function.Involutive mate)
    -- 完全マッチングの昇順対と、短い標識の対。
    (pairD : E → E → Prop) (hcover : ∀ e, ∃ g f, pairD g f ∧ (e = g ∨ e = f))
    (hpairmate : ∀ g f, pairD g f → mate g = f)
    (ShSet : Set E → Prop) (Ppair : E → E → Prop)
    (hiff : ∀ g f, pairD g f → (ShSet {g, f} ↔ Ppair g f))
    (hactive : ∀ j, ShSet {val j, mate (val j)})
    (hsucc : ∀ g f, Ppair g f → nextE (rev g) f)
    (hsupp : ∀ g f, Ppair g f → src f = src g ∧ f ≠ g)
    (i : J) (hi : C i) :
    ∃ k : ℕ, 0 < k ∧ reverse (σ^[2 * k] i) = reverse i ∧
      ∀ r : ℕ, r < k →
        nextE (val (reverse (σ^[2 * r] i)))
          (val (reverse (σ^[2 * (r + 1)] i))) := by
  have hshort (j : J) : nextE (val (reverse j)) (val (τ j)) := by
    rw [hreval, hτval]
    exact shortMate_next_necSuf rev mate src tgt nextE hnextdef hrev htgt hmateinv
      pairD hcover hpairmate ShSet Ppair hiff hsucc hsupp (val j) (hactive j)
  obtain ⟨k, hk, hreturn, hstep⟩ :=
    projectedClosedEdgeCycleCore σ υ C hflip hsecond i hi
  have heven (r : ℕ) : C (σ^[2 * r] i) := by
    induction r with
    | zero => simpa using hi
    | succ r ih =>
      let j := σ^[2 * r] i
      have hodd : ¬ C (σ j) := by
        intro h
        exact (hflip j).mp h ih
      have hnext : C (σ (σ j)) := (hflip (σ j)).mpr hodd
      have hindex : 2 * (r + 1) = 2 + 2 * r := by omega
      rw [hindex, iterate_add_necSuf]
      exact hnext
  refine ⟨k, hk, congrArg reverse hreturn, ?_⟩
  intro r hr
  let e := σ^[2 * r] i
  let f := σ^[2 * r + 1] i
  have hshortMate : τ e = f := by
    have hstep' : σ e = f := by
      change σ (σ^[2 * r] i) = σ^[2 * r + 1] i
      rw [show 2 * r + 1 = 1 + 2 * r by omega, iterate_add_necSuf]
      rfl
    calc
      τ e = σ e := (hfirst e (heven r)).symm
      _ = f := hstep'
  have hlocal := hshort e
  rw [hshortMate] at hlocal
  have hnext : reverse (σ^[2 * (r + 1)] i) = f := by
    rw [← hstep r hr, hlong, hreverse]
  rw [hnext]
  exact hlocal

end Ising2DLambda.NecSuf.KacWard
