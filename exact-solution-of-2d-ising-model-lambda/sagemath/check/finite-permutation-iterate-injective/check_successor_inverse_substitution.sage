# 対象ラベル: claim_finite_permutation_iterate_injective
# 帰納法の仮定による像の等式を逆置換へ代入する。
from pathlib import Path
import sys

if '_fpi_perms' not in globals():
    _fpi_source = Path(globals().get('__file__', sys.argv[0])).resolve()
    if not (_fpi_source.parent / '_prelude.sage').is_file():
        _fpi_source = Path(sys.argv[0]).resolve()
    load(str(_fpi_source.parent / '_prelude.sage'))

def _fpi_rows():
    for f, n, i, j in _fpi_inputs(True, True):
        assert _fpi_iter(f, n, f[i]) == _fpi_iter(f, n, f[j])
        assert f[i] == f[j]
        inverse = {image: point for point, image in f.items()}
        yield inverse[f[i]], inverse[f[j]]

_fpi_check('successor_inverse_substitution', _fpi_rows(), 45351, False)
