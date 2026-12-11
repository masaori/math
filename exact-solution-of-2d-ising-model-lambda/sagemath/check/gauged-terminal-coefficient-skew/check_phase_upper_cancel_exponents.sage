# 対象ラベル: claim_gauged_terminal_coefficient_skew
import os, sys
if '_sk_cases' not in globals():
    _sk_dir=os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'gauged-terminal-matrix-skew')
    if not os.path.isfile(os.path.join(_sk_dir, 'construction.sage')):
        _sk_dir=os.path.join(os.path.dirname(os.path.abspath(sys.argv[0])), '..', 'gauged-terminal-matrix-skew')
    load(os.path.join(_sk_dir, 'construction.sage'))
_sk_check('phase_upper', 2, 'phase_upper_cancel_exponents')
