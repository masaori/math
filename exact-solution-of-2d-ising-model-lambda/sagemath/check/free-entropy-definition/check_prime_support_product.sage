# 対象ラベル: def_prime_exponent
# 式ペア: t = prod_{p: v_p(t) != 0} p^v_p(t) (t = m, n)

from sage.all import ZZ, factor, prod

for t in range(1, 41):
    t = ZZ(t)
    support = [p for p, exponent in factor(t) if exponent != 0]
    support_product = prod(p ** t.valuation(p) for p in support)
    assert t == support_product, (t, support_product)

print('RESULT: PASS (1 <= t <= 40)')
