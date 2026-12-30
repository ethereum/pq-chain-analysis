# every multisig row of the count: forged owner keys -> the power -> the money leaves. usage: run.py PORT OUT row...
import sys
from lib import *
RE=json.load(open('reach.json')); NE=json.load(open('../dpow/nest.json')); I=NE['I']; KD=NE['K']; DL=json.load(open('../dpow/facts.json'))['delay']
TOK=[(t['symbol'],t['address'].lower()) for t in json.load(open('../../../../tools/tokens.json'))['tokens'] if t['symbol']!='ETH']
TOK+=list(json.load(open('extra.json')).items()); HO=json.load(open('../downers/hold.json')); VT=json.load(open('../dten/val.json')) if __import__('os').path.exists('../dten/val.json') else {}; XT=[('waUSDC','0xd4fa2d31b7968e448877f69a96de69f5de8cd23e'),('PRIME asset','0x6ad038ca6c04e885630851278ca0a856ad9a66cc')]
DI='0x'+'33'*19+'01'; CI='0x'+'33'*19+'02'; ATT2=ATT; p32=lambda a:bytes(12)+bytes.fromhex(a[2:]); hb=lambda x:bytes.fromhex(x[2:])
full=lambda p:next(x for x in list(RE)+[a for t in RE.values() for a in t]+[y for t in RE.values() for q,_ in t.values() for y in q] if x[2:].startswith(p))
import itertools
def pick(m,short=False):
    # the owners to use: plain keys first, then multisigs whose own owners can sign
    t,ow=I[m]; c=[o for o in ow if KD.get(o,'').startswith('eoa')]+[o for o in ow if o in I]
    assert len(c)>=t,(m,'too few usable owners'); return c[:t-1] if short else c[:t]
def keys(m): return set().union(*[{o} if o not in I else keys(o) for o in pick(m)])
SENDER={}
class Run:
    def __init__(s,f): s.f=f
    def ms(s,m,to,data,short=False):
        f=s.f; ow=pick(m,short)
        if len(f.rpc('eth_getCode',[m,'latest']))<4 : raise SystemExit('no code')
        if f.sc(m,'VERSION()').__class__ is dict or f.sc(m,'nonce()').__class__ is dict or f.sc(m,'nonce()')=='0x':   # MultiSigWallet: submit, confirm
            n=int(f.sc(m,'transactionCount()'),16); r=f.tx(ow[0],m,cd('submitTransaction(address,uint256,bytes)',(to,0,hb(data)))); assert r['ok'],r
            for o in ow[1:]: r=f.tx(o,m,cd('confirmTransaction(uint256)',(n,)))
            ex=lambda:f.sc(m,'transactions(uint256)',(n,))
            if short: r=f.tx(ow[0],m,cd('executeTransaction(uint256)',(n,))); r['ok']=int(ex()[194:258] or '0',16)==1; r['why']='recorded, not executed'
            else: r['ok']=int(ex()[194:258] or '0',16)==1
            return r
        n=int(f.sc(m,'nonce()'),16); h=hb(f.sc(m,'getTransactionHash(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,uint256)',(to,0,hb(data),0,0,0,0,Z,Z,n)))
        for o in ow:
            ap=cd('approveHash(bytes32)',(h,)); r=f.tx(o,m,ap) if o not in I else s.ms(o,m,ap); assert r.get('ok'),(m,o,why(r))
        sg=b''.join(p32(o)+bytes(32)+b'\1' for o in sorted(ow,key=lambda x:int(x,16)))
        # a guard may take only an owner as the sender, so one of the forged keys sends
        return f.tx(SENDER.get(m) or [o for o in ow if o not in I][0] if any(o not in I for o in ow) else '0x'+'22'*20,m,cd('execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)',(to,0,hb(data),0,0,0,0,Z,Z,sg)),gas=20000000)
    def skip(s,sec): s.f.rpc('evm_increaseTime',[int(sec)+1]); s.f.rpc('evm_mine',[])
    def now(s): return int(s.f.rpc('eth_getBlockByNumber',['latest',False])['timestamp'],16)
    def tl(s,m,T,to,data,wait=None):
        # schedule and execute on a TimelockController; returns the last receipt, says if it refuses before the wait
        f=s.f; d=int(f.sc(T,'getMinDelay()'),16); b32=bytes(32); a=(to,0,hb(data),b32,keccak(hb(data)))
        r=s.ms(m,T,cd('schedule(address,uint256,bytes,bytes32,bytes32,uint256)',a+(d,)))
        if not r['ok']: return r
        e=cd('execute(address,uint256,bytes,bytes32,bytes32)',a)
        if d and not hasattr(s,'early'): sn=f.rpc('evm_snapshot',[]); s.early=s.ms(m,T,e)['ok']; f.rpc('evm_revert',[sn])
        s.skip(d); r=s.ms(m,T,e)
        if not r['ok']: r2=f.tx('0x'+'22'*20,T,e); r=r2 if r2['ok'] else r; s.who='anyone executes' if r2['ok'] else ''
        return r
    def held(s,a):
        o={}
        for n,t in ([(q,VT['price'][q]['address'].lower()) for q in VT[a]['t']] if a in VT else TOK+XT if a not in HO else [q for q in TOK if q[0].lower() in {y[0].lower() for y in HO[a]}]):
            x=s.f.sc(t,'balanceOf(address)',(a,))
            if isinstance(x,str) and len(x)==66 and int(x,16): o[n]=(t,int(x,16))
        return o,int(s.f.rpc('eth_getBalance',[a,'latest']),16)
    def drain(s,a):
        h,e=s.held(a); r=s.f.tx(ATT,a,cd('go(address[],address)',([t for t,_ in h.values()],ATT)),gas=15000000); return r,h,e
