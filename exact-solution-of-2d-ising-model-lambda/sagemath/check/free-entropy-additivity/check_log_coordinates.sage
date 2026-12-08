# 対象ラベル: claim_log_additive
# 式ペア: w_p(q_1)+w_p(q_2) = (log q_1)(p)+(log q_2)(p)。
# 正の有理数の指数と Lambda の対数を、素因数分解の整数値で照合する。

points = [QQ(1), QQ(2), QQ(3)/QQ(5), QQ(12)/QQ(18), QQ(9859)/QQ(2048)]
for q1 in points:
    for q2 in points:
        relevant_primes = set(prime_range(2, 100)) | {ZZ(p) for p, _ in factor(q1)} | {ZZ(p) for p, _ in factor(q2)}
        for p in relevant_primes:
            left = dict(factor(q1)).get(ZZ(p), ZZ(0)) + dict(factor(q2)).get(ZZ(p), ZZ(0))
            log_q1_at_p = ZZ(q1.numerator()).valuation(p) - ZZ(q1.denominator()).valuation(p)
            log_q2_at_p = ZZ(q2.numerator()).valuation(p) - ZZ(q2.denominator()).valuation(p)
            assert left == log_q1_at_p + log_q2_at_p, (q1, q2, p)

print('RESULT: PASS')
