# correct the twelve CCIP verifier cards: add the lock boxes behind version 2.0 pools
from box3 import *
import x9
SYR='SYRUP' in os.environ; SY=('syrupUSDG','syrupUSDC','syrupUSDT'); ONLY=sys.argv[1:]
O6='0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'; O2='0x408428bca0e24a25ac8baac1b70f64af257717c3'; F_=['what','evidence-3','justification','notes','whose']
OF1={s:a for s,a in J['of'] if a not in(O2,O6)}
LN={'1bddba5d':8481857512324358265,'607c0979':17912061998839310979,'700b6adc':3461204551265785888,'9b9ec8e2':11344663589394136015,'a9f9bf2b':6433500567565415381,'d8f93aff':1556008542357238666,'d9d3d90d':3016212468291539606,'dac3a82c':15971525489660198786,'e4167750':6916147374840168594}
def rel(x,s,of,a):
    d=sl('releaseOrMint((bytes,uint64,address,uint256,address,bytes,bytes,bytes))')+encode(['(bytes,uint64,address,uint256,address,bytes,bytes,bytes)'],[(b'\x11'*32,s,DEAD,a,x['t'],x9.rp(x['p'],s),b'',b'')]).hex(); return d,ec(x['p'],d,of)
num=lambda v:f'{v:,.0f}' if v>=100 else f'{v:,.2f}'
def boxes(of,sels,thr):
    """boxes the off-ramp can empty over these lanes -> checks, priced usd, note text, unpriced list"""
    o=[]; tx=[]; un=[]; usd=0; bad=[]; n=0; rest=[]
    for x in BR:
        S_=[s for s in x['ls'] if s in sels]
        if not S_ or (x['usd']<1000 and x['llama']<1e6): continue
        u=10**x['dec']; L=[(s,)+lim2(x['p'],s) for s in S_]; L.sort(key=lambda z:-(min(x['h'],z[3][0]) if z[3][2] else x['h'])); best=None
        for s,q_,raw,l in L:
            a=min(x['h'],l[0]) if l[2] else x['h']
            if not a: continue
            d,r=rel(x,s,of,a)
            if r[0]=='ok': best=(s,q_,raw,l,a,d,r[1]); break
        if not best: bad.append((x['sy'],x['b'][:10])); continue
        s,q_,raw,l,a,d,r=best; k=x['b'][2:6]; f,ar,_=bx(next(y for y in T if y['p']==x['p']),s); big=n<3 and x['usd']>thr
        fr=F_ if big else ['notes','whose']
        o.append(c('box-'+k,{'call':x['p'],'fn':f+'(address)',**({'args':[str(z) for z in ar]} if ar else {}),'is':x['b']},f"the {x['sy']} pool keeps its tokens in the lock box {x['b'][:10]}",fr))
        o.append(c('held-'+k,{'call':x['t'],'fn':'balanceOf(address)(uint256)','args':[x['b']],'is':x['h']},f"that box holds {num(x['h']/u)} {x['sy']}",fr))
        lm='its inbound limit for that chain is off' if not l[2] else f"its limit for that chain lets out {num(l[0]/u)} {x['sy']} now and refills {num(min(l[4]*86400,10**40)/u)} a day"
        o.append(c('limit-'+k,{'call':x['p'],'data':q_,'is':raw},lm,fr if big else ['notes']))
        o.append(c('release-'+k,{'call':x['p'],'data':d,'from':of,'is':r},f"on the off-ramp's word the pool pays {num(a/u)} {x['sy']} from the box to an account it names",fr if big else ['notes','whose']))
        n+=1; no=x['sy'] in SY and not SYR; usd+=0 if no else x['usd']; t=f"{x['sy']} {num(x['h']/u)} ({x['b'][2:10]}), "+('no limit' if not l[2] else f"{num(l[0]/u)} now, {num(min(l[4]*86400,10**40)/u)} a day"); (tx if x['px'] and not no else un).append((x,t,l,a))
    return o,usd,tx,un,bad
