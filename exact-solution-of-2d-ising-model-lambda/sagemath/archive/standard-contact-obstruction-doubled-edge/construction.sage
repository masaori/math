"""標準接触対の反転像による障害が反転対の辺を与えることを厳密検査する。

退避した「標準接触対の反転像の障害と反転対」の有限検算。

一辺 L=2 の全非後退置換について、標準接触対 {e,f} が
phi(f)=iota(e) または phi(e)=iota(f) を満たすなら、対応する台の辺が
D(phi) に属することを検査する。あわせて、標準接触対が切り替え不能な
18,755 個が全てこの反転像の障害に覆われることを再検査する。
浮動小数点は使わない。
"""

load("sagemath/check/contact-pair-switchability-criterion/construction.sage")


checked_obstructions = 0
covered_standard_failures = 0
