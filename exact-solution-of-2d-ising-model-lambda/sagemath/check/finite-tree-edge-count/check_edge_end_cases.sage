from sage.all import graphs

# 対象ラベル: claim_finite_tree_edge_count
# 全射の段の二つの場合を辺ごとに確認する。
# P_x が y を通らないなら y の路は y の後に P_x を続けた列であり、
# P_x が y を通るなら y の路は P_x の y から後の部分で x を通らず、x の路は x の後に y の路を続けた列である。
checked_trees = 0
checked_edges = 0
for vertices in range(1, 8):
    for tree in graphs.trees(vertices):
        root = tree.vertices(sort=True)[0]
        path = {v: tree.shortest_path(v, root) for v in tree.vertices(sort=True)}
        for (a, b) in tree.edges(labels=False):
            for (x, y) in ((a, b), (b, a)):
                px = path[x]
                if y not in px:
                    assert y != root
                    assert path[y] == [y] + px
                else:
                    k = px.index(y)
                    assert path[y] == px[k:]
                    assert x not in path[y]
                    assert x != root
                    assert path[x] == [x] + path[y]
                checked_edges += 1
        checked_trees += 1
print(f"RESULT: PASS edge end cases ({checked_trees} trees, {checked_edges} oriented edges)")
