import json,sys,re,glob
from lib7 import *
import lib7
from home10 import cd as CD,rpc as R2
C=lambda s,*v:bytes.fromhex(CD(s,*v)[2:])
M=json.load(open('lzm.json'));E={};RP={}
for k,v in M.items():
    for d in v.get('deployments',[]) or []:
        if str(d.get('version'))=='2' and d.get('eid') and 30000<int(d['eid'])<40000: E[int(d['eid'])]=k;RP[int(d['eid'])]=[q['url'] for q in v.get('rpcs') or []]
ids=sorted(E);L=[x.strip() for x in open('/tmp/l25')]
def mcb(l):
    o=[]
    for i in range(0,len(l),150): o+=mc(l[i:i+150])
    return o
Q={}
def keys(a):
    if a not in Q:
        r=mcb([(a,C('quorum()')),(a,C('threshold()')),(a,C('getThreshold()'))]);Q[a]=nu(r[0]) or nu(r[1]) or nu(r[2])
    return Q[a]
def kind(a,d=0):
    c=rpc('eth_getCode',[a,lib7.B])
    if c=='0x' or c.startswith('0xef0100'): return ('key' if c=='0x' else '7702',1,a,'sent',int(rpc('eth_getTransactionCount',[a,lib7.B]),16))
    r=mcb([(a,C('getThreshold()')),(a,C('getOwners()')),(a,C('owner()')),(a,C('getMinDelay()'))]);t=nu(r[0])
    if t and r[1][0]:
        ow=decode(['address[]'],r[1][1])[0];ks=[kind(x,d+1) for x in ow] if d<2 else [];ns=sorted(k[1] or 99 for k in ks);return ('safe %d/%d'%(t,len(ow)),sum(ns[:t]),a,[k[:2] for k in ks if k[0] not in('key','7702')],'owners that sent',sum(1 for k in ks if k[0] in('key','7702') and k[4]),[k[2] for k in ks])
    return ('contract',None,a,ad(r[2]),nu(r[3]))
out={}
for f in L:
    s=open('/home/user/wcap/'+f).read();lib7.B=hex(int(re.search(r'(?m)^block: (\d+)',s)[1]));Q.clear();a=re.search(r'address: ["\']?(0x[0-9a-f]{40})',s)[1];w=f[7:-12]
    r=mcb([(a,C('peers(uint32)',e)) for e in ids]);pe=[(e,x[1]) for e,x in zip(ids,r) if x[0] and len(x[1])==32 and int.from_bytes(x[1],'big')]
    g=mcb([(EP,C('delegates(address)',a)),(a,C('owner()')),(a,C('totalSupply()')),(a,C('decimals()')),(a,C('token()')),(a,C('endpoint()'))]);dl=ad(g[0]);ow=ad(g[1])
    print('==',w,a,'supply',nu(g[2]) and nu(g[2])/10**(nu(g[3]) or 18),'token',ad(g[4])[:10] if ad(g[4]) else None);print('   D',kind(dl) if dl and int(dl,16) else dl,'| O','same' if ow==dl else kind(ow) if ow and int(ow,16) else ow)
    o=[]
    for e,p in pe:
        lib=mcb([(EP,C('getReceiveLibrary(address,uint32)',a,e))])[0];
        if not lib[0]: print('  ',e,E[e],'no lib');continue
        l='0x'+lib[1][12:32].hex();u=mcb([(l,C('getUlnConfig(address,uint32)',a,e))])[0]
        if not u[0]: print('  ',e,E[e],l[:10],'no cfg');continue
        c=decode(['(uint64,uint8,uint8,uint8,address[],address[])'],u[1])[0]
        rq=[(x[:10],keys(x)) for x in c[4]];op=sorted([(keys(x) or 99,x[:10]) for x in c[5]])[:c[3]]
        t=sum(k or 99 for _,k in rq)+sum(k for k,_ in op);o.append((t,e,E[e],p.hex()[-40:] if p.hex().startswith('0'*24) else p.hex(),[x for x,_ in rq],'opt',c[3],[x for _,x in op],c[0]))
    for x in sorted(o,key=lambda x:x[0]): print('  ',*x)
    out[w]=dict(a=a,block=int(lib7.B,16),token=ad(g[4]),delegate=dl,owner=ow,routes=[x[:4] for x in o]);sys.stdout.flush()
json.dump(out,open('rt.json','w'))
