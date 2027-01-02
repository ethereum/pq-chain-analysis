# does a mint really follow? the controller's account (given multicall code) grants itself the minter role or names itself, then mints to a stranger
import sys,json;sys.path.insert(0,'hold2')
from price import *
R=json.load(open('rank.json'));X='0x'+'99'*20;RL='0x363d3d373d3d3d363d73ca11bde05977b3631167028862be2a173976ca115af43d82803e903d91602b57fd5bf3';one=10**18
W_=json.load(open('tc/wide.json'));G=W_['G'];RO=json.load(open('tc/roles.json'));K=W_['K'];K.update(json.load(open('tc/kinds.json')))
c=lambda s,t,v:sel(s)+encode(t,v);MR=keccak(text='MINTER_ROLE')
def seq(w,tok,L):
    L=[(tok,c('totalSupply()',[],[])),(tok,c('balanceOf(address)',['address'],[X]))]+L+[(tok,c('balanceOf(address)',['address'],[X])),(tok,c('totalSupply()',[],[]))]
    d='0x'+(sel('aggregate3((address,bool,bytes)[])')+encode(['(address,bool,bytes)[]'],[[(t,True,x) for t,x in L]])).hex()
    r=rpc('eth_call',[{'from':X,'to':w,'data':d},B,{w:{'code':RL}}]).get('result')
    if not r: return None
    o=decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0];b=lambda z:int.from_bytes(z[1][:32],'big') if z[0] and len(z[1])>=32 else 0
    return min(b(o[-2])-b(o[1]),b(o[-1])-b(o[0])),[z[0] for z in o[2:-2]]
MINT=[('mint(address,uint256)',['address','uint256'],[X,one]),('mint(address,uint256,bytes)',['address','uint256','bytes'],[X,one,b'']),('mintTo(address,uint256)',['address','uint256'],[X,one]),('issue(address,uint256)',['address','uint256'],[X,one]),('minter_mint(address,uint256)',['address','uint256'],[X,one]),('pool_mint(address,uint256)',['address','uint256'],[X,one]),('crosschainMint(address,uint256)',['address','uint256'],[X,one])]
def own(w): return [('grantRole(bytes32,address)',['bytes32','address'],[MR,w]),('addMinter(address)',['address'],[w]),('setMinter(address)',['address'],[w]),('setMinter(address,bool)',['address','bool'],[w,True]),('updateMinter(address,bool)',['address','bool'],[w,True]),('configureMinter(address,uint256)',['address','uint256'],[w,one*10]),('setLimits(address,uint256,uint256)',['address','uint256','uint256'],[w,one*10,one*10])]
def xfer(tok): return (tok,c('transfer(address,uint256)',['address','uint256'],[X,one]))
res={}
for v,e,k,ts in R[int(sys.argv[1]):int(sys.argv[2])]:
    for a,d in ts.items():
        w=d['via'];out=[]
        for m in MINT:
            r=seq(w,a,[(a,c(*m))])
            if r and r[0]>0: out.append('mints directly: '+m[0]);break
        else:
            r=seq(w,a,[(a,c('mint(uint256)',['uint256'],[one])),xfer(a)])
            if r and r[0]>0: out.append('mints directly: mint(uint256)')
        if not out:
            for o in own(w):
                for m in MINT:
                    r=seq(w,a,[(a,c(*o)),(a,c(*m))])
                    if r and r[0]>0: out.append(f'names itself by {o[0].split("(")[0]}, then {m[0]}');break
                if out: break
        if 'CODE' in d['f']: out.append('CODE')
        res[e+a]=out;print(e[:10],k[1:],d['s'],f"{d['v']/1e6:,.0f}M",'via',w[:10],K.get(w,['?'])[0],'wait',round(d['wait']/3600),'h |',out or ('NOT SHOWN '+','.join(d['f'])),flush=True)
