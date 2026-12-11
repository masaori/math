# 対象ラベル: claim_finite_size_scaling_exponent_unique
# 帰属: QQ と ZZ の厳密計算。浮動小数点を使わない。
# 実数体に住む段（読みの条件の不等式の鎖）は、有理数の標本列 a(L) = c + 1/L で、
# 不等式の鎖の両端が有理数として比べられることを確かめる（包含 ι は QQ の中で恒等として計算する）。


def main():
    samples = [QQ(n) / QQ(d) for n in range(1, 9) for d in range(1, 9)]
    samples = sorted(set(samples))
    checked_pairs = 0
    for mu in samples:
        for mup in samples:
            if not (1 / mu < 1 / mup):
                continue
            # ε の定義と正値性
            eps = (1 / mup - 1 / mu) / 2
            assert eps in QQ and eps > 0
            # 式変形の鎖: (1/μ + ε) − (1/μ' − ε)
            lhs = (1 / mu + eps) - (1 / mup - eps)
            row1 = 1 / mu - 1 / mup + 2 * eps
            row2 = 1 / mu - 1 / mup + (1 / mup - 1 / mu)
            assert lhs == row1
            assert row1 == row2
            assert row2 == 0
            # 1/μ' − ε = 1/μ + ε なので狭義順序は成り立たない
            assert not (1 / mup - eps < 1 / mu + eps)
            # L := N + N' + 2 は 2 ≤ L、N ≤ L、N' ≤ L を満たす
            for N in range(0, 4):
                for Np in range(0, 4):
                    L = N + Np + 2
                    assert 2 <= L and N <= L and Np <= L
            checked_pairs += 1
    # 結びの鎖: ν = 1/(1/ν)
    for nu in samples:
        c = 1 / nu
        assert nu == 1 / (1 / nu)
        assert 1 / (1 / nu) == 1 / c
    # 読める目標は一つ: 列 a(L) = c + 1/L は c を読み、c と異なる有理数 c' を読まない
    for c in [QQ(1), QQ(3) / 2, QQ(5) / 7]:
        for cp in [c + QQ(1) / 3, c - QQ(1) / 5]:
            eps = abs(cp - c) / 2
            N = ceil(1 / eps) + 1
            L = max(N, 2)
            a = c + QQ(1) / L
            assert c - eps < a < c + eps
            assert not (cp - eps < a < cp + eps)
    print("finite-size-scaling-exponent-unique: %d 組の (μ, μ') で鎖と矛盾が通過" % checked_pairs)


main()
