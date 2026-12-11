import Ising2DLambda.AlgebraicEigenvalue.MatchingPairFirstEnumeration
import Ising2DLambda.AlgebraicEigenvalue.MatchingPairSecondColoring

namespace Ising2DLambda.AlgebraicEigenvalue

open scoped Classical

variable {J : Type*} [Fintype J] [LinearOrder J]

/-- The actual second-color word enumerates the second matching's ascending
pairs and recovers its oriented endpoint word. -/
theorem matchingPairSecondEnumeration (τ υ : FixedPointFreeInvolution J)
    (w : List J) (hw : w.Nodup)
    (hcolor : ∀ i : J, i ∈ w ↔ i ∈ matchingPairColor τ υ) :
    let C := matchingPairColor τ υ
    let w₂ := w.map τ.val
    let l := w₂.map (concreteAscendingMatePair υ.val)
    IsMatchingEnumeration (involutionToPerfectMatching υ) l ∧
      l.flatMap (fun p => if p.1 ∉ C then [p.1, p.2] else [p.2, p.1]) =
        w₂.flatMap (fun i => [i, υ.val i]) := by
  classical
  dsimp
  let C := matchingPairColor τ υ
  let S : Finset J := Finset.univ.filter (· ∉ C)
  have hinj : Function.Injective τ.val := (τ.property.2).injective
  have hw₂ : (w.map τ.val).Nodup := hw.map hinj
  have hcolor₂ (i : J) : i ∈ w.map τ.val ↔ i ∉ C := by
    constructor
    · intro him
      obtain ⟨j, hj, rfl⟩ := List.mem_map.mp him
      intro hmate
      exact ((matchingPairColor_alternates τ υ j).mp hmate) ((hcolor j).mp hj)
    · intro hi
      have hmate : τ.val i ∈ C := (matchingPairColor_alternates τ υ i).mpr hi
      exact List.mem_map.mpr ⟨τ.val i, (hcolor _).mpr hmate, τ.property.2 i⟩
  have hflip (i : J) : υ.val i ∉ C ↔ i ∈ C := by
    simpa [C] using not_congr (matchingPairSecondColor_alternates τ υ i)
  have hchoose (i : J) (hi : i ∉ C) :
      (if (concreteAscendingMatePair υ.val i).1 ∉ C then
        (concreteAscendingMatePair υ.val i).1 else (concreteAscendingMatePair υ.val i).2) = i := by
    by_cases hlt : i < υ.val i
    · simp [concreteAscendingMatePair, hlt, hi]
    · have hmate : υ.val i ∈ C := by
        by_contra h
        exact hi ((hflip i).mp h)
      simp [concreteAscendingMatePair, hlt, hmate]
  constructor
  · constructor
    · apply hw₂.map_on
      intro i hi j hj he
      have hiC := (hcolor₂ i).mp hi
      have hjC := (hcolor₂ j).mp hj
      calc
        i = (if (concreteAscendingMatePair υ.val i).1 ∉ C then
          (concreteAscendingMatePair υ.val i).1 else (concreteAscendingMatePair υ.val i).2) :=
            (hchoose i hiC).symm
        _ = (if (concreteAscendingMatePair υ.val j).1 ∉ C then
          (concreteAscendingMatePair υ.val j).1 else (concreteAscendingMatePair υ.val j).2) := by rw [he]
        _ = j := hchoose j hjC
    · intro p
      have hmem : p ∈ (w.map τ.val).map (concreteAscendingMatePair υ.val) ↔
          p ∈ S.image (concreteAscendingMatePair υ.val) := by
        constructor
        · intro hp
          obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hp
          exact Finset.mem_image.mpr ⟨i, by simpa [S] using (hcolor₂ i).mp hi, rfl⟩
        · intro hp
          obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hp
          exact List.mem_map.mpr ⟨i, (hcolor₂ i).mpr (by simpa [S] using hi), rfl⟩
      rw [hmem]
      constructor
      · intro hp
        obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hp
        by_cases hlt : i < υ.val i
        · refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_, ?_⟩
          · simpa [concreteAscendingMatePair, hlt]
          · simpa only [involutionToPerfectMatching, involutionPairs,
              Set.mem_setOf_eq, concreteAscendingMatePair, if_pos hlt] using
              (show ∃ j : J, ({i, υ.val i} : Set J) = {j, υ.val j} from ⟨i, rfl⟩)
        · have hgt : υ.val i < i := lt_of_le_of_ne (le_of_not_gt hlt) (υ.property.1 i)
          refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_, ?_⟩
          · simpa [concreteAscendingMatePair, hlt] using hgt
          · simpa only [involutionToPerfectMatching, involutionPairs,
              Set.mem_setOf_eq, concreteAscendingMatePair, if_neg hlt] using
              (show ∃ j : J, ({υ.val i, i} : Set J) = {j, υ.val j} from
                ⟨υ.val i, by rw [υ.property.2 i]⟩)
      · intro hp
        obtain ⟨_, hlt, hpair⟩ := Finset.mem_filter.mp hp
        change ∃ i : J, ({p.1, p.2} : Set J) = {i, υ.val i} at hpair
        obtain ⟨i, hi⟩ := hpair
        rcases Set.pair_eq_pair_iff.mp hi with h | h
        · have hm : υ.val p.1 = p.2 := by simpa [h.1, h.2]
          by_cases hs : p.1 ∈ S
          · refine Finset.mem_image.mpr ⟨p.1, hs, ?_⟩
            simp [concreteAscendingMatePair, hm, hlt]
          · have hs2 : p.2 ∈ S := by simpa [S, hm] using (hflip p.1).mpr (by simpa [S] using hs)
            refine Finset.mem_image.mpr ⟨p.2, hs2, ?_⟩
            have hm2 : υ.val p.2 = p.1 := by rw [← hm, υ.property.2]
            simp [concreteAscendingMatePair, hm2, not_lt.mpr hlt.le]
        · have hm : υ.val p.1 = p.2 := by
            calc
              υ.val p.1 = υ.val (υ.val i) := by rw [h.1]
              _ = i := υ.property.2 i
              _ = p.2 := h.2.symm
          by_cases hs : p.1 ∈ S
          · refine Finset.mem_image.mpr ⟨p.1, hs, ?_⟩
            simp [concreteAscendingMatePair, hm, hlt]
          · have hs2 : p.2 ∈ S := by simpa [S, hm] using (hflip p.1).mpr (by simpa [S] using hs)
            refine Finset.mem_image.mpr ⟨p.2, hs2, ?_⟩
            have hm2 : υ.val p.2 = p.1 := by rw [← hm, υ.property.2]
            simp [concreteAscendingMatePair, hm2, not_lt.mpr hlt.le]
  · rw [List.flatMap_map]
    apply List.flatMap_congr
    intro i hi
    have hiC : i ∉ C := (hcolor₂ i).mp hi
    by_cases hlt : i < υ.val i
    · simp [C, concreteAscendingMatePair, hlt, hiC]
    · have hmate : υ.val i ∈ C := by
        by_contra h
        exact hiC ((hflip i).mp h)
      simp [C, concreteAscendingMatePair, hlt, hmate]

end Ising2DLambda.AlgebraicEigenvalue
