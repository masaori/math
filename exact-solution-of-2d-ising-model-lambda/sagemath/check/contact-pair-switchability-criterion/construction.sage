"""接触対の切り替え可能性が四つの不等式で判定されることを厳密検査する。

対象: 参照用ノート「不採用経路: 切り替え可能な接触の平滑化」。

一辺 L=2 のトーラスの全非後退置換について、接触対の集合 Ct(phi)（切り替え可能に
限らない）を全列挙し、各接触対 {e,f} について、切り替え可能性の三条件
（参照用ノート「不採用経路: 切り替え可能な接触の平滑化」）と、四つの不等式
phi(f) != iota(e), phi(e) != iota(f), phi(f) != e, phi(e) != f
の連言が一致することを有限集合の等号だけで検査する。あわせて、標準接触対
ct_min(phi) が切り替え可能でない置換について、どの不等式が破れているかの内訳を
数える（次のセクションの分類の一次データ）。浮動小数点は使わない。
"""

load("sagemath/check/standard-contact-smoothing-involution/construction.sage")


checked_pairs = 0
switchable_pairs = 0
standard_not_switchable = 0
reversal_only = 0
identity_violation = 0
