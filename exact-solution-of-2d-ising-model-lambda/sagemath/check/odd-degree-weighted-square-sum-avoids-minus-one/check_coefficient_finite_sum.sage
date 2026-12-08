# 対象ラベル: claim_odd_degree_weighted_square_sum_avoids_minus_one
# P の係数を単位元と有限和の係数に分ける等号を QQ[t] で検算する。
import os
import sys
load(os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), '_coefficient_cases.sage'))

for c, g in cases:
    P = R(1) + sum((R(c[i]) * g[i] * g[i] for i in range(len(c))), R(0))
    for m in range(1, 5):
        left = ac(P, 2*m)
        right = ac(R(1), 2*m) + sum((ac(R(c[i]) * g[i] * g[i], 2*m) for i in range(len(c))), QQ(0))
        assert left == right, (c, g, m)
print('RESULT: PASS')
