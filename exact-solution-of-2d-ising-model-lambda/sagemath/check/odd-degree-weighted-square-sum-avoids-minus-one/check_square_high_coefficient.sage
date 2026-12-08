# 対象ラベル: claim_odd_degree_weighted_square_sum_avoids_minus_one
# m >= n の背理の段で平方の番号 2m の係数が零である等号を QQ[t] で検算する。
import os
import sys
load(os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), '_coefficient_cases.sage'))

for c, g in cases:
    n = max([1] + [h.degree() + 1 for h in g])
    for m in range(n, n+4):
        left = QQ(0) + sum((c[i] * ac(g[i] * g[i], 2*m) for i in range(len(c))), QQ(0))
        right = QQ(0) + sum((c[i] * QQ(0) for i in range(len(c))), QQ(0))
        assert left == right, (c, g, m, n)
print('RESULT: PASS')
