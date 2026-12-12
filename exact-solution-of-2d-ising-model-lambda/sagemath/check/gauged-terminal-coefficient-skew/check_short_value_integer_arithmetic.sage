# 対象ラベル: claim_gauged_terminal_coefficient_skew
import os, sys
if '_sk_cases' not in globals():
    _sk_file=os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'gauged-terminal-matrix-skew', 'construction.sage')
    if not os.path.isfile(_sk_file):
        _sk_file=os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), '..', 'gauged-terminal-matrix-skew', 'construction.sage')
    load(_sk_file)
_sk_check('short_value', 4, 'short_value_integer_arithmetic')
