"""経路反転が接触対の全単射を誘導し切り替え可能性を保つことを厳密検査する。

対象: claim_path_reversal_contact_pair_preservation。

一辺 L=2 のトーラスの全非後退置換 phi について、経路反転 T(phi) を構成し、
接触対 P = {e, f} in Ct(phi) に対する Psi_phi(P) = {iota(phi(e)), iota(phi(f))} が
(1) Ct(T(phi)) への写像であり、その像が Ct(T(phi)) 全体に一致すること（全単射）、
(2) Psi_{T(phi)} . Psi_phi が Ct(phi) の恒等写像であること、
(3) N_ct(T(phi)) = N_ct(phi)、
(4) P の切り替え可能性と Psi_phi(P) の切り替え可能性が一致すること
を有限集合の等号だけで検査する。浮動小数点は使わない。
"""

load("sagemath/check/standard-contact-smoothing-involution/construction.sage")


def path_reversal(phi):
    inverse = {image: edge for edge, image in phi.items()}
    return {edge: reversal(inverse[reversal(edge)]) for edge in oriented}


def psi_map(phi, pair):
    return frozenset(reversal(phi[edge]) for edge in pair)


checked = 0
checked_pairs = 0
switchable_preserved = 0
