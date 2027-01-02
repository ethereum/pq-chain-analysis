from p2 import *
D=json.load(open('/tmp/t10/pools4.json')); P=json.load(open('/tmp/t10/llama.json')); T=[d for d in D if '2.0.0' in d['tv'] or '2.1' in d['tv']]
for sig in ('getLockBox()','getLockBox(uint64)','lockBox()','getERC20LockBox()'):
    r=mc([(d['p'],k(sig)[:8]+('%064x'%d['ch'][0] if 'uint64' in sig and d['ch'] else '')) for d in T],n=N)
    print(sig,sum(bool(x) for x in r)); 
    for d,x in zip(T,r):
        if x and len(x)==32 and int.from_bytes(x,'big'): d['box']='0x'+x[-20:].hex()
b=mc([(d['t'],k('balanceOf(address)')[:8]+A(d.get('box') or '0x0')) for d in T],n=N)
K=json.load(open('/tmp/t10/known.json')); tot=0
for d,x in zip(T,b):
    d['bb']=(W(x) or [0])[0] if d.get('box') else 0
for d in sorted(T,key=lambda d:-(d['bb']/10**d['dec']*(d['px'] or 0))):
    v=d['bb']/10**d['dec']*(d['px'] or 0); 
    if d.get('box') and d['bb']: print(d['sym'],d['tv'],d['p'],'box',d['box'],f"{d['bb']/10**d['dec']:,.2f} ${v:,.0f}",'card' if d['card'] else 'NOCARD', 'boxcard' if K.get(d['box']) else '', d['own'])
json.dump(T,open('/tmp/t10/box.json','w'))
