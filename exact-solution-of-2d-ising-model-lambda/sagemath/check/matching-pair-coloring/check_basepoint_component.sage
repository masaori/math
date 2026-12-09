# 対象ラベル: claim_matching_pair_coloring_alternates
from pathlib import Path
_dir = next(d / 'exact-solution-of-2d-ising-model-lambda/sagemath/check/matching-pair-coloring' for d in (Path.cwd(), *Path.cwd().parents) if (d / 'exact-solution-of-2d-ising-model-lambda/sagemath/check/matching-pair-coloring').is_dir())
load(str(_dir / 'construction.sage'))
for tau, upsilon, p, q, i, j in BASEPOINT_ROWS:
    m = minimum(tau,p,i)
    assert component(tau,p,j) == component(tau,p,i)
print('RESULT: PASS basepoint_component', len(BASEPOINT_ROWS), 'cases')
