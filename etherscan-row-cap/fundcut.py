# signers whose first-1,000 list was cut in recount-3: reread in full, and list ETH from a payer before the signer last ran the Safe that the cut list missed
import sys,json,os;sys.path.insert(0,'/tmp/w14/fl');sys.path.insert(0,'/tmp/w14/apos')
from es import allp
from lib import rr
D='/tmp/w14/fl/';TX=json.load(open(D+'fund.json'));N={}
C=D+'fundnonce.json'
if os.path.exists(C): N=json.load(open(C))
for o in TX:
    if o not in N: N[o]=int(rr('eth_getTransactionCount',[o,hex(26738500)]),16)
json.dump(N,open(C,'w'))
big=[o for o in TX if N[o]>=700];print('signers',len(TX),'with 700 or more sent',len(big),flush=True)
F=D+'fundfull.json';FU=json.load(open(F)) if os.path.exists(F) else {}
for o in sorted(big,key=lambda o:N[o]):
    if o in FU: continue
    if N[o]>60000: print('skip',o,N[o]);continue
    L=allp('txlist',o);x=[[int(t['blockNumber']),t['hash'],t['from'],int(t['value'])] for t in L if t['to']==o and t['value']!='0' and t['isError']=='0'];FU[o]=dict(n=len(L),x=x);json.dump(FU,open(F,'w'))
    old={y[1] for y in TX[o]};new=[y for y in x if y[1] not in old]
    print(o,N[o],len(L),'old',len(old),'missed',len(new),flush=True)
print('FCDONE',flush=True)
