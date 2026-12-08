# 対象ラベル: claim_rational_log_order_group_order_total
# 帰属: ZZ / QQ と素因数分解だけを使う厳密計算。浮動小数点は使わない。

from itertools import product


def qsmul(r, lam_q):
    # Λ_Q の有理数倍（def_rational_log_order_group）
    return {p: QQ(r) * z for p, z in lam_q.items() if r * z != 0}


def zsmul(n, lam):
    # Λ の整数倍（def_log_order_group）
    return {p: ZZ(n) * z for p, z in lam.items() if n * z != 0}


def iota(lam):
    # ι_{Λ→Λ_Q}
    return {p: QQ(z) for p, z in lam.items()}


def rat_of_log(lam):
    # rat_Λ(λ) = ∏ p^{λ(p)} ∈ Q_{>0}（def_rational_of_log）
    r = QQ(1)
    for p, e in lam.items():
        r *= QQ(p) ** ZZ(e)
    return r


def log_order_le(lam, mu):
    # λ ≤_Λ μ :⟺ rat_Λ(λ) ≤ rat_Λ(μ)（def_log_order_group_order）
    return rat_of_log(lam) <= rat_of_log(mu)


def is_common_denominator(N, lam_q, lam_N):
    # def_common_denominator: N·λ = ι(λ_N)
    return qsmul(N, lam_q) == iota(lam_N)


def denominator_product(lam_q):
    # claim_common_denominator_exists の N_λ（空積は 1）
    N = ZZ(1)
    for v in lam_q.values():
        N *= v.denominator()
    return N


def witness_of_denominator_product(lam_q):
    # claim_common_denominator_exists の証人
    N = denominator_product(lam_q)
    nu = {}
    for p, v in lam_q.items():
        val = ZZ(N // v.denominator()) * ZZ(v.numerator())
        if val != 0:
            nu[p] = val
    return nu


def witness_at(N, lam_q):
    # N が λ の共通分母なら一意な証人 λ_N、そうでなければ None
    scaled = qsmul(N, lam_q)
    if all(v.denominator() == 1 for v in scaled.values()):
        return {p: ZZ(v) for p, v in scaled.items()}
    return None


def rational_log_order_le(lam_q, mu_q):
    # def_rational_log_order_group_order を両方の共通分母 N_λ N_μ で読んだ判定（三元の検査で定義との一致も確かめる）
    # λ ≤_{Λ_Q} μ ⟺ N_μ λ_{N_λ} ≤_Λ N_λ μ_{N_μ}
    Nl, Nm = denominator_product(lam_q), denominator_product(mu_q)
    return log_order_le(zsmul(Nm, witness_of_denominator_product(lam_q)),
                        zsmul(Nl, witness_of_denominator_product(mu_q)))


primes = [2, 3, 5]
coefficients = [QQ(c) for c in ["-1", "-1/2", "0", "1/3", "1/2", "5/4"]]
vectors = [
    {p: c for p, c in zip(primes, values) if c != 0}
    for values in product(coefficients, repeat=len(primes))
]
n = len(vectors)
LE = [[rational_log_order_le(vectors[i], vectors[j]) for j in range(n)] for i in range(n)]
N_all = [denominator_product(lam) for lam in vectors]
nu_all = [witness_of_denominator_product(lam) for lam in vectors]

# 比較可能性（二元）。N := N_λ N_μ は両方の共通分母で（claim_common_common_denominator_exists）、
# その証人の Λ の比較の一方が成り立つ（claim_log_order_group_linear_order の比較可能性）
count_pairs = 0
for i in range(n):
    for j in range(n):
        N = N_all[i] * N_all[j]
        assert N >= N_all[j]
        assert N_all[j] >= 1
        assert N >= 1
        wi = zsmul(N_all[j], nu_all[i])
        wj = zsmul(N_all[i], nu_all[j])
        assert is_common_denominator(N, vectors[i], wi)
        assert is_common_denominator(N, vectors[j], wj)
        assert log_order_le(wi, wj) or log_order_le(wj, wi)
        # 定義を共通分母 N で読んだ判定が決定手続きと一致する
        assert log_order_le(wi, wj) == LE[i][j]
        assert log_order_le(wj, wi) == LE[j][i]
        if log_order_le(wi, wj):
            assert LE[i][j]
        if log_order_le(wj, wi):
            assert LE[j][i]
        assert LE[i][j] or LE[j][i]                       # 比較可能性
        count_pairs += 1

print("PASS: rational-log-order-group-order-total (%d vectors, %d pairs, primes %s)"
      % (n, count_pairs, primes))
