# morphoadd.py LISTFILE /tmp/mor_GROUP.txt : names a Safe's Morpho Blue positions on its card in $SW/triage, each with its checks. value.usd stays the tool's.
import sys,os,glob,re,ast,json,time,urllib.request
sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/sg/'+x for x in('held','pos','')]
from who import *
import who as WW
q0=open('safegen2.py').read();exec(q0[q0.index('def q('):q0.index('def q(')+600].split('\ndef ')[0] if 'def q(' in q0 else '')
MO='0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb';W_=os.environ['SW'];BL=26740000;U='http://127.0.0.1:8546/s4338'
from eth_abi import encode,decode
from eth_utils import keccak
def rpc_(m,p): return json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=90))
def cl(to,sg,ty,v,out,fr=None):
    r=rpc_('eth_call',[{'to':to,'data':'0x'+(keccak(text=sg)[:4]+encode(ty,v)).hex(),**({'from':fr} if fr else {})},hex(BL)]);return decode(out,bytes.fromhex(r['result'][2:])) if 'result' in r else None
def sym(t):
    d=cl(t,'decimals()',[],[],['uint8'])[0]
    try: s=cl(t,'symbol()',[],[],['string'])[0]
    except Exception: s=t[:10]
    return s,d
def chk(i,kv,says,fo):
    assert len(says)<=140,(len(says),says);return f'- id: {i}\n'+''.join(f'  {k}: {v}\n' for k,v in kv)+f'  says: "{says}"\n  for: [{fo}]\n'
