import Ising2DLambda.KacWard.WalkDirectionDifference

namespace Ising2DLambda.KacWard

/-- `def_closed_walk_rotation_number` の定義の中身。本文は「循環総回転数は 4 の倍数である」
（`claim_cyclic_total_turning_multiple_of_four`）を引いてから `rot(γ) := t∘(γ)/4` と置き、
`t∘(γ) = 4 rot(γ)` を述べる。その整数と等式を組で持つ。 -/
def closedWalkRotationNumberWithSpec {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) :
    {k : ℤ // 4 * k = cyclicTotalTurning γ hγ} :=
  ⟨cyclicTotalTurning γ hγ / 4,
    Int.mul_ediv_cancel' (four_dvd_cyclicTotalTurning γ hγ)⟩

/-- `def_closed_walk_rotation_number` for an actual closed nonbacktracking walk. -/
def closedWalkRotationNumber {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) : ℤ :=
  (closedWalkRotationNumberWithSpec γ hγ).1

theorem four_mul_closedWalkRotationNumber {L m : ℕ} [NeZero L]
    (γ : Fin (m + 1) → OrientedEdge L)
    (hγ : closedNonbacktrackingWalk γ) :
    4 * closedWalkRotationNumber γ hγ = cyclicTotalTurning γ hγ :=
  (closedWalkRotationNumberWithSpec γ hγ).2

end Ising2DLambda.KacWard
