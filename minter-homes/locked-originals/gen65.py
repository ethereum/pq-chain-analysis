"""Generator for LayerZero V2 application entries, modelled on cbbtcoftadapter-0357b01f. Writes to gen65out/, never to the repository.
   python gen65.py 0xADDRESS [...]     needs lz4.json (settings, route that pays) and list65.json (who can change)
   Open decisions sit in ONE place, RULES: the lead's answer on ratings and on the value of a token without an approved price."""
from lz3 import *
import subprocess,re,yaml,os,glob,datetime
RULES=dict(severity='MEDIUM', unpriced_value=0)   # severity is the ONE switch for both generators: 'LOW' or 'MEDIUM'; $0 for a token tools/tokens.json does not price
WHY={'LOW':'one known operator makes the change with a setting (R1/R2, the owner, 2026-12-25)','MEDIUM':'the setting alone only swaps one ECDSA verifier for another, so a post-quantum verifier has to be deployed first (the lead, #209, 2026-12-26)'}
W_='/home/user/w30/'; OUT=os.path.abspath('gen65out')
EID={30101:'Ethereum',30102:'BNB Chain',30106:'Avalanche',30109:'Polygon',30110:'Arbitrum',30111:'Optimism',30125:'Celo',30150:'Klaytn',30168:'Solana',30181:'Mantle',30183:'Linea',30184:'Base',30214:'Scroll',30303:'Zircuit',30367:'HyperEVM',30383:'Plasma',30274:'X Layer',30280:'Sei',30290:'Taiko',30295:'Flare',30319:'World Chain',30320:'Unichain',30322:'Morph',30324:'Abstract',30326:'Initia',30329:'Hemi',30332:'Sonic',30339:'Ink',30362:'Berachain',30365:'XDC',30369:'Nibiru',30370:'Plume',30375:'Katana',30377:'TAC',30389:'Gate Layer',30390:'Monad',30394:'Injective EVM',30396:'Stable',30398:'MegaETH',30402:'Redbelly',30403:'Citrea',30407:'Pharos',30409:'Chiliz',30410:'Tempo',30412:'Gensyn',30416:'Robinhood Chain',30417:'Arc',30465:'Anubis',30500:'Starknet',30600:'Stellar',30303:'Zircuit',30323:'Codex',30255:'Fraxtal',30150:'Kaia'}
A={x['address']:x for x in json.load(open('list65.json'))}; L=json.load(open('lz4.json')); ES='https://etherscan.io/address/'; LIB='0xc02ab410f0734efa3f14628780e6e695156024c2'
EID={**{int(e):n for e,n in json.load(open('eids.json')).items() if n},**EID}
NW=['no','one','two','three','four','five','six','seven','eight','nine']
CARDS={}
for f in glob.glob(W_+'findings/*.md'):
    m=re.search(r'\n  address: ["\']?(0x[0-9a-f]{40})',open(f).read()); b=os.path.basename(f)[:-3]
    if m and re.search('dvn|verifier',b) and 'rotate' not in b: CARDS[m.group(1)]=b
hx=lambda b:'0x'+b.hex()
def kind(q):
    c=cl(q); r=mm([(q,'getThreshold()',()),(q,'getOwners()',()),(q,'required()',())]); h,o,rq=dc(r[0] or b'','uint256'),dc(r[1] or b'','address[]'),dc(r[2] or b'','uint256')
    return 'plain key' if c in(0,23) else f'Safe, {h} of {len(o)}' if h and o else f'multisig, {rq} of {len(o)}' if rq and o else 'contract'
def depth(t):
    import urllib.request
    try: r=json.load(urllib.request.urlopen(urllib.request.Request('https://api.dexscreener.com/token-pairs/v1/ethereum/'+t,headers={'User-Agent':'curl/8'}),timeout=20))
    except Exception as e: raise SystemExit('dexscreener '+str(e))
    q=[(p.get('liquidity') or {}).get('usd') or 0 for p in r]; return f"Its {len(q)} DEX pool{'s' if len(q)!=1 else ''} on Ethereum held ${sum(q):,.0f} in all (DexScreener, 2026-12-26)." if q else 'DexScreener lists no pool for it on Ethereum.'
