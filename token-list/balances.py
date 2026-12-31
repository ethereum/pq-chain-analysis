# usage: ETH_RPC_URL=... uv run --with eth-abi,eth-utils,'eth-hash[pycryptodome]' python3 balances.py BLOCK WALLETS_FILE [EXTRA_TOKENS_FILE] > out.tsv
# reads balanceOf for every token of tokens.tsv (and the extra ones) through Multicall3 at BLOCK; prints wallet, token, raw balance when it isn't zero
import sys,os,json,time,urllib.request
from eth_abi import encode,decode
from eth_utils import keccak
MC='0xca11bde05977b3631167028862be2a173976ca11';B=hex(int(sys.argv[1]));U=os.environ['ETH_RPC_URL'];SEL=keccak(text='balanceOf(address)')[:4]
def rpc(m,p):
    e=''
    for i in range(6):
        try:
            r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'Content-Type':'application/json'}),timeout=180))
            if 'result' in r: return r['result']
            e=str(r['error'])
            if any(x in e for x in('gas','revert','timeout','limit')): return None
        except Exception as x: e=type(x).__name__
        time.sleep(2)
    raise SystemExit('the node gave no answer: '+e[:60])
def mc(L,n=250):
    out=[]
    for i in range(0,len(L),n):
        c=L[i:i+n];r=rpc('eth_call',[{'to':MC,'data':'0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(t,True,d) for t,d in c]]).hex(),'gas':hex(500000000)},B])
        if r is None:
            if len(c)==1: print('no answer',c[0][0],file=sys.stderr);out.append(None);continue
            h=len(c)//2;out+=mc(c[:h],h)+mc(c[h:],len(c)-h);continue
        out+=[x[1] if x[0] else None for x in decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0]]
    return out
T=[l.split('\t')[0] for l in open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'tokens.tsv'))][1:]
if len(sys.argv)>3: T=sorted(set(T)|{l.split()[0].lower() for l in open(sys.argv[3]) if l.strip()})
for w in [l.split()[0].lower() for l in open(sys.argv[2]) if l.strip()]:
    for t,b in zip(T,mc([(t,SEL+bytes(12)+bytes.fromhex(w[2:])) for t in T])):
        v=int.from_bytes(b[:32],'big') if b and len(b)>=32 else 0
        if v: print(w,t,v,sep='\t',flush=True)
    print('done',w,file=sys.stderr)
