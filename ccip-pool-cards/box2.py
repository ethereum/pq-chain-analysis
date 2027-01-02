import p2; from p2 import *
T=json.load(open('/tmp/t10/box.json')); p2.D=T; p2.bm=[None]*len(T); OF=('0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5','0x408428bca0e24a25ac8baac1b70f64af257717c3')
Q=sorted([i for i,d in enumerate(T) if d.get('bb') and d['px']],key=lambda i:-T[i]['bb']/10**T[i]['dec']*T[i]['px'])[:22]
for i in Q: # limits of a multi-lane pool with several boxes: read each lane's own box
    d=T[i]
J=[]
for i in Q:
    d=T[i]
    for l in d['L']:
        lim=l['lim'][0] if l['lim'] and l['lim'][2] else None; a=min(d['bb'],lim) if lim is not None else d['bb']
        for of in l['of']:
            if a: J.append((i,l,of,a))
R=run(J); C=p2.k('getRequiredCCVs(address,uint64,uint256,bytes4,bytes,uint8)')[:8]
rs=mc([(T[i]['p'],k('getAdvancedPoolHooks()')[:8]) for i in Q],n=N)
tot=0
for n,i in enumerate(Q):
    d=T[i]; v=d['px']/10**d['dec']; print(f"\n{d['sym']} {d['p']} box {d['box']} ${d['bb']*v:,.0f} hooks {'0x'+rs[n][-20:].hex() if rs[n] else None} owner {d['owner']} {d['own']}")
    paid={}
    for l in d['L']:
        q=mc([(d['p'],C+encode(['address','uint64','uint256','bytes4','bytes','uint8'],[d['t'],l['s'],10**d['dec'],b'\0'*4,b'',1]).hex())],n=N)[0]
        try: cc=decode(['address[]'],q)[0]
        except Exception: cc=None
        o=[(of[:6],R[(i,l['s'],of,a)][0],R[(i,l['s'],of,a)][1][:8]) for (ii,ll,of,a) in J if ii==i and ll['s']==l['s']]
        a=min(d['bb'],l['lim'][0]) if l['lim'] and l['lim'][2] else d['bb']
        print('  ',l['s'],'one msg',f"{a/10**d['dec']:,.2f} ${a*v:,.0f}",'daily',f"${min(l['lim'][4]*86400,1e70)*v:,.0f}" if l['lim'] and l['lim'][2] else 'OFF',o,'CCVs',cc)
