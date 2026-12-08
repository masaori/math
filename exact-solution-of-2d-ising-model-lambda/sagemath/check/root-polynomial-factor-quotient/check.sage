# 対象ラベル: claim_root_polynomial_factor_quotient


R.<t> = PolynomialRing(QQbar)


def K(w, n):
    """本文の K_0(w)=0、K_{n+1}(w)=K_n(w)w+t^n。"""
    value = R.zero()
    for k in range(n):
        value = value * w + t^k
    return value


def factor_quotient(f, w, n):
    """因数定理で構成した商。"""
    return sum((R(f[k]) * K(w, k) for k in range(n + 1)), R.zero())


def main():
    print("1. 因数定理の有限和と K_n(w) の一致を確かめる")
    for n in range(1, 9):
        f = t^n - 1
        for j in range(n):
            w = QQbar.zeta(n)^j
            assert w^n == 1
            g = factor_quotient(f, w, n)
            assert g == K(w, n)
            assert f == (t - w) * g
    print("   通過")

    print("2. 有限和のうち番号 n の項だけが K_n(w) として残ることを確かめる")
    for n in range(1, 9):
        f = t^n - 1
        w = QQbar.zeta(n)
        terms = [R(f[k]) * K(w, k) for k in range(n + 1)]
        assert f[n] == QQbar(1)
        assert R(f[n]) * K(w, n) == R(QQbar(1)) * K(w, n)
        assert R(QQbar(1)) * K(w, n) == R.one() * K(w, n)
        assert R.one() * K(w, n) == K(w, n)
        assert K(w, 0) == R.zero()
        assert terms[0] == R(f[0]) * R.zero()
        assert terms[0] == R.zero()
        for k in range(1, n):
            assert f[k] == (t^n)[k] + R(-1)[k]
            assert (t^n)[k] == 0
            assert f[k] == QQbar(0) + R(-1)[k]
            assert R(-1)[k] == 0
            assert f[k] == QQbar(0) + QQbar(0)
            assert f[k] == QQbar(0)
            assert terms[k] == R(QQbar(0)) * K(w, k)
            assert terms[k] == R.zero() * K(w, k)
            assert terms[k] == R.zero()
    print("   通過")
    print("すべて通過")


main()
