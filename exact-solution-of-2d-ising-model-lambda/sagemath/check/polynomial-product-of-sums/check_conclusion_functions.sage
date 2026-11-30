# 対象ラベル: claim_polynomial_product_of_sums
# 式ペア（選択集合が全て B のとき）: prod_A sum_B g = prod_A sum_{B_i} g、
#   sum_F(A) prod_A g(i,f(i)) = sum_{f:A->B} prod_A g(i,f(i))
# 帰属: Q(zeta_8)[x]、有限集合と写像。厳密計算。
import os
import sys

if "_fps_cases" not in globals():
    _fps_check_dir = os.path.dirname(os.path.abspath(__file__))
    if not os.path.isfile(os.path.join(_fps_check_dir, "_prelude.sage")):
        _fps_check_dir = os.path.dirname(os.path.abspath(sys.argv[0]))
    load(os.path.join(_fps_check_dir, "_prelude.sage"))

def _fps_rows():
    for A, B, Bfamily, g in _fps_uniform_cases:
        yield _fps_prod(_fps_sum(g[i, j] for j in B) for i in A), _fps_product(A, Bfamily, g)
        yield _fps_sum(_fps_prod(g[i, _fps_at(f,A,i)] for i in A) for f in _fps_functions(A,Bfamily)), _fps_sum(_fps_prod(g[i,dict(zip(A,values))[i]] for i in A) for values in _fps_cartesian(B,repeat=len(A)))

_fps_verify(_fps_rows(), "conclusion_functions")
