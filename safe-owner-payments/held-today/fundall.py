# funder test for every tested wallet; only payers of the wallet (or of a Safe that paid it) matter. -> c_fund.json {wallet: {funder: [owner, block, tx, ...]}}
import sys,json,os;sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/trust/pay','/tmp/w14/fl','/tmp/w14/apos']
import gasall as G
from lib import *
F3=json.load(open('/tmp/w14/pay/fin3.json'));CS=json.load(open('/tmp/w14/cset.json'));F='/tmp/w14/pay/c_fund.json';D='/tmp/w14/pay/c_fund_done.json'
R=json.load(open(F)) if os.path.exists(F) else {};dn=json.load(open(D)) if os.path.exists(D) else {}
SKIP=set(sys.argv[1:])
def key(n): 
    s=[x for x in F3[n]['s'] if x is not None];return min(s) if s else 0
MO=json.load(open('/tmp/w14/pay/more.json'))
for n in sorted([n for n in F3 if F3[n]['w'] in('mixed','operator') or n in MO],key=key):
    a=CS[n]['a']
    for o in G.owners(a):
        k=a+o
        if k in dn: continue
        if len(rr('eth_getCode',[o,B]) or '0x')>60 or int(rr('eth_getTransactionCount',[o,B]),16)==0: dn[k]=0;continue
        if int(rr('eth_getTransactionCount',[o,B]),16)>20000 or k in SKIP: print('SKIP',n,o,flush=True);dn[k]=-2;continue
        try: r=G.gas(o,a)
        except BaseException as e: print(n,o[:10],'ERR',str(e)[:80],flush=True);continue
        dn[k]=r[0] if r else -1
        if r:
            for p,c in r[1].items():
                if p!=a: R.setdefault(a,{}).setdefault(p,[]).append([o,c]+list(r[2][p]))
        json.dump(R,open(F,'w'));json.dump(dn,open(D,'w'))
    print(n[:30],F3[n]['w'],[(p[:10],q[0][0][:10],q[0][1]) for p,q in R.get(a,{}).items()][:6],flush=True)
print('END')
