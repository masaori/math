# 対象ラベル: claim_low_temperature_polynomial_identity
# 帰属: 格子・辺・配位は有限集合、多項式は ZZ['x']。浮動小数点を使わない。

load('sagemath/_shared/defs.sage')


def broken_edge_set(L, sigma):
    return frozenset(e for e in range(1, 2 * L * L + 1)
                     if sigma[endpoints(L, e)[0]] != sigma[endpoints(L, e)[1]])


def low_temperature_polynomial(L):
    attainable = {broken_edge_set(L, sigma) for sigma in configurations(L)}
    return sum((x ** len(B) for B in attainable), PolynomialRingZx(0))


for L in range(1, 4):
    all_configurations = list(configurations(L))
    fibers = {}
    for sigma in all_configurations:
        fibers.setdefault(broken_edge_set(L, sigma), []).append(sigma)

    for B, fiber in fibers.items():
        sigma = fiber[0]
        reversed_sigma = {v: -spin for v, spin in sigma.items()}
        assert sigma != reversed_sigma
        assert reversed_sigma in fiber
        assert len(fiber) == 2
        for tau in all_configurations:
            in_fiber = broken_edge_set(L, tau) == B
            in_pair = tau == sigma or tau == reversed_sigma
            assert not in_fiber or in_pair
            assert not in_pair or in_fiber
        for tau in fiber:
            counted_edges = sum(1 for e in range(1, 2 * L * L + 1)
                                if tau[endpoints(L, e)[0]] != tau[endpoints(L, e)[1]])
            assert broken_bond_count(L, tau) == counted_edges
            assert counted_edges == len(broken_edge_set(L, tau))
            assert len(broken_edge_set(L, tau)) == len(B)

    left = partition_polynomial(L)
    grouped = sum((sum((x ** broken_bond_count(L, tau) for tau in fiber),
                       PolynomialRingZx(0)) for fiber in fibers.values()),
                  PolynomialRingZx(0))
    assert left == grouped
    right = 2 * low_temperature_polynomial(L)
    assert left == right
    print("L=%d: %d 個の破れ集合、各原像 2 配位、Z_L = 2 D_L" % (L, len(fibers)))

print("RESULT: PASS")
