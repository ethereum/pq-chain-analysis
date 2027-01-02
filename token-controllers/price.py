# price.py: for every token of univ.json: on-chain supply, decimals, symbol at the block, and its price by address (DefiLlama; else what an ERC-4626 share converts to). Writes tok.json
import json,urllib.request,time,subprocess,concurrent.futures as cf
from eth_abi import encode,decode
from eth_utils import keccak
N='http://127.0.0.1:8546/s4338';B=hex(26740000);MC='0xca11bde05977b3631167028862be2a173976ca11'
sel=lambda s:keccak(text=s)[:4]
def rpc(m,p):
    for t in range(5):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(N,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'Content-Type':'application/json'}),timeout=120))
        except Exception as x: time.sleep(2)
    return {}
CAPPED=open('/home/user/workspace/repo/.amp/in/orb-backup/hold2/capped.hex').read().strip();CA='0x'+'7c'*20
def mc(cs,n=200,g=300000):
    # many read calls in one, each with its own gas limit, so that one old contract can't burn the gas of all
    out=[]
    for i in range(0,len(cs),n):
        c=cs[i:i+n];d='0x'+(sel('go((address,bytes)[],uint256)')+encode(['(address,bytes)[]','uint256'],[[(a,x) for a,x in c],g])).hex()
        r=rpc('eth_call',[{'to':CA,'data':d,'gas':hex(500_000_000)},B,{CA:{'code':CAPPED}}]).get('result')
        if r and len(r)>2: out+=decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0]
        elif n>1: out+=mc(c,max(1,n//8),g)
        else: out.append((False,b''))
    return out
u=lambda r:int.from_bytes(r[1][:32],'big') if r[0] and len(r[1])>=32 else None
def txt(r):
    if not r[0]: return ''
    try: return decode(['string'],r[1])[0][:20]
    except Exception: return r[1][:32].rstrip(b'\0').decode('latin1')[:20]
if __name__=='__main__':
    U=json.load(open('univ.json'));A=sorted(U);print(len(A))
    S=[u(x) for x in mc([(a,sel('totalSupply()')) for a in A])];A=[a for a,s in zip(A,S) if s];S=[s for s in S if s];print('with supply',len(A))
    D=[u(x) for x in mc([(a,sel('decimals()')) for a in A])];Y=[txt(x) for x in mc([(a,sel('symbol()')) for a in A])]
    P={}
    def g(c):
        for t in range(4):
            try: return json.load(urllib.request.urlopen(urllib.request.Request('https://coins.llama.fi/prices/current/'+','.join('ethereum:'+a for a in c),headers={'User-Agent':'Mozilla/5.0'}),timeout=60))['coins']
            except Exception: time.sleep(3)
        return {}
    with cf.ThreadPoolExecutor(4) as ex:
        for r in ex.map(g,[A[i:i+80] for i in range(0,len(A),80)]):
            for k,v in r.items(): P[k.split(':')[1].lower()]=(v['price'],v.get('confidence'),v.get('decimals'),v.get('symbol'))
    print('priced',len(P))
    AS=mc([(a,sel('asset()')) for a in A]);CV=mc([(a,sel('convertToAssets(uint256)')+encode(['uint256'],[10**(d if d is not None and d<40 else 18)])) for a,d in zip(A,D)])
    T={}
    for a,s,d,y,asr,cv in zip(A,S,D,Y,AS,CV):
        T[a]=dict(sym=y or U[a]['sym'],dec=d if d is not None else 0,sup=s,src=U[a]['src'],px=P.get(a),asset='0x'+asr[1][12:32].hex() if asr[0] and len(asr[1])==32 else None,cv=u(cv))
    json.dump(T,open('tok.json','w'));print('DONE')
