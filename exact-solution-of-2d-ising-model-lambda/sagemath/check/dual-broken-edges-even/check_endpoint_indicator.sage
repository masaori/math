# 対象ラベル: claim_dual_broken_edges_even
# 端点条件つきの和を、辺集合の指示子を使う和へ移す。
# 帰属: 有限集合と自然数。浮動小数点を使わない。

load('sagemath/check/dual-broken-edges-even/_prelude.sage')

checked = 0
for L, sigma, broken, dual_broken, vertex, dual_edges, inverse_edges, boundary_edges, spins in local_data():
    lhs = sum(ZZ(1) for edge in dual_broken for a in (0, 1)
              if endpoints(L, edge)[a] == vertex)
    rhs = sum(ZZ(edge in dual_broken) for edge in range(1, 2 * L * L + 1)
              for a in (0, 1) if endpoints(L, edge)[a] == vertex)
    assert lhs == rhs
    checked += 1
print("RESULT: PASS (endpoint_indicator, %d cases)" % checked)
