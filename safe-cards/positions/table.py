# merge hold/ded/more/cool into one line per Safe: what it holds itself, positions and debt. usage: table.py DIR
import json,sys,re;D=sys.argv[1];J=lambda f:json.load(open(f'{D}/{f}.json'))
S=J('S');H=J('hold');DD=J('ded');MO=J('more') if __import__('os').path.exists(f'{D}/more.json') else {};CO=J('cool') if __import__('os').path.exists(f'{D}/cool.json') else {}
PJ=json.load(open('/tmp/w14/sf/prices.json'));AK=json.load(open('/tmp/w10/atok.json'));PR={v[0].lower():(v[2],v[1],k) for k,v in PJ.items()};PR.update({x['a']:(x['p'],x['d'],x['s']) for x in AK});ETH=PJ['WETH'][2]
for h in H.values():
    for u,sy,t,v,d in h['h']:
        if v and t!='ETH' and t not in PR and u>100: PR[t]=(u/(v/10**d),d,sy)
def pr(t,v):
    if t in(None,'ETH') or t=='0x'+'0'*40: return (v/1e18*ETH,'ETH') if t is not None else (None,'?')
    x=PR.get(t.lower());return (v/10**x[1]*x[0],x[2]) if x else (None,t[:10])
OUT={}
for s in S:
    P=[(u,sy) for u,sy,t,v,d in H[s]['h'] if u>=1000 and not re.search('[dD]ebt',sy)];B=[(u,sy) for u,sy,t,v,d in H[s]['h'] if u>=1000 and re.search('[dD]ebt',sy)];N=[]
    def add(k,t,v,neg=0):
        u,sy=pr(t,v)
        if u is None: N.append(f'{k} {sy}')
        elif u>=1000: (B if neg else P).append((round(u),f'{k} {sy}'))
    for x in DD.get(s,[]):
        k=x['k']
        if k=='account' and x.get('debt'): B.append((round(x['debt']/1e8),x['m']+' debt'));continue
        if k=='account' or k.startswith('aave4') or k.startswith('nft'): continue
        if k in('uniswap3','pancake3'): add(k,x['t0'],x['v0']);add(k,x['t1'],x['v1']);continue
        if k=='sky lockstake': add('staked','0x56072c95faa701256059aa122697b133aded9279',x['ink']);B.append((round(x['debt']/1e18),'Sky debt'));continue
        if k=='maker vault': N.append('maker '+x['ilk']);continue
        if 't' in x and 'v' in x: add(k,x['t'],x['v'],'debt' in k)
        else: N.append(k)
    for x in MO.get(s,[]):
        if x['k']=='fluid': N.append('fluid position');continue
        add(x['k'],x['t'],x['v'],'debt' in x['k'])
    if s in CO: N.append('Cooler')
    P.sort(reverse=True);OUT[s]=dict(tot=sum(u for u,_ in P),debt=sum(u for u,_ in B),pos=P,debts=B,note=N,un=[(a,t,round(v,2)) for a,t,v in H[s]['un'] if v>1000][:12])
json.dump(OUT,open(f'{D}/table.json','w'))
if __name__=='__main__':
    for s,o in sorted(OUT.items(),key=lambda x:-x[1]['tot']):
        if o['tot']>=50000 or o['note']: print(s,f"{o['tot']:,}",'debt',f"{o['debt']:,}",o['pos'][:7],o['debts'][:3],o['note'][:4])
