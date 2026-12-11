/- 具体版が必要十分版の整数格子上の二つの反復横断階段への特殊化であることの導出。 -/
import Ising2DLambda.KacWard.ParallelSeparatedStaircases
import Ising2DLambda.NecSuf.KacWard.ParallelSeparatedStaircases

namespace Ising2DLambda.KacWard

/-- `claim_parallel_separated_staircases_disjoint` を必要十分版から導いたもの。 -/
theorem parallelSeparatedIteratedTransverseStaircases_ne_from_necSuf
    (wh wv : ℤ) (hwind : (wh, wv) ≠ (0, 0))
    (leftBase rightBase : ℤ × ℤ) (t t' s s' : ℕ)
    (ht : 1 ≤ t) (ht' : 1 ≤ t')
    (hs : s ≤ t * (wh.natAbs + wv.natAbs))
    (hs' : s' ≤ t' * (wh.natAbs + wv.natAbs))
    (hseparated :
      |windingParallelCoordinate wv wh leftBase -
        windingParallelCoordinate wv wh rightBase| > |wh * wv|) :
    iteratedTransverseStaircase wh wv leftBase s ≠
      iteratedTransverseStaircase wh wv rightBase s' :=
  by
  have hwidth : max 0 (wh * wv) - min 0 (wh * wv) = |wh * wv| := by
    simpa using (max_sub_min_eq_abs (0 : ℤ) (wh * wv))
  exact NecSuf.KacWard.separated_bases_bounded_families_disjoint_necSuf
    (fun _ : Unit => iteratedTransverseStaircase wh wv leftBase s)
    (fun _ : Unit => iteratedTransverseStaircase wh wv rightBase s')
    (windingParallelCoordinate wv wh) leftBase rightBase (min 0 (wh * wv)) (max 0 (wh * wv))
    (fun _ => iteratedTransverseStaircase_parallel_width_bound wh wv leftBase hwind s)
    (fun _ => iteratedTransverseStaircase_parallel_width_bound wh wv rightBase hwind s')
    (by rw [hwidth]; exact hseparated) () ()

end Ising2DLambda.KacWard
