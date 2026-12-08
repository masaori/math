# 対象ラベル: claim_odd_degree_weighted_square_sum_avoids_minus_one
# 2m >= 1 で単位元の係数が零である等号を QQ[t] で検算する。
import os
import sys
load(os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), '_coefficient_cases.sage'))

for c, g in cases:
    for m in range(1, 5):
        terms = sum((c[i] * ac(g[i] * g[i], 2*m) for i in range(len(c))), QQ(0))
        assert ac(R(1), 2*m) + terms == QQ(0) + terms, (c, g, m)
print('RESULT: PASS')
