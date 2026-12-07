import Ising2DLambda.AlgebraicEigenvalue.QbarEigenspace

namespace Ising2DLambda.AlgebraicEigenvalue

open Ising2DLambda.TransferMatrix

variable (L : ℕ) [NeZero L]

noncomputable def qbarZeroVector : QbarRowVector L := fun _ => 0

def IsQbarEigenvector (A : QbarRowMatrix L) (z : Qbar) (v : QbarRowVector L) : Prop :=
  qbarAction L A v = qbarVectorSmul L z v ∧ v ≠ qbarZeroVector L

def IsQbarEigenvalue (A : QbarRowMatrix L) (z : Qbar) : Prop :=
  ∃ v : QbarRowVector L, IsQbarEigenvector L A z v

noncomputable def qbarVectorAdd (v w : QbarRowVector L) : QbarRowVector L :=
  fun τ => v τ + w τ

end Ising2DLambda.AlgebraicEigenvalue
