# rewrite the value side of the older DVN cards at block 26,700,000
import io,contextlib,re,sys,json,os,glob,subprocess
from hold import *
with contextlib.redirect_stdout(io.StringIO()): from tab import O as X,R,val,own,reg,POOL,TM,H,cls
P=json.load(open('/tmp/dv/price.json')); bya={v['address'].lower():(k,v) for k,v in P.items()}
EP='0x1a44076050125825900e736c501f859c50fe728c'; UL='0xc02ab410f0734efa3f14628780e6e695156024c2'; U1='0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'; DEAD='0x'+'0'*36+'dead'; CT='(uint64,uint8,uint8,uint8,address[],address[])'
q=lambda s:json.dumps(s,ensure_ascii=False); E=lambda a:'https://etherscan.io/address/'+a; sl=lambda s:'0x'+keccak(text=s)[:4].hex()
MC_='0xca11bde05977b3631167028862be2a173976ca11'
def ec(t,d,f=None):
    r=rpc('eth_call',[{'to':t,'data':d,**({'from':f} if f else {})},B]); return ('ok',r['result']) if 'result' in r else ('err',str(r['error'].get('data') or r['error'].get('message')))
def c(i,k,says,fr):
    assert 5<=len(says)<=140,(len(says),says); return '- id: %s\n'%q(i)+''.join('  %s: %s\n'%(a,q(b)) for a,b in k.items())+'  says: %s\n  for: [%s]\n'%(q(says),', '.join(fr))
def route(a,d,pref=None):
    """the route on which the fewest verifiers besides d are needed"""
    b=None
    for e,t,rq,op in X[a]['cfg']:
        if d not in rq: continue
        n=len(rq)+max(0,t-len(set(rq)&set(op)))
        if e==pref: return e,n
        if b is None or n<b[1]: b=(e,n)
    return b
def cfg(a,w,d,fr,pref=None):
    e,n=route(a,d,pref); lib=UL if e>=30000 else U1; data=sl('getUlnConfig(address,uint32)')+encode(['address','uint32'],[a,e]).hex(); r=ec(lib,data)[1]; x=decode([CT],bytes.fromhex(r[2:]))[0]
    return c(f'config-{a[2:6]}-{e}',dict(call=lib,data=data,**{'is':r}),f"{w}, endpoint {e}: {len(x[4])} verifiers required, this one among them; {x[3]} of {len(x[5])} optional",fr)
def held(a,w,fr):
    t=X[a]['token'] if X[a]['token'] in bya else None; o=[]
    s,v=bya[t]; b=call(t,'balanceOf(address)',(a,),['uint256']); return c('held-'+a[2:6],{'call':t,'fn':'balanceOf(address)(uint256)','args':[a],'is':b},f"{w} holds {b/10**v['decimals']:,.2f} {s}",fr)
