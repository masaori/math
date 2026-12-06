import Ising2DLambda.NecSuf.KacWard.ReferenceMatchingConstantTerm

namespace Ising2DLambda.NecSuf.KacWard

/-- 項の段。符号 C(σ) と、像の上の長い寄与 C(w) の積は一である。 -/
theorem reference_term_necSuf {K R X I : Type*} [CommRing K] [CommRing R] [Fintype I]
    [DecidableEq X] (C : K →+* R) (σ : ℤ) (hσ : σ = 1)
    (P : Finset X) (a : I → X) (ha : Function.Injective a) (hP : P = univ.image a)
    (cond : X → Prop) [DecidablePred cond] (w : X → K) (g : X → R)
    (hcond : ∀ i, cond (a i)) (hw : ∀ i, w (a i) = 1) :
    C (σ : K) * ((-1 : R) ^ (∅ : Finset X).card *
        (∏ x ∈ P \ ∅, C (if cond x then w x else 0)) * (∏ x ∈ (∅ : Finset X), g x)) = 1 := by
  have hlong : ∀ i, C (if cond (a i) then w (a i) else 0) = 1 := fun i => by
    calc
      C (if cond (a i) then w (a i) else 0) = C (w (a i)) := by rw [if_pos (hcond i)]
      _ = C 1 := by rw [hw i]
      _ = 1 := map_one C
  calc
    C (σ : K) * ((-1 : R) ^ (∅ : Finset X).card *
        (∏ x ∈ P \ ∅, C (if cond x then w x else 0)) * (∏ x ∈ (∅ : Finset X), g x)) =
        C (σ : K) * ∏ i : I, C (if cond (a i) then w (a i) else 0) := by
      rw [card_empty, pow_zero, sdiff_empty, prod_empty, one_mul, mul_one, hP,
        prod_image (fun x _ y _ h => ha h)]
    _ = C ((1 : ℤ) : K) * ∏ _i : I, (1 : R) := by
      rw [hσ]
      congr 1
      exact Finset.prod_congr rfl fun i _ => hlong i
    _ = 1 := by simp

end Ising2DLambda.NecSuf.KacWard
