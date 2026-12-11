import Mathlib.Data.Finset.Basic

namespace Ising2DLambda.NecSuf.KacWard

/-- The local source equality of a short pair makes a step after reversal.
    Only the endpoint interchange and involution laws are needed. -/
theorem shortPair_successor {J V : Type*}
    (reverse : J → J) (source target : J → V)
    (next : J → J → Prop)
    -- claim_reversal_is_involution: 段 3 で ι(ι(g)) を g に戻すのに要る。
    (hreverse : ∀ e, reverse (reverse e) = e)
    -- def_edge_reversal と def_oriented_edge_endpoints: 段 2 の tgt(ι(g)) = src(g) に要る。
    (htarget : ∀ e, target (reverse e) = source e)
    -- def_nonbacktracking_successors: 結論を開くのに要る。
    (hnext : ∀ e f, next e f ↔ target e = source f ∧ f ≠ reverse e)
    -- claim_tagged_matching_nonzero_support の短い対の結論（始点が等しく相異なる）。
    (g f : J) (hsource : source f = source g) (hne : f ≠ g) :
    next (reverse g) f := by
  apply (hnext (reverse g) f).2
  constructor
  · calc
      target (reverse g) = source g := htarget g
      _ = source f := hsource.symm
  · rw [hreverse]
    exact hne

end Ising2DLambda.NecSuf.KacWard