def one(a):
    o=L[a]; x=A.get(a); eid,rt=next((int(e),v) for e,v in o['routes'].items() if isinstance(v,dict) and isinstance(v.get('res'),float)); chain=EID.get(eid)
    if not chain: chain=f'endpoint {eid}'
    t=o['t']; r=mm([(t,'decimals()',()),(t,'balanceOf(address)',(a,)),(a,'decimalConversionRate()',()),(t,'symbol()',()),(t,'balanceOf(address)',(T,)),(E2,'delegates(address)',(a,))]); d=dc(r[0],'uint8'); bal=dc(r[1],'uint256'); rate=dc(r[2] or b'','uint256') or 10**max(0,d-6); sym=dc(r[3],'string'); b0=dc(r[4],'uint256') or 0; dele=dc(r[5],'address')
    lib,peer,u,ln,ino=info(a,eid); am=min(int(round(rt['res']*10**d)),bal if not o['mint'] else 2**255)//rate*rate; mint=o['mint'] and bal<10**d
    calls,ov,keys=steps(a,eid,oft(T,am,d,rate)); last=(list(u[4])+list(u[5])[:u[3]])[-1]; calls2,ov2,_=steps(a,eid,oft(T,am,d,rate),drop=last); ov2={q:v for q,v in ov2.items() if v['stateDiff']}
    def tx(cs,ov_):
        q=(k('balanceOf(address)')[:4]+encode(['address'],[T])).ljust(64,b'\0'); c=b''.join(blk(p,y)+b'\x50' for p,y in cs)+push(q[:32])+b'\x5f\x52'+push(q[32:])+push(b'\x20')+b'\x52'+push(b'\x20')+b'\x5f'+push(b'\x24')+b'\x5f\x5f'+push(bytes.fromhex(t[2:]))+b'\x5a\xf1\x50'+push(b'\x20')+b'\x5f\xf3'
        z=dict(call=ST,data='0x00000000',override={ST:{'code':hx(c)},**ov_}); z['from']=T; z['is']=rpc('eth_call',[{'from':T,'to':ST,'data':'0x00000000'},B,z['override']]); return z
    good,bad=tx(calls,ov),tx(calls2,ov2); got=int(good['is'],16)-b0; assert got>0,(a,'route no longer pays'); assert int(bad['is'],16)==b0,(a,'one key short still pays')
    num=lambda v:f'{v/10**d:,.0f}' if v>=1000*10**d else f'{v/10**d:,.2f}'; whole=got>=.95*bal and not mint; nreq,nopt,thr=len(u[4]),len(u[5]),u[3]; ks=sum(q for _,q in keys)
    sc=k('setConfig(address,address,(uint32,uint32,bytes)[])')[:4]+encode(['address','address','(uint32,uint32,bytes)[]'],[a,lib,[(eid,2,encode(['(uint64,uint8,uint8,uint8,address[],address[])'],[(255,1,255,0,['0x589dedbd617e0cbcb916a9223f4d1300c294236b'],[])]))]])
    s1=rpc('eth_call',[{'from':dele,'to':E2,'data':hx(sc)},B]); s2=rpc('eth_call',[{'from':T,'to':E2,'data':hx(sc)},B]); assert isinstance(s1,str),(a,'delegate cannot switch',s1)
    ul=k('getUlnConfig(address,uint32)')[:4]+encode(['address','uint32'],[a,eid]); kd=kind(dele)
    need=f"{NW[nreq]} required verifier{'s' if nreq!=1 else ''}"+(f" and {NW[thr]} of {NW[nopt]} optional ones" if thr else '')
    verb='mints' if mint else 'pays out'; F=lambda *f:list(f)
    ch=[dict(id='token',call=a,fn='token()(address)',**{'is':t,'says':f"the application's token is {sym}",'for':F('what','evidence-1')})]
    if not mint: ch.append(dict(id='held',call=t,fn='balanceOf(address)(uint256)',args=[a],**{'is':bal,'says':f"it holds {num(bal)} {sym}",'for':F('what','evidence-1','whose','notes')}))
    ch+=[dict(id='config',call=lib,data=hx(ul),**{'is':rpc('eth_call',[{'to':lib,'data':hx(ul)},B]),'says':f"messages from {chain} need {need}",'for':F('what','evidence-2','justification','notes')}),
     dict(id='lib',call=E2,fn='getReceiveLibrary(address,uint32)(address,bool)',args=[a,eid],**{'is':[lib,bool(rt['libdef'])],'says':'those messages come through the library that holds this configuration','for':F('evidence-2','notes')}),
     dict(id='peer',call=a,fn='peers(uint32)(bytes32)',args=[eid],**{'is':hx(peer),'says':f"it has a peer on {chain}, so the route is open",'for':F('what','notes')}),
     dict(id='release',**good,says=f"{ks} test signer keys push a forged message through every real step; the attacker gets {num(got)} {sym}",**{'for':F('what','evidence-1','justification','notes')}),
     dict(id='one-key-short',**bad,says=f"with one of those {ks} keys missing, the same steps {'mint' if mint else 'release'} nothing",**{'for':F('evidence-1','notes')}),
     dict(id='delegate',call=E2,fn='delegates(address)(address)',args=[a],**{'is':dele,'says':'the account that can change the verifiers','for':F('justification','action','evidence-3','notes')}),
     dict(id='switch',call=E2,data=hx(sc),**{'from':dele,'is':s1,'says':'that account can set other verifiers','for':F('justification','action','evidence-3','notes')}),
     dict(id='switch-other',call=E2,data=hx(sc),**{'from':T,'reverts_with':s2['error']['data'],'says':'the same call from another account is refused','for':F('notes')})]
    m=re.match(r'Safe, (\d+) of (\d+)',kd)
    if m: ch.append(dict(id='safe',call=dele,fn='getThreshold()(uint256)',**{'is':int(m.group(1)),'says':f'that account is a Safe that needs {m.group(1)} signatures','for':F('evidence-3','notes')}))
    elif kd=='plain key': ch.append(dict(id='plain-key',code=dele,**{'is':'empty' if cl(dele)==0 else 'delegation','says':'that account is a plain key','for':F('evidence-3','notes')}))
    os.makedirs(OUT,exist_ok=True); p0=subprocess.run(['uv','run','-q',W_+'tools/new_finding.py',a,'--pattern','PQ-5','--issue','dvn-mint' if mint else 'dvn-escrow','--block','26700000','--who','parithosh:01a257b2-46d3','--out',OUT],cwd=W_,env={**os.environ,'ETH_RPC_URL':'http://127.0.0.1:8546/s4338'},capture_output=True,text=True)
    f=[z for z in glob.glob(OUT+'/*.md') if a[2:10] in z]; assert f,(p0.stdout+p0.stderr)[-400:]; txt=open(f[0]).read(); head,body=txt.split('\n---\n',1); y=yaml.safe_load(head[4:])
    title=(f"{sym} can be minted on forged LayerZero verifier signatures" if mint else f"{sym} adapter releases its escrow on forged LayerZero verifier signatures"); title=title if len(title)<=80 else title.replace('releases its escrow on forged LayerZero verifier signatures','pays out on forged LayerZero signatures'); assert 20<=len(title)<=80,title
    y.update(title=title,severity=RULES['severity'],justification=f"{'Six' if ks==6 else NW[ks].capitalize()} forged keys {'mint '+sym if mint else 'release the escrow'}; the application can switch verifiers once a post-quantum one exists.",category='quantum-exposure',impact='funds-loss',action="Set verifiers that check post-quantum signatures for every route, once such verifiers exist.",evidence_level='executed',checks=ch,related=sorted({CARDS[v] for v in list(u[4])+list(u[5]) if v in CARDS}))
    y['value'].update(whose='users'); priced=bool(y['value']['usd'])
    if not priced: y['value']['usd']=RULES['unpriced_value']
    signers=f"{NW[nreq]} fixed verifier{'s' if nreq!=1 else ''}"+(f" and {NW[thr]} of {NW[nopt]} others" if thr else '')
    what=f"This LayerZero application {'mints '+sym if mint else 'holds '+num(bal)+' '+sym+' and pays it out'} on messages from other chains. A message from {chain} counts once {signers} sign{'s' if nreq==1 and not thr else ''} it with ECDSA keys. A quantum attacker who derives {NW[ks]} of those keys can fake a message and {'mint' if mint else 'take'} {'the '+sym if whole else 'at least '+num(got)+' at once'}."
    ev=[f"In a simulation, {NW[ks]} test keys make [the application]({ES}{a}) {'mint' if mint else 'release'} {num(got)} {sym} through LayerZero's real steps; with one key missing, nothing.",
        f"Its [receive library]({ES}{lib}#readContract) accepts a message from {chain} once {signers} approve{'s' if nreq==1 and not thr else ''} it.",
        f"One [account]({ES}{dele}), {'a plain key' if kd=='plain key' else ('a contract' if kd=='contract' else 'a '+kd.replace(',',' that needs',1) if m or kd.startswith('multisig') else 'a contract')}, can set other verifiers."]
    chk=re.search(r'### Checks\n\n(.*?)\n\n### History',body,re.S).group(1); hist=re.search(r'- [\d-]+: scaffolded.*',body).group(0)
    mk=f"The token has no approved price, so value.usd is {RULES['unpriced_value']}. {'Supply' if mint else 'Held'}: {o['sup'] if mint else bal/10**d:,.0f} {sym}, ${(o['cap'] if mint else o['usd']):,.0f} at DefiLlama's quote on 2026-12-26. {depth(t)}" if not priced else 'Value: the balance at the price of tools/tokens.json.'
    others=[int(e) for e in o['routes'] if int(e)!=eid and isinstance(o['routes'][e],dict)]
    nt=f"""## What happens

{what}

## Evidence

"""+'\n'.join('- '+e for e in ev)+f"""

## Reviewer notes

### Mechanism

The attacker's signatures pass each verifier's quorum check. quorumChangeAdmin makes the attacker an admin on those signatures alone, and execute then calls verify on ReceiveUln302. commitVerification passes once every required approval is in, and the endpoint's lzReceive calls the application, which {'mints' if mint else 'transfers the token'}. {'Endpoint '+str(eid)+' is '+chain+'; keys' if chain!=f'endpoint {eid}' else 'Keys'} per verifier: {', '.join(v+' '+str(q) for v,q in keys)}.

### Checks

{chk}
- The simulation adds test keys to each verifier's signers and changes nothing else; every contract runs its real code.
- {mk}
- {'One message for the whole balance pays.' if whole else 'The amount is the largest of a few sizes that passed, a lower bound; the limit was not read.'}
- Rated {RULES['severity']}: {WHY[RULES['severity']]}. The application's own account sets the verifiers. None checks post-quantum signatures today. LayerZero and the verifiers' operators are outside parties.
- {'Other routes, settings read but not simulated: endpoints '+', '.join(map(str,others))+'.' if others else 'It is the only route read.'}

### History

{hist}
- 2026-12-26: judgment and checks written; the forged message run through the full route.
"""
    pl=lambda s:re.sub(r'\[([^\]]*)\]\([^)]*\)',r'\1',s)
    assert len(pl(what))<=300,('what',len(pl(what)),what)
    for e in ev: assert len(pl(e))<=200,('ev',len(pl(e)),e)
    assert len(y['justification'])<=120,(len(y['justification']),y['justification'])
    y['sources'][0]['who']='parithosh:01a257b2-46d3, Claude'; y['as_of']=str(y['as_of']); y['sources'][0]['date']=str(y['sources'][0]['date']); order=['id','format','title','status','severity','justification','category','pattern','study','as_of','block','contract','value','activity','impact','action','evidence_level','checks','sources','reviews','related']
    open(f[0],'w').write('---\n'+re.sub(r"^(\s*(?:- )?(?:as_of|date): )'([\d-]+)'$",r'\1\2',yaml.safe_dump({q:y[q] for q in order if q in y},sort_keys=False,allow_unicode=True,width=100000),flags=re.M)+'---\n\n'+nt); print('ok',f[0],len(nt.split('## Reviewer notes')[1]),sym,num(got),'keys',ks)
if __name__=='__main__':
    for a in sys.argv[1:]: one(a)
