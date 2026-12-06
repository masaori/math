import Ising2DLambda.AlgebraicEigenvalue.MatchingPairReverseColor
import Ising2DLambda.AlgebraicEigenvalue.MatchingPairPermutation

namespace Ising2DLambda.AlgebraicEigenvalue
variable {J : Type*} [Fintype J] [LinearOrder J]
open Classical

/-- 復元した二つの相手写像で色に応じて進むと元の置換になる。 -/
theorem recoveredMatchingPair_permutation_eq (σ : Equiv.Perm J)
    (heven : ∀ i, Even (finitePermutationOrbitLength σ i)) :
    matchingPairPermutation (recoveredFirstInvolution σ heven)
      (recoveredSecondInvolution σ heven) = σ := by
  apply Equiv.ext
  intro i
  let τ := recoveredFirstInvolution σ heven
  let υ := recoveredSecondInvolution σ heven
  let C := finitePermutationEvenColor σ
  have hmatching := alternatingNeighbor_matchings σ C
    (finitePermutationEvenColor_alternates σ heven)
  have hcolor : i ∈ matchingPairColor τ υ ↔ i ∈ finitePermutationEvenColor σ :=
    recoveredMatchingPair_color_eq σ heven i
  by_cases hi : i ∈ finitePermutationEvenColor σ
  · have hpair : i ∈ matchingPairColor τ υ := hcolor.mpr hi
    obtain ⟨p, hp, hunique⟩ := hmatching.1.2 i
    have hτpair : ({i, τ.val i} : Set J) ∈ alternatingNeighborPairs σ C :=
      ⟨i, rfl⟩
    have hσpair : ({i, σ i} : Set J) ∈ alternatingNeighborPairs σ C := by
      refine ⟨i, ?_⟩
      simp [alternatingNeighbor, C, hi]
    have hpairs : ({i, τ.val i} : Set J) = {i, σ i} :=
      (hunique _ ⟨hτpair, by simp⟩).trans
        (hunique _ ⟨hσpair, by simp⟩).symm
    have hmate : τ.val i = σ i := by
      have hm : τ.val i ∈ ({i, σ i} : Set J) := by rw [← hpairs]; simp
      rcases Set.mem_insert_iff.mp hm with hfixed | hnext
      · exact (τ.property.1 i hfixed).elim
      · exact Set.mem_singleton_iff.mp hnext
    calc
      matchingPairPermutation τ υ i = τ.val i := by
        simp [matchingPairPermutation, matchingPairSuccessor, hpair]
      _ = σ i := hmate
  · have hpair : i ∉ matchingPairColor τ υ := fun h => hi (hcolor.mp h)
    obtain ⟨p, hp, hunique⟩ := hmatching.2.2 i
    have hυpair : ({i, υ.val i} : Set J) ∈ alternatingNeighborPairs σ.symm C :=
      ⟨i, rfl⟩
    have hσpair : ({i, σ i} : Set J) ∈ alternatingNeighborPairs σ.symm C := by
      refine ⟨i, ?_⟩
      simp [alternatingNeighbor, C, hi]
    have hpairs : ({i, υ.val i} : Set J) = {i, σ i} :=
      (hunique _ ⟨hυpair, by simp⟩).trans
        (hunique _ ⟨hσpair, by simp⟩).symm
    have hmate : υ.val i = σ i := by
      have hm : υ.val i ∈ ({i, σ i} : Set J) := by rw [← hpairs]; simp
      rcases Set.mem_insert_iff.mp hm with hfixed | hnext
      · exact (υ.property.1 i hfixed).elim
      · exact Set.mem_singleton_iff.mp hnext
    calc
      matchingPairPermutation τ υ i = υ.val i := by
        simp [matchingPairPermutation, matchingPairSuccessor, hpair]
      _ = σ i := hmate

end Ising2DLambda.AlgebraicEigenvalue
