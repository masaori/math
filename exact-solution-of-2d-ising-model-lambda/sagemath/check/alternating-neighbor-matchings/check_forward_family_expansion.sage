# 対象ラベル: claim_alternating_neighbor_matchings
# 第一の族の定義を、隣接点写像による集合へ開く。
from pathlib import Path
import sys

if '_anm_cases' not in globals():
    _anm_source = Path(globals().get('__file__', sys.argv[0])).resolve()
    if not (_anm_source.parent / '_prelude.sage').is_file():
        _anm_source = Path(sys.argv[0]).resolve()
    load(str(_anm_source.parent / '_prelude.sage'))

for case in _anm_cases:
    family = _anm_neighbor_pairs(case.J, case.sigma, case.inverse, case.C)
    expanded = frozenset(frozenset((i, case.sigma[i] if i in case.C else case.inverse[i])) for i in case.J)
    assert family == expanded, (case,)
_anm_record('forward_family_expansion', len(_anm_cases), 747, 'equalities')
