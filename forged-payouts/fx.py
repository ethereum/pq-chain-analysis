import json,urllib.request
import os
U=os.environ['RPC']  # archive node; it must accept eth_call with state overrides
def rpc(m,*p):
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':list(p)}).encode(),{'content-type':'application/json'}),timeout=90))
    return r.get('result',r.get('error'))
def w(x): return (hex(x)[2:] if isinstance(x,int) else x.replace('0x','')).rjust(64,'0')
import subprocess
B=hex(26720000)
def sh(*a):
    r=subprocess.run(a,capture_output=True,text=True)
    if r.returncode: raise Exception(r.stderr[:300])
    return r.stdout.strip()
def c(to,sig,*a,fr=None,blk=B,ov=None):
    p={'to':to,'data':sh('cast','calldata',sig,*map(str,a))}
    if fr:p['from']=fr
    return rpc('eth_call',*([p,blk]+([ov] if ov else [])))
k=lambda s: sh('cast','keccak',s)
import urllib.request
F=os.environ['FORK']  # anvil on RPC at block 26,720,000, for debug_traceCall only
def fr(m,*p):
    r=json.load(urllib.request.urlopen(urllib.request.Request(F,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':list(p)}).encode(),{'content-type':'application/json'}),timeout=120)); return r.get('result',r.get('error'))
PK=sorted([k(f'pq-chain-analysis test signer {i}') for i in range(1,8)],key=lambda x:int(sh('cast','wallet','address',x),16)); AD=[sh('cast','wallet','address',x).lower() for x in PK]
sg=lambda i,h: sh('cast','wallet','sign','--no-hash','--private-key',PK[i],h)
X='0x'+'99'*20; ATT='0x'+'aa'*20
USDC='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
def bal(tok,slot,who,amt): return {tok:{'stateDiff':{sh('cast','index','address',who,str(slot)):'0x%064x'%amt}}}
def setov(ov):
    for a,o in ov.items():
        if 'code' in o: fr('anvil_setCode',a,o['code'])
        if 'balance' in o: fr('anvil_setBalance',a,o['balance'])
        for s,v in o.get('stateDiff',{}).items(): fr('anvil_setStorageAt',a,s,v)
def digests(to,data,ov={},frm=X,value=None):
    """hashes handed to ecrecover, in order, and the outcome"""
    s=fr('evm_snapshot'); setov(ov)
    p={'to':to,'from':frm,'data':data,'gas':'0x4c4b40'}
    if value:p['value']=value
    t=fr('debug_traceCall',p,'latest',{'enableMemory':True,'disableStorage':True}); fr('evm_revert',s)
    if 'structLogs' not in t: return t
    out=[]
    for l in t['structLogs']:
        if l['op'] in('STATICCALL','CALL','CALLCODE','DELEGATECALL'):
            st=l['stack']; a=int(st[-2],16)
            if a==1:
                off=int(st[-3] if l['op'] in('STATICCALL','DELEGATECALL') else st[-4],16); mem=''.join(x.replace('0x','') for x in l['memory']); out.append('0x'+mem[off*2:off*2+64])
    return out,t.get('failed'),str(t.get('returnValue'))[:140]
def sim(to,data,ov=None,frm=X,blk=B,value=None):
    p={'to':to,'from':frm,'data':data}
    if value:p['value']=value
    return rpc('eth_call',*([p,blk]+([ov] if ov else [])))
def code(a,rep,blk=B):
    c=rpc('eth_getCode',a,blk)
    for o,n in rep: assert o.replace('0x','').lower() in c,o; c=c.replace(o.replace('0x','').lower(),n.replace('0x','').lower())
    return c
cd=lambda *a: sh('cast','calldata',*map(str,a))
def cdr(sel,types,*a): return sel+sh('cast','abi-encode','f('+types+')',*map(str,a))[2:]
Z65='0x'+'11'*32+'22'*32+'1b'
RUN='0x'+'77'*20; RC=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'R.hex')).read().strip()
def multi(calls): return sh('cast','abi-encode','f(address[],bytes[])','['+','.join(c[0] for c in calls)+']','['+','.join(c[1] for c in calls)+']')
bo=lambda t,who=ATT: (t,cd('balanceOf(address)',who))
def forged(a,mk,n,ov,pre=[],tok=None,frm=X,order=None,skip=0,**kw):
    """find the digests with dummy signatures, sign them, run; returns the call data and the result with the attacker's balance"""
    ovr={**ov,RUN:{'code':RC}}; calls=lambda s: pre+[(a,mk(s))]+([bo(tok)] if tok else [])
    # a dummy that recovers to some address: sign zero
    dm=[sg(i,'0x'+'00'*32) for i in range(n)]
    sigs=dm[:]
    for i in range(n):
        r=digests(RUN,multi(calls(sigs)),ovr,frm)
        if not isinstance(r,tuple) or len(r[0])<=i+skip: return None,r
        sigs[i]=sg(order[i] if order else i,r[0][i+skip])
    d=multi(calls(sigs)); return d,sim(RUN,d,ovr,frm),sigs
