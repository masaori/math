# 対象ラベル: claim_alternating_neighbor_matchings
# 第一の隣接点写像を tau と略した式へ移す。
from pathlib import Path
import sys

if '_anm_cases' not in globals():
    _anm_source = Path(globals().get('__file__', sys.argv[0])).resolve()
    if not (_anm_source.parent / '_prelude.sage').is_file():
        _anm_source = Path(sys.argv[0]).resolve()
    load(str(_anm_source.parent / '_prelude.sage'))

for case in _anm_cases:
    expanded = frozenset(frozenset((i, case.sigma[i] if i in case.C else case.inverse[i])) for i in case.J)
    abbreviated = frozenset(frozenset((i, case.tau[i])) for i in case.J)
    assert expanded == abbreviated, (case,)
_anm_record('forward_family_abbreviation', len(_anm_cases), 747, 'equalities')
