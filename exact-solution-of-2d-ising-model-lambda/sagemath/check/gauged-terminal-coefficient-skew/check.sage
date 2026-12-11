# 対象ラベル: claim_gauged_terminal_coefficient_skew
import os, glob, sys
_ck_here=os.path.dirname(os.path.abspath(__file__))
if not os.path.isfile(os.path.join(_ck_here,'check_aux_long_coefficient_skew.sage')):
    _ck_here=os.path.dirname(os.path.abspath(sys.argv[0]))
load(os.path.join(_ck_here,'..','gauged-terminal-matrix-skew','construction.sage'))
for filename in sorted(glob.glob(os.path.join(_ck_here,'check_*.sage'))):
    load(filename)
for root_power in (1,3,5,7):
    z=_dg_primitive_root**root_power
    table=((0,z**(-1),1,z),(z,0,z**(-1),1),(1,z,0,z**(-1)),(z**(-1),1,z,0))
    for r,t in product(range(4),repeat=2):
        R=_sk_phase(z,(r+2)%4,t)
        assert R==table[r][t]
        expected=0 if r==t else z**(-2-r+t) if r<t else z**(2-r+t)
        assert R==expected
        assert _sk_sigma(r,t)==-_sk_sigma(t,r)
for c in _sk_cases:
    n=c['n']
    assert c['ell']==-c['ell'].transpose()
    assert c['q']==-c['q'].transpose()
    for i in range(n):
        r=c['directions'][i];j=c['rev'][i]
        assert c['parities'][j]==c['parities'][i]
        assert c['directions'][j]==(r+2)%4
        assert 2+r-c['directions'][j]==(0 if r<2 else 4)
print('PASS coefficient skew: %d exact cases, ell and q antisymmetric'%len(_sk_cases))
print('PASS line total: %d files, %d equations'%(len(_sk_counts),sum(_sk_counts.values())))
print('PASS auxiliary total: %d files, %d comparisons'%(len(_sk_aux_counts),sum(_sk_aux_counts.values())))