def upg(f,PA,a,impl=DI):
    c=f.rpc('eth_getCode',[PA,'latest'])
    return cd('upgrade(address,address)',(a,impl)) if '99a88ec4' in c else cd('upgradeAndCall(address,address,bytes)',(a,impl,b''))
def dec(f,h): 
    o={}
    for n,(t,b) in h.items(): o[n]=round(b/10**int(f.sc(t,'decimals()'),16),4)
    return o
# ---- the powers that are not a plain upgrade ----
def linea(r,m,a):
    f=r.f; g=lambda n:r.ms(m,a,cd('grantRole(bytes32,address)',(keccak(text=n),m)))['ok']; ok=[g('SET_YIELD_MANAGER_ROLE'),g('YIELD_PROVIDER_STAKING_ROLE')]
    ok.append(r.ms(m,a,cd('setYieldManager(address)',(CI,)))['ok']); b=int(f.rpc('eth_getBalance',[a,'latest']),16); x=r.ms(m,a,cd('transferFundsForNativeYield(uint256)',(b,))); return ok+[x['ok'] or why(x)]
def oft(r,m,a,by,eid,usdt):
    f=r.f; EP='0x'+f.sc(a,'endpoint()')[-40:]; tok='0x'+f.sc(a,'token()')[-40:]; b=bal(f,tok,a); ok=[by(a,cd('setPeer(uint32,bytes32)',(eid,p32(ATT))))['ok']]
    dcm=int(f.sc(tok,'decimals()'),16); sh=10**(dcm-6); left=b//sh
    while left:
        q=min(left,2**64-1); left-=q; msgs=[bytes([0,k])+p32(ATT)+q.to_bytes(8,'big') for k in(1,2,0)] if usdt else [p32(ATT)+q.to_bytes(8,'big')]
        for ms_ in msgs:
            b0=bal(f,tok,a); x=f.tx(EP,a,cd('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)',((eid,p32(ATT),1),keccak(ms_),ms_,ATT,b'')))
            if x['ok'] and bal(f,tok,a)<b0: ok.append(True); break
        else: ok.append(why(x)); break
    return ok
