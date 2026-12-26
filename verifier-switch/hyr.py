"""Hyperlane end to end: a message signed by test validators through the real Mailbox and real modules; only validator addresses in the module's own code change."""
import functools; print=functools.partial(print,flush=True)
from d1 import node
from fk import *
import yaml,sys,re,subprocess,itertools
B=hex(26700000); MB='0xc005dc82818d67af737725bd4bf75435d065d239'; MC='0xca11bde05977b3631167028862be2a173976ca11'; kk=keccak; Bx=lambda h:bytes.fromhex(h[2:]); w32=lambda a:Bx(a).rjust(32,b'\0')
KEY=[Account.from_key(kk(b'hyperlane test validator %d'%i)) for i in range(12)]
def ec(to,s,a=()): return node('eth_call',[{'to':to,'data':cd(s,a)},B])
C_={}
def code(a):
    if a not in C_: C_[a]=Bx(node('eth_getCode',[a,B]))
    return C_[a]
def leafmeta(m,ms,sign,OV,LV,short):
    r=ec(m,'validatorsAndThreshold(bytes)',(ms,)); ty=ec(m,'moduleType()'); ty=int(ty,16) if isinstance(ty,str) and len(ty)>2 else None
    if not isinstance(r,str) or len(r)<130: LV.append((m,'other',ty)); return b''
    v,t=decode(['address[]','uint8'],Bx(r)); v=[x.lower() for x in v]; origin=ms[5:9]; mid=kk(ms); hook=b'\x11'*32; idx=7
    c=code(m); n=t
    have=[]                       # one test key per real validator, the same for every module it sits on
    for x in v[:]:
        k=VAL.setdefault(x,KEY[len(VAL)%12] if len(VAL)<12 else Account.from_key(kk(x.encode()))); have.append(k)
    use=have[:t]; sel=v[:t]
    for x,k in zip(sel,use):
        if x in short: continue
        assert Bx(x) in c; c=c.replace(Bx(x),Bx(k.address))
    OV[m]={'code':'0x'+c.hex()}; LV.append((m,'multisig',ty,t,len(v)))
    dom=kk(origin+hook+b'HYPERLANE')
    if ty==4 or ty==5 and False: pass
    if ty==3 or ty==4:            # 3 MERKLE_ROOT_MULTISIG, 4? handled by type below
        pass
    if ty==MR:
        proof=[bytes([i+1])*32 for i in range(32)]; node_=mid
        for i in range(32): node_=kk(proof[i]+node_) if (idx>>i)&1 else kk(node_+proof[i])
        head=hook+idx.to_bytes(4,'big')+mid+b''.join(proof)+idx.to_bytes(4,'big'); root=node_
    else: root=b'\x22'*32; head=hook+root+idx.to_bytes(4,'big')
    dg=kk(b'\x19Ethereum Signed Message:\n32'+kk(dom+root+idx.to_bytes(4,'big')+mid))
    s=b''
    for k in use: z=Account.unsafe_sign_hash(dg,k.key); s+=w(z.r)+w(z.s)+bytes([z.v])
    return head+s
MR=4; MI=5
def tree(n,ms,want,sign,OV,LV,short,d=0):
    r=ec(n,'route(bytes)',(ms,))
    if isinstance(r,str) and len(r)==66: return tree('0x'+r[-40:],ms,want,sign,OV,LV,short,d+1)
    r=ec(n,'modulesAndThreshold(bytes)',(ms,))
    if isinstance(r,str) and len(r)>=130:
        l,t=decode(['address[]','uint8'],Bx(r)); l=[x.lower() for x in l]; res=[]
        for x in l: o,lv={},[]; res.append((tree(x,ms,want,sign,o,lv,short,d+1),o,lv))
        pick=sorted(range(len(l)),key=lambda i:(-int(any(z[0]==want for z in res[i][2])),any(z[1]=='other' and z[2] not in(0,7,None) for z in res[i][2]),i))[:t]
        off=8*len(l); h=b''; b=b''
        for i in range(len(l)):
            if i in pick: h+=(off+len(b)).to_bytes(4,'big')+(off+len(b)+len(res[i][0])).to_bytes(4,'big'); b+=res[i][0]; OV.update(res[i][1]); LV+=res[i][2]
            else: h+=bytes(8)
        return h+b
    return leafmeta(n,ms,sign,OV,LV,short)
