import json,urllib.request,sys
from eth_abi import decode
from eth_utils import keccak
M=json.load(open('lzm.json'));P=json.load(open('peers.json'));R={}
for k,v in M.items():
    for d in v.get('deployments',[]) or []:
        if str(d.get('version'))=='2' and d.get('eid'): R[int(d['eid'])]=(k,[r['url'] for r in v.get('rpcs') or [] if r.get('url')])
PUB={30102:'https://bsc-rpc.publicnode.com',30184:'https://base-rpc.publicnode.com',30110:'https://arbitrum-one-rpc.publicnode.com',30106:'https://avalanche-c-chain-rpc.publicnode.com',30109:'https://polygon-bor-rpc.publicnode.com',30111:'https://optimism-rpc.publicnode.com'}
def rpc(us,m,p):
    for u in us:
        try:
            r=json.load(urllib.request.urlopen(urllib.request.Request(u,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json','user-agent':'Mozilla/5.0'}),timeout=8))
            if 'result' in r or 'error' in r: return r.get('result')
        except Exception: pass
    return 'NO'
sel=lambda s:'0x'+keccak(text=s)[:4].hex()
out={}
ONLY=sys.argv[1:]
for w in P:
    if w not in ONLY: continue
    for e,h in P[w].items():
        e=int(e);n,us=R.get(e,('?',[]));us=([PUB[e]] if e in PUB else [])+us
        if not h.startswith('0'*24): print(w,e,n,h,'not EVM');continue
        a='0x'+h[24:];c=lambda f,to=a,x='':rpc(us,'eth_call',[{'to':to,'data':sel(f)+x},'latest'])
        code=rpc(us,'eth_getCode',[a,'latest']);t=c('token()');ap=c('approvalRequired()');ts='0x'+t[-40:] if t and len(t)==66 else t
        bal=c('balanceOf(address)',ts,a[2:].rjust(64,'0')) if ts and len(str(ts))==42 else None;dec=c('decimals()',ts) if ts and len(str(ts))==42 else None;sup=c('totalSupply()',ts) if ts and len(str(ts))==42 else None
        D=int(dec,16) if dec and dec!='NO' and len(dec)>2 else 18;f=lambda x:round(int(x,16)/10**D) if x and x!='NO' and len(x)>2 else x
        nat=rpc(us,'eth_getBalance',[a,'latest']);mb=c('minterBurner()')
        print(w,e,n,a[:10],'code',(len(code)//2-1) if code and code!='NO' else code,'token',('self' if ts==a else ts),'approval',(int(ap,16) if ap and len(ap)==66 else ap),'holds',f(bal),'supply',f(sup),'native',round(int(nat,16)/1e18) if nat and nat!='NO' else nat,'minterBurner',mb and len(mb)==66,'peer back',(c('peers(uint32)',a,hex(30101)[2:].rjust(64,'0')) or '')[-40:],'owner',(c('owner()') or '')[-40:],flush=True)
