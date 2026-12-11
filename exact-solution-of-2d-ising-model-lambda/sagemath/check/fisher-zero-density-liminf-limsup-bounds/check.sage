# 対象ラベル: claim_fisher_zero_density_liminf_limsup_bounds
#
# 主張: c ∈ Q×Q、r ∈ Q_{>0} について、格子点数あたりの Fisher 零点数の列 (ν_L(c,r))_{L≥1} の
# 下極限 ν_ と上極限 ν̄ は 0 ≤ ν_ ≤ ν̄ ≤ 2 を満たす。
#
# 下極限・上極限は実数体の完備性で定める量（L → ∞）なので、有限の計算では値そのものを確かめられない。
# ここでは L = 1, 2 の ν_L(c,r) を QQ で厳密に求め（L = 3 は AA の厳密比較が長すぎるので除く）、
# 列を L ≤ 2 で打ち切った有限の尾部 T_N = {ν_L | N ≤ L ≤ 2} の最小値 i_N・最大値 s_N について、
# 証明の準備と一続きの各段
#   i_N ≤ ν_{max(N,M)} ≤ s_M、0 ≤ i_1、s_1 ≤ 2、max_N i_N ≤ min_M s_M、
#   0 ≤ i_1 ≤ max_N i_N ≤ min_M s_M ≤ s_1 ≤ 2
# を有理数の厳密な比較で確かめる。打ち切った尾部の最小値・最大値は、上限・下限の特徴づけ
# （元以上・上界以下、元以下・下界以上）を満たすので、各段の論法をそのまま当てられる。浮動小数点は使わない。

import os

_dir = os.path.dirname(os.path.abspath(__file__)) if '__file__' in dir() else '.'
load(os.path.join(_dir, '../../_shared/defs.sage'))

OMEGA = QQbar(I)


def fisher_zeros(L):
    # def_finite_lattice_fisher_zeros のモデル: Z_L の QQbar における相異なる根の全体。
    return partition_polynomial(L).roots(QQbar, multiplicities=False)


def dsq2(xi, c):
    # def_rational_disc の dsq_2 のモデル（AA の元を厳密に返す）。
    a = xi.real()
    b = xi.imag()
    assert xi == QQbar(a) + QQbar(b) * OMEGA
    return (a - AA(c[0])) * (a - AA(c[0])) + (b - AA(c[1])) * (b - AA(c[1]))


CENTERS = [(QQ(0), QQ(0)), (QQ(-1), QQ(0)), (QQ(1) / 2, QQ(1) / 3)]
RADII = [QQ(1) / 2, QQ(1), QQ(2)]
LMAX = 2


def densities():
    # nu[(c, r)][L] = ν_L(c, r) ∈ QQ（def_fisher_zero_density_in_rational_disc）
    nu = {}
    for L in range(1, LMAX + 1):
        F = fisher_zeros(L)
        for c in CENTERS:
            dsqs = [dsq2(xi, c) for xi in F]
            for r in RADII:
                N = ZZ(len([d for d in dsqs if d < AA(r) * AA(r)]))
                nu.setdefault((c, r), {})[L] = QQ(N) / QQ(L ** 2)
    return nu


def check_claim():
    nu = densities()
    count = 0
    for key, seq in nu.items():
        Ns = list(range(1, LMAX + 1))
        tail = {N: [seq[L] for L in range(N, LMAX + 1)] for N in Ns}
        i = {N: min(tail[N]) for N in Ns}
        s = {N: max(tail[N]) for N in Ns}
        # 各項は 0 以上 2 以下（def_fisher_zero_density_limsup_liminf の上下の有界性）
        assert all(0 <= v <= 2 for v in seq.values())
        # 準備: 尾部の下限と別の尾部の上限の比較
        for N in Ns:
            for M in Ns:
                K = max(N, M)
                assert seq[K] in tail[N] and seq[K] in tail[M]
                assert i[N] <= seq[K] <= s[M]
                count += 1
        # 準備: 尾部の下限の下界と尾部の上限の上界
        assert 0 <= i[1]
        assert s[1] <= 2
        # 準備: 下極限と上極限の比較（打ち切った尾部での上限・下限）
        liminf = max(i.values())
        limsup = min(s.values())
        assert all(i[N] <= s[M] for N in Ns for M in Ns)
        assert liminf <= limsup
        # 一続きの各段
        assert 0 <= i[1]
        assert i[1] <= liminf
        assert liminf <= limsup
        assert limsup <= s[1]
        assert s[1] <= 2
        count += 7
    print("claim_fisher_zero_density_liminf_limsup_bounds: 有理円板 %d 組、%d 検査すべて通過" % (len(nu), count))


check_claim()