def run(key,f,of,sels):
    p=glob.glob(W+'/findings/'+f+'*')[0]; t=open(p).read(); thr=1e8 if key in('o2','cv','o6') else max([y['usd'] for y in ROWS if sup(y['p'],sels[0])]+[0]); ck,busd,tx,un,bad=boxes(of,sels,thr); print(os.path.basename(p),'boxes $%s'%f'{busd:,.0f}',[z[1] for z in tx+un],'REFUSED',bad,flush=True)
    if not ck: return
    old=int(re.search(r'(?m)^  usd: (\d+)$',t)[1]); new=old+round(busd); h=t.index('\nchecks:'); s=t.index('\nsources:'); t=t[:s+1]+''.join(ck)+t[s+1:]
    if not any(i in t for i in ('box-usdg',)) and SYR and any(z[0]['sy'] in SY for z in tx):
        r_=''.join(c('rate-'+x['sy'].lower(),{'call':x['t'],'fn':'convertToAssets(uint256)(uint256)','args':[10**6],'is':call(x['t'],'convertToAssets(uint256)',(10**6,),['uint256'])},f"one {x['sy']} redeems for {call(x['t'],'convertToAssets(uint256)',(10**6,),['uint256'])/1e6:.4f} {x['sy'][5:]}",['notes','whose']) for x,*_ in tx if x['sy'] in SY)
        if any(x['sy']=='syrupUSDG' for x,*_ in tx): r_+=c('usdg-price',{'call':G,'fn':'latestAnswer()(int256)','is':round(USDG*1e8)},"Chainlink's USDG / USD feed",['notes','whose'])
        i=t.index('\nsources:')+1; t=t[:i]+r_+t[i:]
    t=re.sub(r'(?m)^  usd: %d$'%old,f'  usd: {new}',t,count=1)
    m0=[mon(old),f'${old/1e6:,.1f} million']; w0=t.index('## What happens'); w1=t.index('## Evidence'); wh=t[w0:w1]; hit=[m for m in m0 if m in wh]; assert hit,(p,m0); sq=0 if SYR else sum(z[0]['h']/10**z[0]['dec'] for z in un if z[0]['sy'] in SY); wh=wh.replace(hit[0],mon(new)+(f' and {sq/1e6:,.0f} million syrup tokens' if sq else '')); t=t[:w0]+wh+t[w1:]
    b=max(tx+un,key=lambda z:z[0]['usd']) if tx+un else None
    e0=t.index('## Evidence'); e1=t.index('## Reviewer notes'); ev=t[e0:e1]
    if b and b[0]['usd']>thr:
        x,_,l,a=b; u=10**x['dec']; L=[q for q in ev.split('\n') if q.startswith('- ')]; ln=L[2]
        if key in('o2','cv','o6'): nl=f"- The [USDf pool](https://etherscan.io/address/0xecf61d6faa3b9fae7195af3bc9891450c1733f78) pays all its 165.3 million USDf on one message; the [syrupUSDG box](https://etherscan.io/address/{x['b']}) holds {x['h']/u/1e6:,.1f} million, paid {a/u/1e6:,.0f} million at a time."
        elif not l[2]: nl=f"- The [{x['sy']} lock box](https://etherscan.io/address/{x['b']}) holds {x['h']/u:,.0f} {x['sy']}, and its pool pays all of it on one forged message from {NAME[LN[key]]}: no limit is set."
        else: nl=f"- The [{x['sy']} lock box](https://etherscan.io/address/{x['b']}) holds {x['h']/u/1e6:,.1f} million, and its pool pays a forged message from {NAME[LN[key]]}: {l[0]/u/1e6:,.1f} million at once, then {l[4]*86400/u/1e6:,.0f} million a day."
        assert len(re.sub(r'\]\([^)]*\)',']',nl[2:]))<=200,nl; ev=ev.replace(ln,nl)
    t=t[:e0]+ev+t[e1:]
    n0=t.index('### Checks'); n1=t.index('### History'); no=t[n0:n1]; assert f'${old:,}' in no,p; no=no.replace(f'${old:,}',f'${new:,}').replace('the value is what the pools','the value is what the pools and their lock boxes',1).replace('lock boxes its lanes reach hold','lock boxes hold on its lanes').replace('lock boxes this lane reaches hold','lock boxes hold on this lane').replace('lock boxes behind the off-ramp hold','lock boxes behind the off-ramp hold')
    add='- Lock boxes (widest lane): '+'; '.join(z[1] for z in tx if z[0]['usd']>1e6)+(f"; {sum(z[0]['usd']<=1e6 for z in tx)} smaller, ${sum(z[0]['usd'] for z in tx if z[0]['usd']<=1e6):,.0f}" if any(z[0]['usd']<=1e6 for z in tx) else '')+'.' if tx else ''
    if un: add+=('\n' if add else '')+'- Not in the value (no on-chain price): '+'; '.join(z[1] if z[0]['sy'] in SY else z[1].split(' (')[0] for z in [q for q in un if q[0]['sy'] in SY or q[0]['llama']>1.5e7])+'; and smaller ones.'
    if any(z[0]['sy'] in SY for z in tx): add+='\n- Syrup tokens are priced by convertToAssets in their stablecoin, at its Chainlink feed.'
    no=no.rstrip()+'\n'+add+'\n\n'; t=t[:n0]+no+t[n1:]
    t=t.rstrip()+f"\n- 2026-12-25: lock boxes of version 2.0 pools added, which the first count missed "+(f"(${old:,} became ${new:,})" if new!=old else "(they hold tokens with no price here)")+"; releases simulated.\n"
    a0=t.index('## What happens'); a1=t.index('## Evidence'); z=t[a0:a1]
    for q1,q2 in (('invented message','fake message'),('and token pools holding','and pools holding'),('the token pools','the pools'),('; risk-network blessing is off on all 37 lanes','; no lane asks the risk network too'),('accepts a commit report once','accepts a report once'),('messages that anyone','messages anyone')):
        if len(z.split('\n\n')[1])>300 or not sq==0: z=z.replace(q1,q2)
    t=t[:a0]+z+t[a1:]
    if key in('o2','cv','o6'): t=re.sub(r'; apyUSD [\d,]+, .*?\(\d+ lanes?\)\. Each release','; and apyUSD, LINK, rETH'+('' if key=='o6' else ' and tBTC')+', about $10 million together. Each release',t,count=1)
    t=t.replace("WLFI's pool is left out: the limit on its one lane here lets out less than one WLFI a day.",'WLFI is left out: its one lane here lets out less than one a day.').replace("The same money is on the holders' own cards","The same money is on holders' cards") if key in('o2','cv','o6') else t
    if key=='o6': t=t.replace(" The question on whose LINK it is no longer decides `whose`: LINK is under 1% of the value.",'').replace('permissionLessExecutionThresholdSeconds = 3,600 (456-461)','3,600 seconds (456-461)')
    if key=='cv': t=t.replace('(a contract, minimum delay 10,800 s)','(minimum delay 10,800 s)').replace(', read at block 26,700,000; releases simulated.','; releases simulated.')
    ln_=len(t[t.index('## Reviewer notes'):]); w=t[t.index('## What happens')+16:t.index('## Evidence')].strip(); print('   ',f'${old:,} -> ${new:,}','notes',ln_,'what',len(w)); open(p,'w').write(t); return ln_
lanes=lambda o:[s for s,a in J['of'] if a==o]
for k in (ONLY if __name__=="__main__" else []):
    if k=='o2': run(k,'offramp-408428bc',O2,lanes(O2))
    elif k=='cv': run(k,'committeeverifier-7bce1a32',O2,lanes(O2))
    elif k=='o6': run(k,'offramp-26d3681d',O6,lanes(O6))
    else: run(k,'commitstore-'+k+'-ocr',OF1[LN[k]],[LN[k]])
if __name__=="__main__": print("END")