WP='(address,address,address,address,uint256)';ST='0x9999999999999999999999999999999999999999'
L=[a.lower() for a in open(sys.argv[1]).read().split()];M={l[:10]:ast.literal_eval(l[l.index('open ')+5:]) for l in open(sys.argv[2]) if 'open [(' in l}
for a in L:
    O=M.get(a[:10])
    if not O: continue
    P=[]
    for i,s,b,k in O:
        m=cl(MO,'market(bytes32)',['bytes32'],[bytes.fromhex(i[2:])],['uint128']*6);p=cl(MO,'idToMarketParams(bytes32)',['bytes32'],[bytes.fromhex(i[2:])],['address']*4+['uint256'])
        price({p[0],p[1]});lp=WW.PX.get(p[0]);cp=WW.PX.get(p[1])
        pv=lambda x:(x[0] if isinstance(x,(list,tuple)) else x) if x else 0
        sy,d=sym(p[0]);sup=s*(m[0]+1)//(m[1]+10**6);deb=b*(m[2]+1)//(m[3]+10**6)
        cs,cd_=sym(p[1]) if int(p[1],16) else('-',18)
        P.append(dict(i=i,s=s,b=b,k=k,m=m,p=p,sy=sy,d=d,sup=sup,deb=deb,cs=cs,cd=cd_,usd=sup/10**d*pv(lp),debusd=deb/10**d*pv(lp),colusd=k/10**cd_*pv(cp),lp=pv(lp),cp=pv(cp)))
    tot=sum(x['usd']+x['colusd']-x['debusd'] for x in P);big=sorted([x for x in P if x['usd']+x['colusd']>1000 or x['lp']==0 and x['sup']],key=lambda x:-(x['usd']+x['colusd']));print(a[:10],'markets',len(P),'net usd',round(tot),[(x['sy'],round(x['sup']/10**x['d'],2),round(x['deb']/10**x['d'],2),x['cs'],round(x['k']/10**x['cd'],4),round(x['usd']),round(x['colusd']),round(x['debusd']),x['lp'],x['cp']) for x in big],flush=True)
    if not big or '--dry' in sys.argv: continue
    f=glob.glob(f'{W_}/triage/*{a[2:10]}-owner*')[0];t=open(f).read();t=re.sub(r'- id: morpho-\d\S*\n(?:  .*\n)+','',t);t=re.sub(r'\n- On Morpho[^\n]*','',t);K='';S=[]
    for n,x in enumerate(big[:3],1):
        am=f"{x['sup']/10**x['d']:,.0f} {x['sy']}";ps=f'  ["{x["i"]}", "{a}"]'.strip()
        what=f"it lent {am} there, by its shares and the market's totals" if x['sup'] else f"its collateral there: {x['k']/10**x['cd']:,.2f} {x['cs']}"
        if x['k'] and x['deb']: what=f"its collateral there is {x['k']/10**x['cd']:,.2f} {x['cs']}, against a loan of {x['deb']/10**x['d']:,.0f} {x['sy']}"
        K+=chk(f'morpho-{n}',[('call',f'"{MO}"'),('fn','"position(bytes32,address)(uint256,uint128,uint128)"'),('args',ps),('is',f"[{x['s']}, {x['b']}, {x['k']}]")],what,'notes')
        K+=chk(f'morpho-{n}-market',[('call',f'"{MO}"'),('fn','"market(bytes32)(uint128,uint128,uint128,uint128,uint128,uint128)"'),('args',f'["{x["i"]}"]'),('is','['+', '.join(map(str,x['m']))+']')],f"that market's totals, in {x['sy']}",'notes')
        r=f"{am} lent" if x['sup'] else f"{x['k']/10**x['cd']:,.2f} {x['cs']} as collateral" +(f" against {x['deb']/10**x['d']:,.0f} {x['sy']} borrowed" if x['deb'] else '')
        if x['sup'] and not x['b']:
            fr=x['m'][0]-x['m'][2];w=min(x['sup'],fr)*999//1000
            o=cl(MO,f'withdraw({WP},uint256,uint256,address,address)',[WP,'uint256','uint256','address','address'],[x['p'],w,0,a,ST],['uint256','uint256'],a)
            if o and w/10**x['d']*(x['lp'] or 1)>100:
                dt='0x'+(keccak(text=f'withdraw({WP},uint256,uint256,address,address)')[:4]+encode([WP,'uint256','uint256','address','address'],[x['p'],w,0,a,ST])).hex()
                K+=chk(f'morpho-{n}-run',[('call',f'"{MO}"'),('data',f'"{dt}"'),('from',f'"{a}"'),('is','"0x'+encode(['uint256','uint256'],list(o)).hex()+'"')],f"a call from the Safe sends {w/10**x['d']:,.0f} {x['sy']} of it to a stranger",'notes');r+=f", {w/10**x['d']:,.0f} of them free to withdraw at the block" if w<x['sup']*.99 else ''
            else: r+=', none of it free to withdraw at the block'
        if x['k']:
            for pc in(100,95,90,80,70,60,50,40,30,20,10,5):
                w=x['k']*pc//100;sg=f'withdrawCollateral({WP},uint256,address,address)';v=[x['p'],w,a,ST];ty=[WP,'uint256','address','address'];dt='0x'+(keccak(text=sg)[:4]+encode(ty,v)).hex()
                if 'result' in rpc_('eth_call',[{'to':MO,'data':dt,'from':a},hex(BL)]):
                    wa=f"{w/10**x['cd']:,.2f} {x['cs']}";K+=chk(f'morpho-{n}-run',[('call',f'"{MO}"'),('data',f'"{dt}"'),('from',f'"{a}"'),('is','"0x"')],f"a call from the Safe sends {wa} of it to a stranger"+(' while the loan stays open' if x['deb'] else ''),'notes');r+=f", {wa} of which can be taken out "+('while the loan stays open' if x['deb'] else 'at once');break
        S.append(f"{r} (morpho-{n})")
    rest=len(big)-3
    line='- On Morpho, which that reading and `value.usd` leave out, the Safe also has '+'; '.join(S)+(f'; and {rest} smaller position{"s" if rest>1 else ""}' if rest>0 else '')+'. The forged keys can take these too.'
    t=t.replace('\nsources:\n','\n'+K+'sources:\n',1);h=re.search(r'(?m)^- What it holds[^\n]*',t)[0];t=t.replace(h,h+'\n'+line,1);i0=t.index('## What happens');w0=t[i0:].split('\n\n')[1];w1=re.sub(r' (?:On Morpho it also has|It has also) [^.]*(?:\.\d+[^.]*)*\.$','',w0);x=big[0]
    if max(x['usd'],x['colusd'])>=250000:
        add=f" It has also lent {x['sup']/10**x['d']:,.0f} {x['sy']} on Morpho." if x['usd']>=x['colusd'] else f" It has also put up {x['k']/10**x['cd']:,.0f} {x['cs']} as collateral on Morpho."
        if len(w1+add)<=300: w1+=add;t=re.sub(r'(- id: morpho-1(?:-market)?\n(?:  .*\n)*?  for: \[)notes\]',r'\1what, notes]',t)
        else: print('   WHAT TOO LONG')
    t=t.replace(w0,w1,1);open(f,'w').write(t);print('   notes',len(t.split('## Reviewer notes')[1].strip()),line)
