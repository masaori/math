R.<t> = QQ[]

def ac(f, k):
    return f[k] if k <= f.degree() else QQ(0)

cases = [
    ([], []),
    ([QQ(1)], [R(1) + t]),
    ([QQ(2), QQ(3) / 2], [R(1) - t + t^2, R(2) + t^3]),
    ([QQ(1) / 3, QQ(5), QQ(7) / 4], [R(0), R(3) - 2*t, R(1) + t^2]),
]
