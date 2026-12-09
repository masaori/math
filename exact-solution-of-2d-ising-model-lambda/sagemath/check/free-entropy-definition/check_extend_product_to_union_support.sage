# 対象ラベル: def_prime_exponent
# 式ペア: prod_{p: v_p(t) != 0} p^v_p(t) = prod_{p in S} p^v_p(t)
# S は m と n の素数指数の台の合併、t は m または n。

from sage.all import ZZ, factor, prod

for m in range(1, 41):
    for n in range(1, 41):
        m, n = ZZ(m), ZZ(n)
        support_m = {p for p, exponent in factor(m) if exponent != 0}
        support_n = {p for p, exponent in factor(n) if exponent != 0}
        union_support = support_m | support_n
        for t, support_t in [(m, support_m), (n, support_n)]:
            for p in union_support - support_t:
                assert t.valuation(p) == 0, (m, n, t, p)
            left = prod(p ** t.valuation(p) for p in support_t)
            right = prod(p ** t.valuation(p) for p in union_support)
            assert left == right, (m, n, t, left, right)

print('RESULT: PASS (1 <= m,n <= 40)')
