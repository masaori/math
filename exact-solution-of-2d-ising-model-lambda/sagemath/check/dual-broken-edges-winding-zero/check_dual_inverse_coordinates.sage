# 対象ラベル: claim_dual_broken_edges_winding_zero
# 帰属: 有限集合と自然数。全て厳密な等号で比較する。
import os
import sys
winding_entry = sys.argv[0] if sys.argv[0].endswith('.sage') else __file__
winding_directory = os.path.dirname(os.path.abspath(winding_entry))
if 'winding_lattice_rows' not in globals():
    load(os.path.join(winding_directory, 'lattice_construction.sage'))
count = 0
for L, sigma, broken, dual_broken, boundary, inverse, primal_shift, primal, points, next_points in winding_lattice_rows:
    dual_map = {}
    for i in range(L):
        for j in range(L):
            dual_map[edge_number_horizontal(L, i, j)] = edge_number_vertical(L, i, j+1)
            dual_map[edge_number_vertical(L, i, j)] = edge_number_horizontal(L, i+1, j)
    inverse_map = {image: source for source, image in dual_map.items()}
    for edge, actual, explicit in zip(boundary, inverse, primal_shift):
        assert edge == dual_map[explicit]
        assert actual == inverse_map[dual_map[explicit]]
        assert actual == explicit
        count += 1
    assert sum(ZZ(e in broken) for e in inverse) % 2 == sum(ZZ(e in broken) for e in primal_shift) % 2
print("PASS check_dual_inverse_coordinates: {}".format(count))
