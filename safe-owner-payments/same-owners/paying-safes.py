import sys;sys.argv=['x'];exec(open('/tmp/w14/sf/w21.py').read().split("if __name__=='__main__':")[0])
import json,os,re
sys.path.insert(0,'/tmp/w14/apos');import lib
from eth_abi import decode
P0=P;F='/tmp/w14/sf/pay36.jsonl';done={json.loads(l)['p'] for l in open(F)} if os.path.exists(F) else set()
PP={}
for l in open('/tmp/w14/share2.txt'):
    if '[(' not in l: continue
    n=l[:22]
    for a,v,sh,why in eval(l[l.index('[('):]):
        if why!='OWNER' and int(sh[:-1])>=1: PP.setdefault(a,[]).append((n,v,sh))
print(len(PP),'payers',flush=True)
for a in sorted(PP,key=lambda a:-PP[a][0][1]):
    if a in done: continue
    o=[x.lower() for x in decode(['address[]'],lib.mc([(a,lib.sel('getOwners()'))])[0])[0]]
    try:
        for b in [a]+o: llama(sorted({t['contractAddress'].lower() for t in tx('tokentx',b)}))
        J['S'][a]=dict(a=a,usd=1e6,o=o)
        for t,x in LL.items():
            if x and t not in P0 and x[0]<2e5: P0[t]=(x[0],x[1],x[2])
        for b in [a]+o: warm([x for f,t,*_ in money(b) for x in(f,t)])
        e=read(a)
        r=dict(p=a,o=o,of=PP[a],v=e.get('v'),why=str(e.get('why')),I=e['I'],U=e['U'],T=e['T'],P=e.get('P'),ot=e.get('ot'),fund=e.get('fund'),top=(e.get('top')or[])[:5])
    except (Exception,SystemExit) as x: r=dict(p=a,err=type(x).__name__+str(x)[:80])
    open(F,'a').write(json.dumps(r,default=str)+'\n');print(json.dumps(r,default=str)[:300],flush=True)
print('P36DONE')
