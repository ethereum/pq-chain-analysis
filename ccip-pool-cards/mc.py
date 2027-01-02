import sys,os; sys.path.insert(0,'../t4582'); os.environ['ETH_RPC_URL']='http://127.0.0.1:8546/x4654'
from get import rpc
from eth_abi import encode,decode
from Crypto.Hash import keccak
N=26660000; k=lambda s:keccak.new(digest_bits=256,data=s.encode()).hexdigest()
def mc(L,step=300,n=N):
    """[(to, data)] -> [bytes or None], through Multicall3's tryAggregate"""
    o=[]
    for i in range(0,len(L),step):
        Q=[(t if t.startswith('0x') else '0x'+t,bytes.fromhex(d.removeprefix('0x'))) for t,d in L[i:i+step]]
        r=rpc('eth_call',{'to':'0xca11bde05977b3631167028862be2a173976ca11','data':'0xbce38bd7'+encode(['bool','(address,bytes)[]'],[False,Q]).hex(),'gas':hex(500000000)},hex(n))
        if r.startswith('ERR'):
            if step>1: o+=mc(L[i:i+step],max(1,step//4),n); continue
            o.append(None); continue
        o+=[b if s else None for s,b in decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0]]
    return o
W=lambda b:[int.from_bytes(b[i:i+32],'big') for i in range(0,len(b)//32*32,32)] if b else []
A=lambda a:a.removeprefix('0x').rjust(64,'0')
