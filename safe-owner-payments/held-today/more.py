# the wallets the first run left out: fetch, funders, replay
import sys,json,os,re,subprocess;sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/trust/pay','/tmp/w14/pay','/tmp/w14/fl','/tmp/w14/apos']
import es
from lib import *
L=json.load(open('/tmp/w14/pay/left.json'));K='1e1645f5 528f7060 705199fe-owner a99f29a2 e40d278a 507b3f6d f20b3387 9f8102b1 8044f710 57981b1e 7da82c7a'.split()
g=lambda *a:subprocess.run(['git','-C','/home/user/wfu',*a],capture_output=True,text=True).stdout
CSF='/tmp/w14/cset.json';OF='/tmp/w14/pay/c_own.json';CS=json.load(open(CSF));OW=json.load(open(OF));N=[]
def own(a):
    try: return [x.lower() for x in decode(['address[]'],mc([(a,bytes.fromhex('a0e67e2b'))])[0])[0]]
    except Exception: pass
    r=mc([(a,bytes.fromhex('8da5cb5b'))])[0];return [AD(r)] if r and len(r)==32 else []
for o in L:
    if not any(k in o['n'] for k in K): continue
    t=g('show','origin/main:'+o['f']);CS[o['n']]=dict(a=o['a'],w=o['w'],st=re.search(r'(?m)^status: *(\w+)',t)[1],t=t);OW[o['a']]=own(o['a']);N.append(o['n']);print(o['n'],o['w'],[x[:10] for x in OW[o['a']]],flush=True)
json.dump(CS,open(CSF,'w'));json.dump(OW,open(OF,'w'))
bw={}
for n in N:
    a=CS[n]['a'];f=f'/tmp/w14/pay/{a}.json'
    if not os.path.exists(f):
        try: json.dump({k:es.allp(q,a) for k,q in(('tok','tokentx'),('int','txlistinternal'),('tx','txlist'))},open(f,'w'))
        except SystemExit as e: print(n,'STOP',e);continue
    B_={};sb=0
    for _ in range(60):
        r=es.q(module='account',action='txsBeaconWithdrawal',address=a,startblock=sb,endblock=26738500,page=1,offset=1000,sort='asc')
        for z in r: B_[z['withdrawalIndex']]=[int(z['blockNumber']),int(z['amount'])/1e9]
        if len(r)<1000: break
        sb=int(r[-1]['blockNumber'])
    bw[a]=sorted(B_.values());print(n[:30],'rows',os.path.getsize(f),'withdrawals',len(bw[a]),round(sum(x[1] for x in bw[a])),flush=True)
json.dump(bw,open('/tmp/w14/pay/c_bw2.json','w'));json.dump(N,open('/tmp/w14/pay/more.json','w'));print('END')
