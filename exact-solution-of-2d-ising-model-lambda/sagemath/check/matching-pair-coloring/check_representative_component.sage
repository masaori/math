# 対象ラベル: claim_matching_pair_coloring_alternates
from pathlib import Path
_dir = next(d / 'exact-solution-of-2d-ising-model-lambda/sagemath/check/matching-pair-coloring' for d in (Path.cwd(), *Path.cwd().parents) if (d / 'exact-solution-of-2d-ising-model-lambda/sagemath/check/matching-pair-coloring').is_dir())
load(str(_dir / 'construction.sage'))
for tau, upsilon, p, q, i in ROWS:
    m = minimum(tau,p,i)
    assert component(tau,p,m) == component(tau,p,i)
print('RESULT: PASS representative_component', len(ROWS), 'cases')
