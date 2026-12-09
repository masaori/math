"""偶部分グラフ順序対の母関数の層別を厳密検査する。

対象: def_even_subgraph_pair_fiber。母関数の層別は参照用ノートに保存した。
一辺 L=2 のトーラスで、偶部分グラフの順序対 (A,B) の母関数
Σ x^{|A|+|B|} が、互いに素で E が偶部分グラフの添字 (D,E) ごとの
選択集合の個数 |C_L(D,E)| による層別
Σ |C_L(D,E)| x^{2|D|+|E|} に一致することを ZZ[x] で検査する。
証明の各段（添字集合への帰属、ファイバーによる分割、位数の和の等式、
|P|=|C|）も全数で検査する。
"""

load("sagemath/check/torus-kac-ward-even-subgraph-square/construction.sage")


def base_endpoints(L, base):
    kind, i, j = base
    return ((i, j), (i, (j + 1) % L)) if kind == "h" else ((i, j), ((i + 1) % L, j))


def is_even(L, subset):
    vertices = [(i, j) for i in range(L) for j in range(L)]
    return all(sum(1 for edge in subset for endpoint in base_endpoints(L, edge)
                   if endpoint == vertex) % 2 == 0 for vertex in vertices)


L = 2
bases = base_edges(L)
subsets = [{bases[index] for index in range(len(bases)) if (mask >> index) & 1}
           for mask in range(2 ** len(bases))]
even_sets = [subset for subset in subsets if is_even(L, subset)]

R = PolynomialRing(ZZ, "x")
x = R.gen()

# 左辺: 偶部分グラフ順序対の母関数。
lhs = R(0)
pair_total = 0
fiber_index_of_pair = {}
for A in even_sets:
    for B in even_sets:
        D = A & B
        E = A.symmetric_difference(B)
        fiber_index_of_pair[(frozenset(A), frozenset(B))] = (frozenset(D), frozenset(E))
        lhs += x ** (len(A) + len(B))
        pair_total += 1

# 右辺: 添字 (D,E) ごとの選択集合の個数による層別。
rhs = R(0)
index_count = 0
fiber_union = 0
