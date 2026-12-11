/-
「活動点への二つの相手写像の制限は置換である」の必要十分版。
相手写像が活動点を保つことと、相手写像が対合であることだけを使う。
-/
import Ising2DLambda.NecSuf.KacWard.TaggedDifferenceActiveVertices

namespace Ising2DLambda.NecSuf.KacWard

open Ising2DLambda.NecSuf.AlgebraicEigenvalue
  (PerfectMatching perfectMatchingMate perfectMatchingMate_involutive)

variable {J : Type*}

noncomputable def activeMate (D R : PerfectMatching J) (T : Set (Set J))
    (M : PerfectMatching J)
    (hM : ∀ i ∈ activeVertices D R T,
      perfectMatchingMate M i ∈ activeVertices D R T) :
    Equiv.Perm {i : J // i ∈ activeVertices D R T} where
  toFun i := ⟨perfectMatchingMate M i.1, hM i.1 i.2⟩
  invFun i := ⟨perfectMatchingMate M i.1, hM i.1 i.2⟩
  left_inv i := Subtype.ext (perfectMatchingMate_involutive M i.1)
  right_inv i := Subtype.ext (perfectMatchingMate_involutive M i.1)

end Ising2DLambda.NecSuf.KacWard
