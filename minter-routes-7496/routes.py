import json,urllib.request,re,sys
from eth_abi import encode,decode
from eth_utils import keccak
U='http://127.0.0.1:8546/s4338';MC='0xca11bde05977b3631167028862be2a173976ca11';EP='0x1a44076050125825900e736c501f859c50fe728c';E1='0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
def rpc(m,p): return json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=120))
def cd(s,ty=(),va=()): return keccak(text=s)[:4]+encode(list(ty),list(va))
def multi(c,bl):
    d=cd('aggregate3((address,bool,bytes)[])',['(address,bool,bytes)[]'],[[(t,True,x) for t,x in c]]);r=rpc('eth_call',[{'to':MC,'data':'0x'+d.hex()},hex(bl)])
    assert 'result' in r,r
    return decode(['(bool,bytes)[]'],bytes.fromhex(r['result'][2:]))[0]
A=lambda b:'0x'+b[-20:].hex() if isinstance(b,bytes) else b
NM={30101:'Ethereum',30102:'BNB Chain',30106:'Avalanche',30109:'Polygon',30110:'Arbitrum',30111:'Optimism',30168:'Solana',30184:'Base',30318:'Plume first chain',30370:'Plume'}
Q={}
def quorum(ds,bl):
    n=[d for d in ds if (d,bl) not in Q]
    if n:
        for d,(ok,x) in zip(n,multi([(d,cd('quorum()')) for d in n],bl)): Q[d,bl]=int.from_bytes(x[:32],'big') if ok and len(x)>=32 else None
def keys(u,bl):
    c,rc,oc,ot,r,o=u;quorum(list(r)+list(o),bl);f=lambda d:Q[d,bl] if Q[d,bl] is not None else 1
    req=sum(map(f,r));op=sum(sorted(map(f,o))[:ot]);odd=[d for d in list(r)+list(o) if Q[d,bl] is None]
    return req+op,len(r)+ot,odd
def who(y,bl):
    c=rpc('eth_getCode',[y,hex(bl)])['result']
    if int(y,16)==0: return 'none'
    if c=='0x' or c.startswith('0xef0100'): return 'plain key'
    (ok,x),(o2,y2)=multi([(y,cd('getThreshold()')),(y,cd('getMinDelay()'))],bl)
    if ok and len(x)==32: return f'Safe {int.from_bytes(x,"big")}'
    return 'timelock' if o2 and len(y2)==32 else 'contract'
if __name__=='__main__':
    out=[]
    for m in json.load(open('/tmp/mcards7.json')):
        a,bl=m['a'],m['block'];R=[]
        v2=[30000+i for i in range(100,460)];ps=multi([(a,cd('peers(uint32)',['uint32'],[e])) for e in v2],bl)
        L=[e for e,(ok,x) in zip(v2,ps) if ok and len(x)==32 and any(x)]
        if L:
            lib=multi([(EP,cd('getReceiveLibrary(address,uint32)',['address','uint32'],[a,e])) for e in L],bl);to=multi([(EP,cd('receiveLibraryTimeout(address,uint32)',['address','uint32'],[a,e])) for e in L],bl);tl=multi([(a,cd('selectorToChains(uint32)',['uint32'],[e])) for e in L],bl)
            for e,(ok,x),(o2,t),(o3,s) in zip(L,lib,to,tl):
                if not ok: R.append((e,'no library',None,None,[],''));continue
                l=decode(['address','bool'],x)[0];r=multi([(l,cd('getUlnConfig(address,uint32)',['address','uint32'],[a,e]))],bl)[0]
                nt='' if not(o3 and len(s)==160) else('on' if int.from_bytes(s[:32],'big') else 'SWITCHED OFF')
                if o2 and any(t) and decode(['address','uint256'],t)[1]>bl: nt+=' old library still valid '+str(decode(['address','uint256'],t))
                if not r[0]: R.append((e,'library '+l,None,None,[],nt));continue
                u=decode(['(uint64,uint8,uint8,uint8,address[],address[])'],r[1])[0];k,n,odd=keys(u,bl);R.append((e,f'req {len(u[4])} opt {u[3]}/{len(u[5])}',k,n,odd,nt+(' DEAD' if any(d.startswith('0x747c7414') for d in u[4]) else '')))
            dl=A(multi([(EP,cd('delegates(address)',['address'],[a]))],bl)[0][1])
        else:
            v1=list(range(101,460));ps=multi([(a,cd('trustedRemoteLookup(uint16)',['uint16'],[e])) for e in v1],bl);L=[e for e,(ok,x) in zip(v1,ps) if ok and len(x)>64 and int.from_bytes(x[32:64],'big')>0]
            if L:
                ok,x=multi([(E1,cd('getReceiveLibraryAddress(address)',['address'],[a]))],bl)[0];l=A(x)
                for e in L:
                    r=multi([(l,cd('getUlnConfig(address,uint32)',['address','uint32'],[a,e]))],bl)[0]
                    if not r[0]: R.append((e,'library '+l,None,None,[],''));continue
                    u=decode(['(uint64,uint8,uint8,uint8,address[],address[])'],r[1])[0];k,n,odd=keys(u,bl);R.append((e,f'req {len(u[4])} opt {u[3]}/{len(u[5])}',k,n,odd,' DEAD' if any(d.startswith('0x747c7414') for d in u[4]) else ''))
            dl='0x'+'0'*40
        ow=multi([(a,cd('owner()'))],bl)[0];ow=A(ow[1]) if ow[0] and len(ow[1])==32 else '0x'+'0'*40
        rec=dict(pr=m['pr'],id=m['id'],routes=R,delegate=(dl,who(dl,bl)),owner=(ow,who(ow,bl)),what=m['what']);out.append(rec)
        print('##',m['pr'],m['id'],'delegate',rec['delegate'],'owner',rec['owner'],flush=True)
        for r in R: print('   ',r[0],NM.get(r[0],''),*r[1:],flush=True)
        json.dump(out,open('/tmp/routes.json','w'))
