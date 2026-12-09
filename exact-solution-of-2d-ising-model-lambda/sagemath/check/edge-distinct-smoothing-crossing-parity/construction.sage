"""辺が相異なる閉歩道の一回の平滑化と交差形式を有限トーラスで検算する。"""
from itertools import product


def edges(L):
    return [(a, i, j, d) for a, i, j, d in product((0, 1), range(L), range(L), (0, 1))]


def ends(L, e):
    a, i, j, d = e
    p = (i, j)
    q = ((i, (j + 1) % L) if a == 0 else ((i + 1) % L, j))
    return (p, q) if d == 0 else (q, p)


def reverse(e):
    a, i, j, d = e
    return (a, i, j, 1-d)


def successor(L, e, f):
    return ends(L, e)[1] == ends(L, f)[0] and f != reverse(e)


def axis(e):
    return e[0]


def straight(e, f):
    return e[0] == f[0] and e[3] == f[3]


def crossings(L, A, B=None):
    if B is None:
        return sum(ZZ(ends(L, A[r])[1] == ends(L, A[s])[1]
                      and straight(A[r], A[(r+1) % len(A)])
                      and straight(A[s], A[(s+1) % len(A)])
                      and axis(A[r]) != axis(A[s]))
                   for r in range(len(A)) for s in range(r+1, len(A)))
    return sum(ZZ(ends(L, A[r])[1] == ends(L, B[s])[1]
                  and straight(A[r], A[(r+1) % len(A)])
                  and straight(B[s], B[(s+1) % len(B)])
                  and axis(A[r]) != axis(B[s]))
               for r in range(len(A)) for s in range(len(B)))


def intersection(L, A, B):
    def H(w, i, j):
        return ZZ(any(e[:3] == (0, i % L, j % L) for e in w))
    def V(w, i, j):
        return ZZ(any(e[:3] == (1, i % L, j % L) for e in w))
    return sum(H(A, i, j)*V(B, i-1, j+1) + V(A, i, j)*H(B, i, j)
               for i in range(L) for j in range(L)) % 2


checked = 0