TOK={'ezETH':'0xbf5495efe5db9ce00f80364c8b423567e58d2110','USDC':'0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48','USDT':'0xdac17f958d2ee523a2206206994597c13d831ec7','WETH':'0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2','XAUt':'0x68749665ff8d2d112fa859aa293f07a622782f38','M':'0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'}
def deliver(route,origin,sender,body,want,short=(),real=False,quiet=False,who=None):
    global VAL; VAL={}
    ms=b'\3'+(77).to_bytes(4,'big')+origin.to_bytes(4,'big')+sender+(1).to_bytes(4,'big')+w32(route)+body
    r=ec(route,'interchainSecurityModule()'); root='0x'+r[-40:] if isinstance(r,str) and len(r)==66 and int(r,16) else '0x'+ec(MB,'defaultIsm()')[-40:]
    OV,LV={},[]; meta=tree(root,ms,want,True,OV,LV,set(short)); to=who or '0x'+body[12:32].hex(); q=[(t,True,Bx(cd('balanceOf(address)',[to]))) for t in TOK.values()]+[(MC,True,Bx(cd('getEthBalance(address)',[to])))]
    x=node('eth_call',[{'from':'0x'+'22'*20,'to':MC,'data':cd('aggregate3((address,bool,bytes)[])',[q+[(MB,True,Bx(cd('process(bytes,bytes)',[meta,ms])))]+q]),'gas':hex(30000000)},B]+([OV] if not real else []))
    if not isinstance(x,str): return str(x)[:200],LV
    y=decode(['(bool,bytes)[]'],Bx(x))[0]; n=len(q); I=lambda z:int.from_bytes(z[1],'big') if z[1] else 0
    return ((y[n][0],{k:I(y[n+1+i])-I(y[i]) for i,k in enumerate(list(TOK)+['ETH']) if I(y[n+1+i])!=I(y[i])},(y[n][1][68:].rstrip(b'\0')[:60] or y[n][1].hex()[:20]) if not y[n][0] else ''),LV)
G=lambda *a:subprocess.run(['git','-C','/home/user/workspace/repo',*a],capture_output=True,text=True).stdout
def card(k):
    p=next(x for x in G('ls-tree','--name-only','origin/main','findings/','triage/').split() if k in x and 'signer-quorum' in x); return yaml.safe_load(G('show','origin/main:'+p).split('\n---\n',1)[0][4:])
if __name__=='__main__':
    for k in sys.argv[1:]:
        y=card(k); me=y['contract']['address']; print('\n==',k,y['severity'],y['value']['usd'],me,'type',ec(me,'moduleType()')[-1])
        seen=set()
        for c in y['checks']:
            d=str(c.get('data') or '')
            if d.startswith('0x56d5d475') and 'is' in c and c.get('from','').lower()==MB:
                o,s,b=decode(['uint32','bytes32','bytes'],bytes.fromhex(d[10:])); 
                g,LV=deliver(c['call'].lower(),o,s,b,me); print(' ',c['id'],c['says'][:120]); print('    all keys',g); print('    path',[(x[0][:10],)+x[1:] for x in LV])
                ms=[x for x in LV if x[1]=='multisig']; 
                for x in ms:
                    v,t=decode(['address[]','uint8'],Bx(ec(x[0],'validatorsAndThreshold(bytes)',(b'',)))); print('    one key short on',x[0][:10],f'{t}/{len(v)}',deliver(c['call'].lower(),o,s,b,me,short=[v[t-1].lower()])[0])
                print('    real validators',deliver(c['call'].lower(),o,s,b,me,real=True)[0])
