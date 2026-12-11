# 対象ラベル: claim_walk_family_quadratic_sign_product
# 辺長二の無向辺の標識が相異なる閉じた非後退辺列（construction の edge_simple_walks）から、
# 空の族、全ての一本・二本の族、決まった刻みで選んだ三本・四本の族を作り、四つのスピン構造で
# 主張の等式 χ(⊕h, ⊕v) = (-1)^{Σ_{i<j} I_L(C_i, C_j)} Π χ(h_i, v_i) を整数で照合する。
# 台は互いに素でなくてよい（主張は台の互いに素を仮定しない）。
load("sagemath/check/crossing-free-contact-elimination-phase/construction.sage")


def seam_of(walk):
    return (sum(horizontal_seam(edge) for edge in walk) % 2,
            sum(vertical_seam(edge) for edge in walk) % 2)


def chi(a, b, h, v):
    return (-1) ** ((h*v + (1-a)*h + (1-b)*v) % 2)


walks = edge_simple_walks
seams = [seam_of(w) for w in walks]
n_walks = len(walks)
# 交差数は台の指示関数だけで決まるので、各列の台の指示関数を前もって作り、construction の intersection と
# 同じ式で評価する。決まった刻みの組で construction の intersection と一致することを確かめる。
cells = [(i, j) for i in range(L) for j in range(L)]
H_ind = [[ZZ(("h", i, j) in set(base_edge(e) for e in w)) for (i, j) in cells] for w in walks]
V_ind = [[ZZ(("v", i, j) in set(base_edge(e) for e in w)) for (i, j) in cells] for w in walks]
cell_index = {c: k for k, c in enumerate(cells)}
shifted = [cell_index[((i-1) % L, (j+1) % L)] for (i, j) in cells]


def fast_intersection(p, r):
    return sum(H_ind[p][k]*V_ind[r][shifted[k]] + V_ind[p][k]*H_ind[r][k]
               for k in range(len(cells))) % 2


sampled = 0
for p in range(0, n_walks, 17):
    for r in range(0, n_walks, 19):
        assert fast_intersection(p, r) == intersection(walks[p], walks[r])
        sampled += 1
inter = {}
for i in range(n_walks):
    for j in range(n_walks):
        inter[(i, j)] = fast_intersection(i, j)


def check_family(indices):
    H = sum(seams[i][0] for i in indices) % 2
    V = sum(seams[i][1] for i in indices) % 2
    exponent = sum(inter[(indices[p], indices[r])]
                   for p in range(len(indices)) for r in range(p+1, len(indices)))
    for a in (0, 1):
        for b in (0, 1):
            left = chi(a, b, H, V)
            right = (-1)**exponent * prod(chi(a, b, seams[i][0], seams[i][1]) for i in indices)
            assert left == right, (indices, a, b)


families = 0
check_family(())
families += 1
for i in range(n_walks):
    check_family((i,))
    families += 1
for i in range(n_walks):
    for j in range(n_walks):
        check_family((i, j))
        families += 1
for i in range(0, n_walks, 7):
    for j in range(0, n_walks, 11):
        for k in range(0, n_walks, 13):
            check_family((i, j, k))
            families += 1
for i in range(0, n_walks, 37):
    for j in range(0, n_walks, 41):
        for k in range(0, n_walks, 43):
            for l in range(0, n_walks, 47):
                check_family((i, j, k, l))
                families += 1
print('RESULT: PASS walk family quadratic sign product (%d walks, %d families, 4 spin structures each, %d intersection samples)'
      % (n_walks, families, sampled))
