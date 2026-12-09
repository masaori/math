# 対象ラベル: claim_matching_pair_permutation
# 本文の行: upsilon[upsilon[i]] == i
# 帰属: 有限番号集合。整数と集合の厳密比較。
from pathlib import Path
_perm_dir = next(d / 'exact-solution-of-2d-ising-model-lambda/sagemath/check/matching-pair-permutation' for d in (Path.cwd(), *Path.cwd().parents) if (d / 'exact-solution-of-2d-ising-model-lambda/sagemath/check/matching-pair-permutation').is_dir())
load(str(_perm_dir / 'construction.sage'))
for tau, upsilon, p, q, i in SECOND_ROWS:
    C = color(tau, p)
    assert upsilon[upsilon[i]] == i
print('RESULT: PASS second_left_cancel', len(SECOND_ROWS))
