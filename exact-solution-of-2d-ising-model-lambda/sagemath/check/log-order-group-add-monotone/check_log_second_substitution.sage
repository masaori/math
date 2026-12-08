# 対象ラベル: claim_rational_of_log_additive
# 帰属: ZZ / QQ と素因数分解による厳密計算。
# 式ペア: log(rat_Λ(λ))+ν = log(rat_Λ(λ))+log(rat_Λ(ν))

from itertools import product


def log_lambda(q):
    numerator = ZZ(q.numerator())
    denominator = ZZ(q.denominator())
    primes = set(prime_factors(numerator)) | set(prime_factors(denominator))
    return {p: numerator.valuation(p) - denominator.valuation(p) for p in primes
            if numerator.valuation(p) != denominator.valuation(p)}


def rational_of_log(lam):
    return prod(QQ(p) ** z for p, z in lam.items())


primes = [2, 3, 5]
vectors = [
    {p: ZZ(z) for p, z in zip(primes, values) if z != 0}
    for values in product([-2, -1, 0, 1, 2], repeat=len(primes))
]
for lam in vectors:
    first = log_lambda(rational_of_log(lam))
    for nu in vectors:
        second = log_lambda(rational_of_log(nu))
        lhs = {p: first.get(p, ZZ(0)) + nu.get(p, ZZ(0)) for p in primes}
        rhs = {p: first.get(p, ZZ(0)) + second.get(p, ZZ(0)) for p in primes}
        assert lhs == rhs

print("PASS: second log substitution (%d pairs)" % (len(vectors) ** 2))
