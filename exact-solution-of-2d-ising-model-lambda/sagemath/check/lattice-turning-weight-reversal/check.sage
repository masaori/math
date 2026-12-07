# 対象ラベル: claim_lattice_turning_weight_reversal
import os
import sys

# Sage 10.9 のファイル実行では __file__ が対象を指さないため、CLI の元の引数を使う。
check_directory = os.path.dirname(os.path.abspath(sys.argv[0]))
check_files = [
    'check_swapped_expansion.sage',
    'check_swapped_commutation.sage',
    'check_swapped_negation.sage',
    'check_swapped_fold.sage',
]
for check_file in check_files:
    load(os.path.join(check_directory, check_file))
print('RESULT: PASS (all lattice-turning-weight-reversal line checks)')
