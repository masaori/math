/- 具体版が必要十分版の特殊化として得られることの導出。
頂点ごとの横断数の分解を、必要十分版 `opposite_bool_unordered_pairs_card_necSuf` を
訪問の添字の全体、活性「頂点 `v` での直進」、二値「縦向きか」へ適用して得る。 -/
import Ising2DLambda.KacWard.VertexCrossingFactorization
import Ising2DLambda.NecSuf.KacWard.VertexCrossingFactorization

namespace Ising2DLambda.KacWard

open Ising2DLambda.NecSuf.KacWard

/-- `claim_vertex_crossing_number_factorization` を必要十分版から導く。 -/
theorem vertex_crossing_number_factorization_from_necSuf {m : ℕ} {V : Type}
    [DecidableEq V] (vertex : Fin m → V) (visit : Fin m → LocalVisit) (v : V) :
    (((Finset.univ ×ˢ Finset.univ).filter fun p : Fin m × Fin m =>
        p.1 < p.2 ∧ IndexCrossing vertex visit p.1 p.2).filter
          fun p => vertex p.1 = v).card
      = (Finset.univ.filter fun k : Fin m => vertex k = v ∧
          (visit k).turn = .straight ∧ (visit k).vertical = false).card
        * (Finset.univ.filter fun k : Fin m => vertex k = v ∧
          (visit k).turn = .straight ∧ (visit k).vertical = true).card := by
  -- 横断の対を、二つの訪問がともに頂点 `v` での直進で、向きの二値が異なる順序なし対へ書き換える
  -- （具体版と同じ手順）。
  have hCD : (((Finset.univ ×ˢ Finset.univ).filter fun p : Fin m × Fin m =>
        p.1 < p.2 ∧ IndexCrossing vertex visit p.1 p.2).filter
          fun p => vertex p.1 = v) =
      (Finset.univ ×ˢ Finset.univ).filter fun p : Fin m × Fin m =>
        p.1 < p.2 ∧ (vertex p.1 = v ∧ (visit p.1).turn = .straight) ∧
          (vertex p.2 = v ∧ (visit p.2).turn = .straight) ∧
          (visit p.1).vertical ≠ (visit p.2).vertical := by
    ext p
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and,
      IndexCrossing, TransverseCrossing]
    constructor
    · rintro ⟨⟨hlt, hvtx, hs₁, hs₂, haxis⟩, hv⟩
      exact ⟨hlt, ⟨hv, hs₁⟩, ⟨hvtx ▸ hv, hs₂⟩, haxis⟩
    · rintro ⟨hlt, ⟨hv₁, hs₁⟩, ⟨hv₂, hs₂⟩, haxis⟩
      exact ⟨⟨hlt, hv₁.trans hv₂.symm, hs₁, hs₂, haxis⟩, hv₁⟩
  rw [hCD]
  -- 必要十分版を、活性「頂点 `v` での直進」と二値「縦向きか」へ適用する。
  have h := opposite_bool_unordered_pairs_card_necSuf (Finset.univ : Finset (Fin m))
    (fun k => vertex k = v ∧ (visit k).turn = .straight) (fun k => (visit k).vertical)
  simpa only [and_assoc] using h

end Ising2DLambda.KacWard
