exec(open('/tmp/w14/yr.py').read().split("R='0xb3bd")[0])
import json
from eth_abi import encode,decode
from eth_utils import keccak
P=json.load(open('/tmp/w14/px.json'));P.update(json.load(open('/tmp/w14/px2.json')));P={k.lower():v for k,v in P.items() if v[0]}
T=sorted({'0x'+l.split()[4] for l in open('/tmp/w14/fl/more0.txt') if len(l.split())==7})
MC='0xca11bde05977b3631167028862be2a173976ca11';S=lambda s:keccak(text=s)[:4]
def many(cs):
    out=[]
    for i in range(0,len(cs),30):
        d='0x'+(S('aggregate3((address,bool,bytes)[])')+encode(['(address,bool,bytes)[]'],[[(a,True,c) for a,c in cs[i:i+30]]])).hex()
        r=rpc('eth_call',[{'to':MC,'data':d,'gas':hex(500000000)},B]);
        if 'result' not in r: print(str(r)[:200]);out+=[None]*len(cs[i:i+30]);continue
        out+=[(x[1] if x[0] and len(x[1])>=32 else None) for x in decode(['(bool,bytes)[]'],bytes.fromhex(r['result'][2:]))[0]]
    return out
I=lambda b:int.from_bytes(b[:32],'big') if b else None;AD=lambda b:'0x'+b[12:32].hex() if b else None
dec=[I(x) for x in many([(t,S('decimals()')) for t in T])];sym=many([(t,S('symbol()')) for t in T]);und=[AD(x) for x in many([(t,S('UNDERLYING_ASSET_ADDRESS()')) for t in T])];ass=[AD(x) for x in many([(t,S('asset()')) for t in T])]
dec=[d if d is not None and d<=30 else 18 for d in dec]
sh=[I(x) for x in many([(t,S('convertToAssets(uint256)')+encode(['uint256'],[10**d])) for t,d in zip(T,dec)])]
orc=[I(x) for x in many([('0x54586be62e3c3580375ae3723c145253060ca0c2',S('getAssetPrice(address)')+encode(['address'],[t])) for t in T])]
vp=[I(x) for x in many([(t,S('get_virtual_price()')) for t in T])]
def sy(b):
    if not b: return '?'
    try: return (b[64:64+int.from_bytes(b[32:64],'big')] if len(b)>64 else b).rstrip(b'\0').decode()[:24]
    except Exception: return '?'
Q={};no=[]
for _ in range(2):
    for t,d,s,u,a,x,o,v in zip(T,dec,sym,und,ass,sh,orc,vp):
        s=sy(s)
        if t in Q or 'ebt' in s: continue
        p=None
        if u in P: p=P[u][0];h='lending'
        elif (a in P or a in Q) and x: z=P.get(a) or Q[a];p=x/10**z[1]*z[0];h='vault'
        elif o: p=o/1e8;h='oracle'
        elif v and d==18 and ('crv' in s.lower()): p=v/1e18*(1533.72 if 'eth' in s.lower() and 'usd' not in s.lower() else 1);h='curve'
        if p and p<1e6: Q[t]=[p,d,s,h]
Q['0xae7ab96520de3a18e5e111b5eaab095312d7fe84']=[1533.0,18,'stETH','x']
json.dump(Q,open('/tmp/w14/fl/px3.json','w'));print(len(T),len(Q));print([(t[2:10],v[2],round(v[0],3),v[3]) for t,v in Q.items()]);print('NOT',[(t[2:10],sy(s)) for t,s in zip(T,sym) if t not in Q and 'ebt' not in sy(s)][:300])
