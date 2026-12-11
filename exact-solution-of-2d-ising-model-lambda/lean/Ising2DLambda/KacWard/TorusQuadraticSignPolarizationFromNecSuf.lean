/-
「巻き付き二次符号の積と交差形式」の導出版: 具体版 `torusQuadraticSign_polarization` を、
必要十分版 `quadraticSign_polarization_necSuf` の `R = Bool`（`add = xor`・`mul = &&`）、
`α = !a`・`β = !b`、`M = ℤ`・`σ = parityToSign` への特殊化として得る。
右端は `parityToSign_xor_and` で整数の指数へ書き換える。
-/
import Ising2DLambda.KacWard.TorusQuadraticSignPolarization
import Ising2DLambda.NecSuf.KacWard.QuadraticSignPolarization

namespace Ising2DLambda.KacWard

/-- 指数の式鎖の必要十分版を `R = Bool`（`add = xor`・`mul = &&`）、`α = !a`・`β = !b` へ特殊化する。 -/
theorem torusQuadraticParity_polarization_from_necSuf (s : SpinStructure) (h₁ v₁ h₂ v₂ : Bool) :
    torusQuadraticParity s.1 s.2 (xor h₁ h₂) (xor v₁ v₂) =
      xor (xor (torusQuadraticParity s.1 s.2 h₁ v₁) (torusQuadraticParity s.1 s.2 h₂ v₂))
        (xor (h₁ && v₂) (h₂ && v₁)) := by
  obtain ⟨a, b⟩ := s
  exact NecSuf.KacWard.quadraticForm_polarization_necSuf xor (· && ·)
    Bool.xor_comm Bool.xor_assoc Bool.and_xor_distrib_left Bool.and_xor_distrib_right
    (!a) (!b) h₁ v₁ h₂ v₂

theorem torusQuadraticSign_polarization_from_necSuf (s : SpinStructure) (h₁ v₁ h₂ v₂ : Bool) :
    torusQuadraticSign s.1 s.2 (xor h₁ h₂) (xor v₁ v₂) =
      torusQuadraticSign s.1 s.2 h₁ v₁ * torusQuadraticSign s.1 s.2 h₂ v₂ *
        (-1 : ℤ) ^ (h₁.toNat * v₂.toNat + h₂.toNat * v₁.toNat) := by
  obtain ⟨a, b⟩ := s
  have key := NecSuf.KacWard.quadraticSign_polarization_necSuf (M := ℤ) xor (· && ·)
    Bool.xor_comm Bool.xor_assoc Bool.and_xor_distrib_left Bool.and_xor_distrib_right
    parityToSign parityToSign_xor (!a) (!b) h₁ v₁ h₂ v₂
  rw [← parityToSign_xor_and]
  exact key

end Ising2DLambda.KacWard
