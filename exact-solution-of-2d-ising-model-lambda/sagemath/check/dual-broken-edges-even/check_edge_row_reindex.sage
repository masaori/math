# 対象ラベル: claim_dual_broken_edges_even
# 辺の行ごとの分割で、端点条件つきの和を横辺・縦辺の和へ移す。
# 帰属: 有限集合と自然数。浮動小数点を使わない。

load('sagemath/check/dual-broken-edges-even/_prelude.sage')

checked = 0
for L, sigma, broken, dual_broken, vertex, dual_edges, inverse_edges, boundary_edges, spins in local_data():
    lhs = sum(ZZ(edge in dual_broken) for edge in range(1, 2 * L * L + 1)
              for a in (0, 1) if endpoints(L, edge)[a] == vertex)
    horizontal = sum(ZZ(edge_number_horizontal(L, u, v) in dual_broken)
                     for u, v in vertices(L) for a in (0, 1)
                     if endpoints(L, edge_number_horizontal(L, u, v))[a] == vertex)
    vertical = sum(ZZ(edge_number_vertical(L, u, v) in dual_broken)
                   for u, v in vertices(L) for a in (0, 1)
                   if endpoints(L, edge_number_vertical(L, u, v))[a] == vertex)
    assert lhs == horizontal + vertical
    checked += 1
print("RESULT: PASS (edge_row_reindex, %d cases)" % checked)
