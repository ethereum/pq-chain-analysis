# sel.py: the tokens to search: supply worth $3M or more at the block; cash = pegged to dollars, euros, ether, bitcoin or gold, a fund, or a receipt or share for those; market = everything else
import json,re
R=json.load(open('val.json'));T=json.load(open('tok.json'))
ETH,BTC,XAU=1610,49020,3555
REC={'aave','morpho','compound','fluid','curve','curvegauge','llamalend','balancer','yearn','pendle'}
FUND=re.compile(r'BUIDL|BENJI|USTB|USTBL|USYC|OUSG|USDY|TBILL|WTGXX|JAAA|JTRSY|SAFO|mF-ONE|mGLOB|FDIT|STAC|TBLL|MONY|ACRED|U0R|XEVT|EUTBL|HLPe|PRIME|CRDX|VBILL|TBV|BCAP|USCC|ULTRA|mHYPER|mBASIS|mAPOLLO|mRe7|STRCx|OUSD|senP|xUSD|ATOMC|JPM|AAA',re.I)
def cash(a,s,p,src):
    near=lambda x,l,h:l<=p/x<=h
    if a in HARD: return True
    if 'ours' in src and s in OUR: return True
    if near(1,.9,1.5) and (re.search(r'USD|DAI|EUR|CHF|GBP|FRAX|GHO|USDT|USDC|DOLA|EURC|sGho|^U$|^M$|BOLD|MIM|deUSD|PYUSD|TBILL|AUD|SGD',s,re.I) or set(src)&REC): return True
    if (near(ETH,.9,1.35)) and re.search(r'ETH|4626',s,re.I): return True
    if near(BTC,.9,1.2) and re.search(r'BTC',s,re.I): return True
    if re.search(r'^(PAXG|XAU)',s): return True
    if FUND.search(s): return True
    if set(src)&REC: return True
    return False
OUR=set();HARD=set()
JUNK=set();out={}
for v,a,s,p,src,l in R:
    c=cash(a,s,p,src)
    if v<3e6: continue
    if v>9e10 or p>5e6: JUNK.add((s,v/1e6));continue
    out[a]=dict(sym=s,px=p,dec=T[a]['dec'],cash=c,v=v)
out['0xfe7c47895edb12a990b311df33b90cfea1d44c24']=dict(sym='U0R',px=.999,dec=18,cash=True,v=4.4e8)
json.dump(out,open('search.json','w'));print(len(out),sum(x['cash'] for x in out.values()),sorted(JUNK,key=lambda x:-x[1])[:30])
c=lambda s:''.join(x if 32<ord(x)<127 else '?' for x in s)[:12]
print('cash, no list of receipts:',[ (c(x['sym']),round(x['px'],3),round(x['v']/1e6)) for a,x in out.items() if x['cash'] and not set(T.get(a,{'src':[]})['src'])&REC][:150])