def rel(a,d,fr,amt=None,pref=None,typ=b'',what='its whole balance'):
    e,n=route(a,d,pref); t=X[a]['token']; s,v=bya[t]; sd=call(a,'sharedDecimals()',(),['uint8']); b=amt or call(t,'balanceOf(address)',(a,),['uint256']); p=call(a,'peers(uint32)',(e,),['bytes32']); m=typ+bytes(12)+b'\x11'*20+(b//10**(v['decimals']-sd)).to_bytes(8,'big')
    data=sl('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)')+encode(['(uint32,bytes32,uint64)','bytes32','bytes','address','bytes'],[(e,p,10**12),b'\x07'*32,m,DEAD,b'']).hex(); r=ec(a,data,EP)
    if r[0]=='ok': return c(f'release-{a[2:6]}',{'call':a,'data':data,'from':EP,'is':'0x'},f'one delivered message from endpoint {e} pays {what} to an account it names',fr)
    return c(f'capped-{a[2:6]}',{'call':a,'data':data,'from':EP,'reverts_with':r[1]},f'a message for more than {what} is refused by the rate limit',fr)
def drop(a,w,d,fr):
    e,n=route(a,d); x=decode([CT],bytes.fromhex(ec(UL,sl('getUlnConfig(address,uint32)')+encode(['address','uint32'],[a,e]).hex())[1][2:]))[0]; rq=[z for z in x[4] if z!=d]; op=list(x[5]); cf=encode([CT],[(x[0],len(rq) or 255,len(op) or 255,x[3],rq,op)]); data=sl('setConfig(address,address,(uint32,uint32,bytes)[])')+encode(['address','address','(uint32,uint32,bytes)[]'],[a,UL,[(e,2,cf)]]).hex(); g=X[a]['deleg']
    y=ec(EP,data,g); n_=ec(EP,data,DEAD); assert y[0]=='ok' and n_[0]=='err',(a,y,n_)
    return c('delegate-'+a[2:6],{'call':EP,'fn':'delegates(address)(address)','args':[a],'is':g},f'the account that can change the settings of {w}',fr)+c('drop-'+a[2:6],{'call':EP,'data':data,'from':g,'is':'0x'},'that account can set a configuration without this verifier',fr)+c('drop-other-'+a[2:6],{'call':EP,'data':data,'from':DEAD,'reverts_with':n_[1]},'the same call from another account is refused',fr)
def many(i,cs,says,fr):
    d='0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(t,True,bytes.fromhex(x)) for t,x in cs]]).hex(); return c(i,{'call':MC_,'data':d,'is':ec(MC_,d)[1]},says,fr)
def feed(n,ad,says):
    ad=ad.lower(); return c('price-'+n,{'call':ad,'fn':'latestAnswer()(int256)','is':call(ad,'latestAnswer()',(),['int256'])},says,['notes'])
def write(W,d,keep,checks,usd,txs,just,act,what,ev,mech,ck,hist,sev=None,title=None,lvl='executed'):
    f=[x for x in glob.glob(W+'/findings/*'+d[2:10]+'*')][0]; t=open(f).read(); h=t.index('\nchecks:'); s=t.index('\nsources:'); body=t.index('\n## What happens'); head=t[:h]; old=re.split(r'(?m)^(?=- id: )',t[h+9:s+1]); assert keep(old[1]) is not None
    kept=''.join(x for x in old[1:] if keep(re.match(r'- id: (\S+)',x)[1].strip('\'"')))
    def st(k,v,ind=''):
        nonlocal head; head,n=re.subn(r'(?m)^%s%s:.*(?:\n%s  +\S.*)*$'%(ind,k,ind) if not ind else r'(?m)^%s%s:.*$'%(ind,k),lambda m:'%s%s: %s'%(ind,k,v),head,count=1); assert n,k
    st('justification',q(just)); st('action',q(act)); st('as_of','2026-12-24'); st('block','26700000'); st('evidence_level',lvl); st('usd',usd,'  '); st('basis','escrow','  '); st('txs_90d',txs,'  ')
    if sev: st('severity',sev)
    if title: st('title',q(title))
    H_=t[t.index('### History'):].rstrip()
    new=head+'\nchecks:\n'+kept+''.join(checks).rstrip('\n')+t[s:body]+'\n## What happens\n\n'+what+'\n\n## Evidence\n\n'+'\n'.join('- '+x for x in ev)+'\n\n## Reviewer notes\n\n### Mechanism\n\n'+mech+'\n\n### Checks\n\n'+ck+'\n\n'+H_+'\n- 2026-12-25: '+hist+'\n'
    pl=lambda s:re.sub(r'\]\(http[^)]*\)',']',s); assert len(what)<=300,len(what); assert len(just)<=120,len(just); assert len(act)<=140,len(act)
    for x in ev: assert len(pl(x))<=200,(len(pl(x)),x)
    n=len(new[new.index('## Reviewer notes'):]); assert n<=3000,n; open(f,'w').write(new); print(f,'notes',n,'what',len(what),'usd',usd)
FEED=json.load(open('/home/user/wmain/tools/tokens.json'))['feeds']
