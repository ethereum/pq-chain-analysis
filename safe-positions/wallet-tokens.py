# tokens our wallets hold that the value tool doesn't price: every token each ever received, balance at 26,740,000, DefiLlama's price
import json,os,re,time,glob,urllib.request
from eth_abi import encode,decode
from Crypto.Hash import keccak
sel=lambda t:keccak.new(digest_bits=256,data=t.encode()).digest()[:4]; KEY=os.environ['ETHERSCAN_API_KEY']; B=hex(26740000); M='0xca11bde05977b3631167028862be2a173976ca11'
def get(u,n=8):
    for t in range(n):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(u,headers={'User-Agent':'curl/8'}),timeout=60))
        except Exception: time.sleep(2)
def rpc(m,p): return json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/s4338',json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'content-type':'application/json'}),timeout=120))
def mc(cs,k=300):
    o=[]
    for i in range(0,len(cs),k):
        d='0x'+(sel('aggregate3((address,bool,bytes)[])')+encode(['(address,bool,bytes)[]'],[[(t,True,x) for t,x in cs[i:i+k]]])).hex(); r=rpc('eth_call',[{'to':M,'data':d,'gas':hex(400_000_000)},B])
        if 'result' not in r: 
            if k==1: o.append(b''); continue
            o+=mc(cs[i:i+k],max(1,k//6)); continue
        o+=[b if ok else b'' for ok,b in decode(['(bool,bytes)[]'],bytes.fromhex(r['result'][2:]))[0]]
    return o
L=[l.split() for l in open('/tmp/oldall.txt')]; T=json.load(open('tok.json')) if os.path.exists('tok.json') else {}
for n,(a,_) in enumerate(L):
    if a in T: continue
    t={}; sb=0
    for pg in range(10):
        for tr in range(20):
            r=(get(f'https://api.etherscan.io/v2/api?chainid=1&module=account&action=tokentx&address={a}&startblock={sb}&endblock=26740000&page=1&offset=1000&sort={"desc" if pg==0 else "asc"}&apikey={KEY}') or {}).get('result')
            if isinstance(r,list): break
            time.sleep(1.2)
        for x in r: t[x['contractAddress'].lower()]=x['tokenSymbol']
        if len(r)<1000: break
        sb=0 if pg==0 else int(r[-1]['blockNumber'])
    T[a]=t; time.sleep(.21)
    if n%25==0: json.dump(T,open('tok.json','w')); print(n,flush=True)
json.dump(T,open('tok.json','w'))
J=json.load(open('/home/user/workspace/rwal/tools/tokens.json')); PR={t['address'].lower() for k in('tokens','deposits','vaults') for t in J[k]}
Q=[(a,t) for a,_ in L for t in T[a] if t not in PR]; print('pairs',len(Q),flush=True); b=mc([(t,sel('balanceOf(address)')+encode(['address'],[a])) for a,t in Q]); I=lambda x:int.from_bytes(x[:32],'big') if len(x)>=32 else 0
H=[(a,t,I(x)) for (a,t),x in zip(Q,b) if I(x)]; U=sorted({t for _,t,_ in H}); D=dict(zip(U,[I(x) for x in mc([(t,sel('decimals()')) for t in U])])); P={}
for i in range(0,len(U),60): P.update({k[9:]:v for k,v in ((get('https://coins.llama.fi/prices/historical/1798577879/'+','.join('ethereum:'+t for t in U[i:i+60])+'?searchWidth=12h') or {}).get('coins') or {}).items() if v.get('confidence',1)>=.8})
R={}
for a,t,q in H:
    if t in P: 
        u=q/10**D[t]*P[t]['price']
        if u>=1000: R.setdefault(a,[]).append((round(u),T[a][t],t,q))
nm=dict(L); json.dump(R,open('res.json','w'))
for a,v in sorted(R.items(),key=lambda z:-sum(x[0] for x in z[1])): v.sort(reverse=True); print(a[2:10],nm[a][:34],sum(x[0] for x in v),'; '.join(f'{x[1]} {x[0]}' for x in v[:4]))
print('END')
