# lock boxes behind CCIP 2.0 lock pools, per off-ramp and lanes: checks, value, limits
from ccip import *
T=json.load(open('/tmp/t10/box.json')); DP={}
def rate(t,amt): return call(t,'convertToAssets(uint256)',(amt,),['uint256'])/amt
USDC,USDT=P['USDC']['usd'],P['USDT']['usd']; G='0x14f0737d6b705259e521ea6e9e3506ac78dbd311'; USDG=call(G,'latestAnswer()',(),['int256'])/1e8
PX={'syrupUSDC':USDC,'syrupUSDT':USDT,'syrupUSDG':USDG}
def lim2(p,s):
    q_=sl('getCurrentRateLimiterState(uint64,bool)')+'%064x'%s+'0'*64; r=ec(p,q_)
    return q_,r[1],decode(['(uint128,uint32,bool,uint128,uint128)']*2,bytes.fromhex(r[1][2:]))[1]
def bx(d,s):
    f='getLockBox(uint64)' if d['tv'].startswith('Siloed') else 'getLockBox()'; a=(s,) if 'uint64' in f else ()
    return f,a,call(d['p'],f,a,['address'])
BR=[]
for d in T:
    if not d.get('box'): continue
    sy=d['sym']; bs={}
    for l in d.get('L',[]):
        f,a,b=bx(d,l['s']); 
        if b and int(b,16): bs.setdefault(b,[]).append(l['s'])
    for b,ls in bs.items():
        h=call(d['t'],'balanceOf(address)',(b,),['uint256']); px=P[sy]['usd'] if sy in P and P[sy]['address'].lower()==d['t'] else rate(d['t'],10**d['dec'])*PX[sy] if sy in PX else None
        if h: BR.append(dict(sy=sy,p=d['p'],t=d['t'],b=b,ls=ls,h=h,dec=d['dec'],px=px,usd=h/10**d['dec']*px if px else 0,llama=h/10**d['dec']*(d['px'] or 0),sil=d['tv'].startswith('Siloed')))
BR.sort(key=lambda x:-max(x['usd'],x['llama']))
if __name__=='__main__':
    print('USDG',USDG,'USDC',USDC,'USDT',USDT)
    for x in BR:
        if x['llama']>1e4: print(x['sy'],x['p'][:10],x['b'],f"{x['h']/10**x['dec']:,.2f}",'px',x['px'],f"${x['usd']:,.0f} llama ${x['llama']:,.0f}",len(x['ls']))
    print('priced',sum(x['usd'] for x in BR),'llama all',sum(x['llama'] for x in BR))
