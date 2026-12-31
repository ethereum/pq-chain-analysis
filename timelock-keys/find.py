exec(open('/tmp/w14/yr.py').read().split("R='0xb3bd")[0])
import json,re,subprocess
from eth_abi import encode,decode
from eth_utils import keccak
MC='0xca11bde05977b3631167028862be2a173976ca11';S=lambda s:keccak(text=s)[:4]
def many(cs,n=60):
    out=[]
    for i in range(0,len(cs),n):
        d='0x'+(S('aggregate3((address,bool,bytes)[])')+encode(['(address,bool,bytes)[]'],[[(a,True,c) for a,c in cs[i:i+n]]])).hex()
        r=rpc('eth_call',[{'to':MC,'data':d,'gas':hex(400000000)},B])
        if 'result' not in r:
            if n==1: out.append(None);continue
            out+=many(cs[i:i+n],max(1,n//8));continue
        out+=[(x[1] if x[0] and len(x[1])>=32 else None) for x in decode(['(bool,bytes)[]'],bytes.fromhex(r['result'][2:]))[0]]
    return out
g=lambda *a:subprocess.run(['git',*a],capture_output=True,text=True,cwd='/home/user/workspace/repo').stdout
rows=json.load(open('/tmp/w14/tl_rows.json'));M={}
for r in rows:
    if r[6]: continue
    s=g('show','origin/main:'+r[1])
    for a in set(re.findall(r'0x[0-9a-f]{40}(?![0-9a-f])',s)): M.setdefault(a,[]).append(r[1].split('/')[1][:-3])
A=sorted(M);print(len(A),flush=True)
q={k:many([(a,S(k)) for a in A]) for k in('getMinDelay()','delay()','admin()','GRACE_PERIOD()')}
T={}
for i,a in enumerate(A):
    I=lambda k:int.from_bytes(q[k][i][:32],'big') if q[k][i] else None
    if I('getMinDelay()') is not None: T[a]=dict(kind='oz',delay=I('getMinDelay()'),cards=M[a])
    elif I('delay()') is not None and I('delay()')<10**9 and I('GRACE_PERIOD()'): T[a]=dict(kind='comp',delay=I('delay()'),admin='0x'+q['admin()'][i][12:32].hex() if q['admin()'][i] else None,cards=M[a])
json.dump(T,open('/tmp/w14/tl/T.json','w'),indent=1)
for a,t in T.items(): print(a,t['kind'],t['delay'],t.get('admin',''),len(t['cards']),t['cards'][:3])
print('FDONE')
