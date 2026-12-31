# top outside payers of every open Safe card without a resolved payer: full addresses, by value in
import sys,json,re,glob,os;sys.path.insert(0,'/tmp/w14/fl')
from es import q
from collections import defaultdict
W='/home/user/w6753/';LL=json.load(open('/tmp/w14/sf/llama21.json'));PR=json.load(open('/tmp/w14/nws/pr.json'))
U=json.load(open('/tmp/w14/hv/unres.json'))+[['gnosissafe-8180d59b-owner-ecdsa-keys','1'],['gnosissafe-40e93a52-owner-ecdsa-keys','1']]
F='/tmp/w14/hv/payers.jsonl';done={json.loads(l)['n'] for l in open(F)} if os.path.exists(F) else set();fo=open(F,'a')
def pg(a,x,mx=12):
    o={};sb=0
    for _ in range(mx):
        r=q(module='account',action=a,address=x,startblock=sb,endblock=26738500,page=1,offset=1000,sort='asc')
        for t in r:o[json.dumps(t,sort_keys=True)]=t
        if not r: return list(o.values()),True
        nb=int(r[-1]['blockNumber']);sb=nb if len(r)>=900 and nb>sb else nb+1
    return list(o.values()),False
for n,u in sorted(U,key=lambda x:-(int(x[1]) if x[1].isdigit() else 0)):
    if n in done: continue
    f=(glob.glob(W+'triage/'+n+'.md')+glob.glob(W+'findings/'+n+'.md'))
    if not f: continue
    s=re.search(r'address: ["\']?(0x\w{40})',open(f[0]).read())[1].lower();d=defaultdict(lambda:[0,0]);full=True
    for a in('tokentx','txlist','txlistinternal'):
        r,k=pg(a,s);full&=k
        for t in r:
            if t.get('isError')=='1': continue
            if a=='tokentx':
                p=(LL.get(t['contractAddress'].lower()) or PR.get(t['contractAddress'].lower()) or [0])[0];v=int(t['value'])/10**int(t['tokenDecimal'] or 0)*p
            else: v=int(t['value'])/1e18*1533.11
            if v<1000: continue
            i=(t['to'] or '').lower()==s;o=(t['from'] if i else t['to']).lower();d[o][0 if i else 1]+=v
    top=sorted(((x[0]-x[1],a,x[0]) for a,x in d.items() if x[0]>x[1]),reverse=True)[:12]
    fo.write(json.dumps(dict(n=n,s=s,full=full,top=top))+'\n');fo.flush()
print('PDONE')
