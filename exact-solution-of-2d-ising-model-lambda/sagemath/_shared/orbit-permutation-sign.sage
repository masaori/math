# 軌道の上の全単射の符号 sgn_O の計算（本文の章「固有値の代数性」の定義どおり）。
# 検証「軌道の上の全単射の符号を自身と掛けると 1 である」「軌道の上の恒等写像の符号は +1 である」と、
# 退避した「軌道の上の全単射の符号は +1 か -1 である」が読む。読む側が先に defs.sage を load する。

import itertools


def column_translation(L, y):
    """def_column_translation: gamma(y) = y +_{Z/LZ} 1bar。"""
    return (y + 1) % L


def row_shift(L, tau):
    """def_row_config_shift: (S(tau))(y) = tau(gamma(y))。"""
    return {y: tau[column_translation(L, y)] for y in range(L)}


def row_shift_iterate(L, k, tau):
    """def_row_config_shift_iterate: S^[0] = id、S^[k+1] = S o S^[k]。"""
    if k == 0:
        return dict(tau)
    return row_shift(L, row_shift_iterate(L, k - 1, tau))


def orbit_of_key(L, key):
    """def_row_config_orbit: O(tau)（キーの凍結集合として持つ）。"""
    tau = row_config_from_key(key)
    return frozenset(
        row_config_key(L, row_shift_iterate(L, k, tau)) for k in range(L)
    )


def orbit_set(L):
    """def_row_config_orbit_set: O_L = { O(tau) | tau in R_L }。"""
    return sorted(
        {orbit_of_key(L, key) for key in row_matrix_keys(L)}, key=lambda o: sorted(o)
    )


def less(L, key_1, key_2):
    """def_row_config_order: tau ≺ tau'（キーで受ける）。"""
    return row_config_less(L, row_config_from_key(key_1), row_config_from_key(key_2))


def orbit_bijections(L, o):
    """def_orbit_bijection_set: B_O（O から O への全単射の全体）。辞書で返す。"""
    members = sorted(o)
    for image in itertools.permutations(members):
        yield {key: image[i] for i, key in enumerate(members)}


def cross_ordered_pairs(L, o):
    """def_cross_orbit_ordered_pairs で O' = O と取ったもの: F(O,O)。"""
    members = sorted(o)
    return [
        (key_1, key_2)
        for key_1 in members
        for key_2 in members
        if less(L, key_1, key_2)
    ]


def orbit_inversion_set(L, psi, pairs):
    """def_orbit_inversion_count の転倒数の定義に現れる集合。"""
    return {
        (key_1, key_2)
        for (key_1, key_2) in pairs
        if less(L, psi[key_2], psi[key_1])
    }


def orbit_inversion_count(L, psi, pairs):
    """def_orbit_inversion_count: inv_O(psi) = |{ (tau,tau') in F(O,O) | psi(tau') ≺ psi(tau) }|。"""
    return len(orbit_inversion_set(L, psi, pairs))


def orbit_permutation_sign(L, psi, pairs):
    """def_orbit_permutation_sign: sgn_O(psi) = (-1)^{inv_O(psi)}。"""
    return (-1) ** orbit_inversion_count(L, psi, pairs)