def eternal(r,m,a): v=int(r.f.sc(a,'version()'),16); return [r.ms(m,a,cd('upgradeTo(uint256,address)',(v+1,DI)))['ok']]
def main(port,rows,out):
    f=Fork(BLK,port); code=lambda n:json.load(open(f'fx/out/D.sol/{n}.json'))['deployedBytecode']['object']
    f.rpc('anvil_setCode',[DI,code('D')]); f.rpc('anvil_setCode',[CI,code('C')])
    import importlib; sys.modules["run"]=sys.modules[__name__]; SP=importlib.import_module("special").SP
    for row in rows:
        m={'8d358b8a':'0x8d358b8ae881f8ea92c3d07783abca21727c6309','33333333':'0x33333333bd7045f1a601a1e289d7ab21036fb5ef'}.get(row) or full(row)
        if m not in I: t,o=int(f.sc(m,'getThreshold()'),16),OW(f,m); I[m]=(t,o); KD.update({x:'eoa' for x in o})
        T=RE.get(m) or {'8d358b8a':{'0x19ebb35279a16207ec4ba82799cc64715065f7f6':[['0x4acd2c83616d42b87788ecef4039e7355dd23a39'],['x','proposer role']]},'33333333':{'0x056b269eb1f75477a8666ae8c7fe01b64dd55ecc':[['0x41c838664a9c64905537ff410333b9f5964cc596','0x3d3c41419ab401cd25055e8f9421d7d96d887885'],['proxy admin','owner','proposer role']]}}[row]
        g=f.rpc('eth_getStorageAt',[m,'0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8','latest']); print('##',row,'threshold',I[m][0],'of',len(I[m][1]),'keys used',len(keys(m)),'guard',int(g,16),flush=True)
        for a,(p,ks) in T.items():
            sn=f.rpc('evm_snapshot',[]); r=Run(f)
            try:
                PA=p[0] if p else None; res=None; h0,e0=r.held(a)
                if a in SP: res=SP[a](r,m,a,p)
                elif row=='892bb7ee': res=linea(r,m,a)
                elif row=='a4e99d8d': res=oft(r,m,a,lambda to,d:r.ms(m,to,d),30110,True)
                elif row=='42f38ec5': res=eternal(r,m,a)
                elif not p: # the proxy's own admin, or a role that may upgrade
                    x=r.ms(m,a,cd('upgradeTo(address)',(DI,)) if ks[0]=='proxy admin' else cd('upgradeToAndCall(address,bytes)',(DI,b''))); res=[x['ok'] or why(x)]
                elif len(p)==1 and ks[-1]=='owner': 
                    sh=f.rpc('evm_snapshot',[]); q=r.ms(m,PA,upg(f,PA,a),short=True); print('  one key short:','WORKED' if q['ok'] else why(q),flush=True); f.rpc('evm_revert',[sh]); x=r.ms(m,PA,upg(f,PA,a)); res=[x['ok'] or why(x)]
                elif ks[0]=='proxy admin': x=r.tl(m,p[1],PA,upg(f,PA,a)); res=[x['ok'] or why(x),'early:',getattr(r,'early',None),getattr(r,'who','')]
                else: x=r.tl(m,p[0],a,cd('upgradeToAndCall(address,bytes)',(DI,b''))); res=[x['ok'] or why(x),'early:',getattr(r,'early',None),getattr(r,'who','')]
                x,_,_=r.drain(a); h1,e1=r.held(a); left={n:b for n,(t,b) in h1.items()}
                print('  ',a[:10],res,'pay',x['ok'] or why(x),'| before',dec(f,h0),'ETH',round(e0/1e18,4),'| left',left,e1,flush=True)
            except BaseException as e: print('  ',a[:10],'ERROR',type(e).__name__,str(e)[:300],flush=True)
            f.rpc('evm_revert',[sn])
    print('END',flush=True); f.close()
if __name__=='__main__': main(int(sys.argv[1]),sys.argv[3:],sys.argv[2])
