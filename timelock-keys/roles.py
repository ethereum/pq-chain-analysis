exec(open('/tmp/w14/yr.py').read().split("R='0xb3bd")[0])
import json,sys
sys.path.insert(0,'/tmp/w14/fl')
from es import q
from eth_utils import keccak
from eth_abi import decode
S=lambda s:'0x'+keccak(text=s).hex()[:8];H=lambda s:'0x'+keccak(text=s).hex()
T=json.load(open('/tmp/w14/tl/T.json'));T={a:t for a,t in T.items() if t['delay']<10**9}
RN={'proposer':H('PROPOSER_ROLE'),'executor':H('EXECUTOR_ROLE'),'canceller':H('CANCELLER_ROLE'),'bypasser':H('BYPASSER_ROLE'),'admin':'0x'+'0'*64,'tladmin':H('TIMELOCK_ADMIN_ROLE'),'chainadmin':H('ADMIN_ROLE')}
G,RV=H('RoleGranted(bytes32,address,address)'),H('RoleRevoked(bytes32,address,address)')
def has(a,r,w):
    x=rpc('eth_call',[{'to':a,'data':S('hasRole(bytes32,address)')+r[2:]+'0'*24+w[2:]},B]).get('result');return bool(x and x!='0x' and int(x,16))
P=json.load(open('/tmp/w14/tl/who.json')) if __import__('os').path.exists('/tmp/w14/tl/who.json') else {}
def call(a,sig,data=''):
    x=rpc('eth_call',[{'to':a,'data':S(sig)+data},B]).get('result');return x if x and x!='0x' else None
def who(a):
    if a in P: return P[a]
    c=rpc('eth_getCode',[a,B])['result'];n=(len(c)-2)//2;d=dict(code=n)
    if n in(0,23): d['kind']='key'
    else:
        th=call(a,'getThreshold()');ow=call(a,'getOwners()')
        if th and ow:
            d.update(kind='safe',thr=int(th,16),owners=[x.lower() for x in decode(['address[]'],bytes.fromhex(ow[2:]))[0]])
            m=call(a,'getModulesPaginated(address,uint256)','0'*63+'1'+f'{20:064x}')
            d['mods']=[x.lower() for x in decode(['address[]','address'],bytes.fromhex(m[2:]))[0]] if m else []
        else:
            cf=call(a,'getConfig()');d['kind']='mcms' if cf and len(cf)>1000 else 'contract';o=call(a,'owner()')
            if cf: d['config']=cf
            if o and len(o)==66: d['owner']='0x'+o[-40:]
    P[a]=d;json.dump(P,open('/tmp/w14/tl/who.json','w'));return d
out=json.load(open('/tmp/w14/tl/roles.json')) if __import__('os').path.exists('/tmp/w14/tl/roles.json') else {}
for a,t in T.items():
    if a in out: continue
    if t['kind']=='comp':
        out[a]=dict(delay=t['delay'],kind='comp',admin=t['admin']);who(t['admin']) if t['admin'] else 0;json.dump(out,open('/tmp/w14/tl/roles.json','w'));print(a,'comp',t['delay'],t['admin'],{k:v for k,v in (P.get(t['admin'])or{}).items() if k in('kind','thr','code')},flush=True);continue
    c=set()
    for tp in(G,):
        for l in q(module='logs',action='getLogs',address=a,topic0=tp,fromBlock=0,toBlock=26738500):
            if len(l['topics'])>2: c.add((l['topics'][1],'0x'+l['topics'][2][-40:]))
    rn={v:k for k,v in RN.items()};d={}
    for r,w in c:
        if has(a,r,w): d.setdefault(rn.get(r,r[:10]),[]).append(w)
    for k in('executor','proposer'):
        if has(a,RN[k],'0x'+'0'*40): d.setdefault(k,[]).append('ANYONE')
    for k,v in d.items():
        for w in v:
            if w!='ANYONE' and w!=a and int(w,16): who(w)
    out[a]=dict(delay=t['delay'],kind='oz',roles=d);json.dump(out,open('/tmp/w14/tl/roles.json','w'))
    f=lambda w:w if w=='ANYONE' else 'ITSELF' if w==a else w[:10]+':'+(lambda p:p['kind']+(f" {p['thr']}/{len(p['owners'])}"+(f" m{len(p['mods'])}" if p['mods'] else '') if p['kind']=='safe' else ''))(P.get(w,{'kind':'?'}))
    print(a,t['delay'],{k:[f(w) for w in v] for k,v in d.items()},flush=True)
print('RDONE')
