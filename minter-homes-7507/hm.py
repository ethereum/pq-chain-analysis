import json,sys,concurrent.futures as cf
from home10 import cd,rpc as R2
M=json.load(open('lzm.json'));RP={}
PUB={'bsc':'https://bsc-dataseed.binance.org','base':'https://base-rpc.publicnode.com','arbitrum':'https://arb1.arbitrum.io/rpc','polygon':'https://polygon-bor-rpc.publicnode.com','avalanche':'https://api.avax.network/ext/bc/C/rpc','optimism':'https://mainnet.optimism.io','mantle':'https://rpc.mantle.xyz','nova':'https://nova.arbitrum.io/rpc','peaq':'https://peaq.api.onfinality.io/public','nibiru':'https://evm-rpc.nibiru.fi','glue':'https://rpc.glue.net'}
for k,v in M.items(): RP[k]=[q['url'] for q in v.get('rpcs') or []]
W={**json.load(open('rt0.json')),**json.load(open('rt4.json')),**json.load(open('rt7.json'))} if len(sys.argv)<2 else 0
J=[(w,x) for w,v in W.items() for x in v['routes'] if len(x[3])==40]
def one(j):
    w,(t,e,n,p)=j;h='0x'+p
    for u in [PUB.get(n)]+RP.get(n,[]):
        if not u: continue
        c=lambda to,d:R2(u,'eth_call',[{'to':to,'data':d},'latest']).get('result')
        ep=c(h,cd('endpoint()'))
        if ep is None: continue
        ad=lambda r:'0x'+r[-40:] if r and len(r)>=66 else None
        nu=lambda r:int(r,16) if r and len(r)==66 else None
        tk=ad(c(h,cd('token()')));pb=c(h,cd('peers(uint32)',30101));ow=ad(c(h,cd('owner()')))
        if tk==h: 
            s=nu(c(h,cd('totalSupply()')));d=nu(c(h,cd('decimals()'))) or 18;return (w,n,h[:10],'token itself','supply',s and round(s/10**d,2),'peer back',pb and pb[-40:]==W[w]['a'][2:],'owner',ow)
        if tk is None: return (w,n,h[:10],'no token()',ep and ep[:20])
        if int(tk,16)==0: b=int(R2(u,'eth_getBalance',[h,'latest'])['result'],16);return (w,n,h[:10],'native locked',b/1e18,'peer back',pb and pb[-40:]==W[w]['a'][2:])
        b=nu(c(tk,cd('balanceOf(address)',h)));d=nu(c(tk,cd('decimals()'))) or 18;s=nu(c(tk,cd('totalSupply()')));sy=c(tk,cd('symbol()'));ar=c(h,cd('approvalRequired()'))
        return (w,n,h,'ADAPTER of',tk,bytes.fromhex(sy[130:])[:12].strip(b'\0') if sy and len(sy)>130 else None,'locked',b is not None and b/10**d,'supply',s and s/10**d,'approval',nu(ar),'peer back',pb and pb[-40:]==W[w]['a'][2:])
    return (w,n,h[:10],'NO NODE')
with cf.ThreadPoolExecutor(6) as x:
    for r in x.map(one,J): print(*r,flush=True)
