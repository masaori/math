/-
列が定める下組の必要十分版の定義。

加法は `Add X` で足り、`Zero X` は `0 ≤ ε` を述べる名前としてだけ要る。
下組の定義は具体版と同じ形（∃ ε, 0 ≤ ε ∧ ε ≠ 0 ∧ ∃ N ≥ 1 ∀ L ≥ N, μ + ε ≤ l L）で置く。
-/
import Mathlib.Data.Set.Defs
import Mathlib.Data.Nat.Notation

namespace Ising2DLambda.NecSuf.ThermodynamicLimit

variable {X : Type*} [Add X] [Zero X]

/-- 関係 `le` と列 `l` が定める下組（具体版 `rationalLogOrderSequenceLowerSet` と同じ形）。 -/
def lowerSetOfSequence (le : X → X → Prop) (l : ℕ → X) : Set X :=
  { μ | ∃ ε : X, le 0 ε ∧ ε ≠ 0 ∧ ∃ N : ℕ, 1 ≤ N ∧ ∀ L : ℕ, N ≤ L → le (μ + ε) (l L) }

end Ising2DLambda.NecSuf.ThermodynamicLimit
