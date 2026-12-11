import Ising2DLambda.KacWard.TwistedModeSets
import Ising2DLambda.NecSuf.KacWard.TwistedModeSets

namespace Ising2DLambda.KacWard

open Ising2DLambda.AlgebraicEigenvalue

theorem twistedModes_subset_doubleRoots_from_necSuf (L : ℕ) (s : SpinStructure) :
    horizontalTwistedModes L s ∪ verticalTwistedModes L s ⊆ RootOfUnity (2 * L) := by
  intro z hz
  have hpow : z ^ L = (-1) ^ 0 ∨ z ^ L = (-1) ^ 1 := by
    rcases hz with hz | hz
    · unfold horizontalTwistedModes at hz
      cases h : s.1 <;> simp [h] at hz
      · exact Or.inl (by simpa using hz)
      · exact Or.inr (by simpa using hz)
    · unfold verticalTwistedModes at hz
      cases h : s.2 <;> simp [h] at hz
      · exact Or.inl (by simpa using hz)
      · exact Or.inr (by simpa using hz)
  change z ^ (2 * L) = 1
  rcases hpow with h | h
  · exact Ising2DLambda.NecSuf.KacWard.twistedPow_mem_doubleRoots_of_signPow_necSuf z L 0 h
  · exact Ising2DLambda.NecSuf.KacWard.twistedPow_mem_doubleRoots_of_signPow_necSuf z L 1 h

end Ising2DLambda.KacWard
