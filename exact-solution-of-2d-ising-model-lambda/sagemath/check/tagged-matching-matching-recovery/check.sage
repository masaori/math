# 対象ラベル: claim_tagged_matching_matching_recovery
# 行ごとの検算をまとめて回す。再利用する構成は construction.sage にあり、下流はそちらだけを読む。
from pathlib import Path
load("sagemath/check/tagged-matching-matching-recovery/construction.sage")
_row_checks = sorted(Path("sagemath/check/tagged-matching-matching-recovery").resolve().glob("check_*.sage"))
assert _row_checks
for _row_check in _row_checks:
    __file__ = str(_row_check)
    load(__file__)
print("RESULT: PASS tagged-matching-matching-recovery (" + str(len(_row_checks)) + " row checks)")
