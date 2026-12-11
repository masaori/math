# 対象ラベル: claim_periodic_density_sequence_real_limit_onsager_integral
# 周期境界 L×L トーラスの分配値 Z_L(q) ∈ Q を全配位の数え上げで厳密に求め、
# 実現値 ρ(Ψ_L(q)) = L^{-2} log_ℝ Z_L(q) と I_q の差が L = 1..4 で正かつ狭義に減ることを見る。
# 実対数と積分は R 脱出を含む量なので浮動小数点（RDF、積分は 200×200 の中点則）で評価する。
# 有限個の L の検算は収束を証明しない。本文の根拠は両側評価・モード和の極限・挟み込みである。
from itertools import product

def periodic_partition_value(L, q):
    total = QQ(0)
    for s in product([0, 1], repeat=L * L):
        broken = 0
        for i in range(L):
            for j in range(L):
                a = s[i * L + j]
                broken += (a != s[i * L + (j + 1) % L]) + (a != s[((i + 1) % L) * L + j])
        total += q ** broken
    return total

def dispersion_integral(q, N=200):
    r = RDF(q)
    h = 2 * RDF(pi) / N
    total = RDF(0)
    for i in range(N):
        c1 = cos((i + RDF(0.5)) * h)
        for j in range(N):
            c2 = cos((j + RDF(0.5)) * h)
            total += log((1 + r ** 2) ** 2 - 2 * r * (1 - r ** 2) * (c1 + c2))
    return total * h * h / (8 * RDF(pi) ** 2)

for q in [QQ(1) / 3, QQ(1) / 2, QQ(3) / 4]:
    I = dispersion_integral(q)
    errors = []
    for L in range(1, 5):
        Z = periodic_partition_value(L, q)
        assert Z > 0
        errors.append(RDF(log(Z)) / L ** 2 - I)
    assert all(e > 0 for e in errors), (q, errors)
    assert all(errors[k + 1] < errors[k] for k in range(3)), (q, errors)
    print(q, errors)
print('RESULT: PASS')
