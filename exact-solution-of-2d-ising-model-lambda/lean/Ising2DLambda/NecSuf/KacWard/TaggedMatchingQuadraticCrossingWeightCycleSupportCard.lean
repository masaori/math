/-
「非零項の位相は補辺の二次符号と短い対の横断数に等しい」（`claim_tagged_matching_quadratic_crossing_weight`）の必要十分版のうち、
本文の台の非交和の段（`|P| = Σ_Y k_Y`）。一般の添字と無向辺の型で述べる。
-/
import Mathlib.Tactic

namespace Ising2DLambda.NecSuf.KacWard

open Finset

/-- 本文の台の非交和の段。閉路 i の第 r 辺の台 base(i, r) が添字の非交和の上で単射で、像が補辺 P なら、
`|P| = Σ_i k_i`。単射性は各閉路の辺が相異なることと相異なる閉路の台が交わらないことを合わせたもの。 -/
theorem cycle_support_card_necSuf {κ E : Type*} [DecidableEq E]
    (s : Finset κ) (k : κ → ℕ)
    (base : (Σ _ : κ, ℕ) → E) (P : Finset E)
    (hinj : Set.InjOn base ↑(s.sigma fun i => Finset.range (k i)))
    (himage : (s.sigma fun i => Finset.range (k i)).image base = P) :
    P.card = ∑ i ∈ s, k i := by
  calc
    P.card = ((s.sigma fun i => Finset.range (k i)).image base).card := by rw [himage]
    _ = (s.sigma fun i => Finset.range (k i)).card := Finset.card_image_of_injOn hinj
    _ = ∑ i ∈ s, (Finset.range (k i)).card := Finset.card_sigma _ _
    _ = ∑ i ∈ s, k i := Finset.sum_congr rfl fun i _ => Finset.card_range (k i)

end Ising2DLambda.NecSuf.KacWard
