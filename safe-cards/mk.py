# builds in.json for safegen2 from a list of addresses
import json,sys,urllib.request
from eth_abi import encode,decode
from eth_utils import keccak
def rr(m,p): return json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/v4',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'Content-Type':'application/json'}),timeout=120))
B=hex(26738500);r=lambda m,p:rr(m,p).get('result');MC='0xca11bde05977b3631167028862be2a173976ca11'
c=lambda a,d:r('eth_call',[{'to':a,'data':d},B])
sel=lambda s:keccak(text=s)[:4]
def multi(L):
    o=[]
    for i in range(0,len(L),300):
        x=r('eth_call',[{'to':MC,'data':'0x'+(sel('aggregate3((address,bool,bytes)[])')+encode(['(address,bool,bytes)[]'],[[(t,True,d) for t,d in L[i:i+300]]])).hex()},B]);o+=decode(['(bool,bytes)[]'],bytes.fromhex(x[2:]))[0]
    return o
L=[l.split()[0].lower() for l in open(sys.argv[1]) if l.startswith('0x')]
T=json.load(open('/tmp/w14/sf/prices.json')) # {symbol:[addr,dec,usd]}
S={};C={};PL={};Z='0x000000000000000000000000000000000000dead'
G='0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8';FB='0x6c9a6c4a39284e37ed1cf53d337577d14212a4870fb976a4366c693b939918d5'
for a in L:
    o=decode(['address[]'],bytes.fromhex(c(a,'0xa0e67e2b')[2:]))[0];o=[x if isinstance(x,str) else '0x'+x.hex() for x in o];o=[x.lower() for x in o]
    v=decode(['string'],bytes.fromhex(c(a,'0xffa1ad74')[2:]))[0].replace('+L2','')
    m=c(a,'0x'+(sel('getModulesPaginated(address,uint256)')+encode(['address','uint256'],['0x'+f'{1:040x}',50])).hex());mods=[]
    if m and len(m)>130: mods=[str(x).lower() for x in decode(['address[]','address'],bytes.fromhex(m[2:]))[0]]
    h=[]
    R=multi([(MC,sel('getEthBalance(address)')+encode(['address'],[a]))]+[(t[0],sel('balanceOf(address)')+encode(['address'],[a])) for t in T.values()])
    e=int.from_bytes(R[0][1],'big')/1e18*T['WETH'][2]
    if e>1: h.append((Z,round(e),'ETH'))
    for (sy,t),(k,y) in zip(T.items(),R[1:]):
        b=int.from_bytes(y,'big') if len(y)==32 else 0;u=b/10**t[1]*t[2]
        if u>1000: h.append((t[0].lower(),round(u),sy))
    for x in o:
        if x not in C: q=r('eth_getCode',[x,B]);C[x]=len(q)//2-1
    S[a]=dict(a=a,usd=sum(x[1] for x in h),v=v,t=int(c(a,'0xe75235b8'),16),o=o,n=int(c(a,'0xaffed0e0'),16),m0='0x'+r('eth_getStorageAt',[a,'0x0',B])[-40:],guard='0x'+r('eth_getStorageAt',[a,G,B])[-40:],fb='0x'+r('eth_getStorageAt',[a,FB,B])[-40:],mods=mods,card=[]);PL[a]=h
    x=S[a];print(a[:10],v,x['t'],len(o),'n',x['n'],'mods',[y[:10] for y in mods],'guard' if int(x['guard'],16) else '','con',[y[:10] for y in o if C[y] not in(0,23)],round(x['usd']/1e6,1),[(z[2],round(z[1]/1e6,1)) for z in sorted(h,key=lambda q:-q[1])[:4]],flush=True)
fam={}
for a,x in S.items(): fam.setdefault((x['t'],tuple(sorted(x['o']))),[]).append(a)
SH={}
for k,v in fam.items():
    if len(v)>1:
        print('SAME OWNERS',len(v),[y[:10] for y in v])
json.dump(dict(S=S,C=C,PL=PL,SH=SH),open('/tmp/w14/sf/in.json','w'))
