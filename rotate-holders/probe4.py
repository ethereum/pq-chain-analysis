"""For cards whose replacing call skylenet's run did not pass: find the contract that has the setter, everyone who might hold its gate, and run it from each."""
import sys,json,re,yaml;sys.argv=['x','/tmp/x.out'];sys.path.insert(0,'../rotate')
import scan;from scan import *
from node import multi as mc,adr,rpc as nrpc,encode as enc,keccak as kk
import safes_lib as SL,callers
V=json.load(open('/tmp/w8/verdict.json'));T=json.load(open(sys.argv[2] if len(sys.argv)>2 else '/tmp/w8/todo4.json'))
OUTF='/tmp/w8/probe4.jsonl';done={json.loads(l)['id'] for l in open(OUTF) if any(x['got'] in('ok','open') or 'nh' in x for x in json.loads(l)['res'])} if os.path.exists(OUTF) else set()
F='/home/user/wmain/fixed/';NM=re.compile(r'^(set|add|grant|update|change|transfer|swap|register|rotate|remove|init|modify|toggle|authorize|whitelist|allow|replace|approve|install|enable|upgrade|white)',re.I)
OT='0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
def logs(a,t0,b):
    r=es(f'module=logs&action=getLogs&address={a}&fromBlock=0&toBlock={b}&topic0={t0}&page=1&offset=300');return r if isinstance(r,list) else []
PX={}
def impl(a,b):
    if a in PX: return PX[a]
    x=nrpc('eth_getStorageAt',[a,'0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc',hex(b)]);return '0x'+x[-40:] if int(x,16) else a
def run(n):
    c=V[n];b=c['block'];h=yaml.safe_load(open(F+n+'.md').read().split('\n---\n')[0][4:]);act=str(h.get('action'));A=c['a']
    if (h.get('contract') or {}).get('proxy_of'): PX[A]=str(h['contract']['proxy_of']).lower()
    ck=h.get('checks') or [];tg=[A]+[str(x[k]).lower() for x in ck for k in('call','source') if x.get(k)]
    for x in ck:
        for q in re.findall(r'0x[0-9a-fA-F]{40}\b',json.dumps([x.get('is')])): tg.append(q.lower())
    tg=[t for t in dict.fromkeys(tg) if not SL.burn(t)][:14];res=[]
    names=[w for w in re.findall(r'\b([a-zA-Z_]\w+)\b',act) if NM.match(w) and re.search('[A-Z]',w)]
    if c['fn'] and NM.match(c['fn']): names.append(c['fn'].split('(')[0])
    names=list(dict.fromkeys(names))
    body=open(F+n+'.md').read()
    if not names: names=list(dict.fromkeys(w for w in re.findall(r'\b([a-z]\w+[A-Z]\w+)\b',body) if NM.match(w)))[:4]
    for t in tg:
        if SL.look(t,b)['t']!='contract': continue
        D=scan.src(impl(t,b));fs=[x for x in D['abi'] if x.get('type')=='function' and x['name'] in names and x.get('stateMutability') not in('view','pure')]
        if not fs: continue
        g=mc([(t,scan.sel(q)[2:]) for q in GET],b);H={adr(r):q for q,r in zip(GET,g) if adr(r)}
        rb=[x['name'] for x in D['abi'] if x.get('type')=='function' and not x['inputs'] and [o['type'] for o in x.get('outputs',[])]==['bytes32'] and re.search('ROLE|ADMIN',x['name'])][:8]
        roles=[r[1] for r in mc([(t,scan.sel(x+'()')[2:]) for x in rb],b) if r[0] and len(r[1])==32]+[b'\0'*32] if rb else [b'\0'*32]
        for l in logs(t,'0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d',b):
            if len(l['topics'])>2: H.setdefault('0x'+l['topics'][2][-40:],'role log')
        for l in logs(t,OT,b): 
            if len(l['topics'])>2: H.setdefault('0x'+l['topics'][2][-40:],'owner log')
        r=es(f'module=contract&action=getcontractcreation&contractaddresses={t}')
        if isinstance(r,list) and r: H.setdefault(r[0]['contractCreator'].lower(),'creator')
        for so in('asc','desc'):
            r=es(f'module=account&action=txlist&address={t}&startblock=0&endblock={b}&page=1&offset=150&sort={so}')
            for x in(r if isinstance(r,list) else []):
                if x['isError']=='0': H.setdefault(x['from'].lower(),'sender')
        for z in {t,impl(t,b)}:
            for q in re.findall(r'73([0-9a-f]{40})',nrpc('eth_getCode',[z,hex(b)])): H.setdefault('0x'+q,'in the code')
        zz=scan.multi([(t,'0x')],{t:{'code':scan.S_}},b)[0][1]
        for q in range(16):
            r=int.from_bytes(zz[32*q:32*q+32],'big')
            for w in(r&(2**160-1),(r>>8)&(2**160-1)):
                if w>>140 and w&0xffffffffff: H.setdefault(f'0x{w:040x}',f'slot {q}')
        for q in [c['holder'],c['admin']]+list(c['checks']): 
            if re.fullmatch('0x[0-9a-f]{40}',q): H.setdefault(q,'card')
        for q in re.findall(r'0x[0-9a-fA-F]{40}\b',body): H.setdefault(q.lower(),'card text')
        vw=[x['name'] for x in D['abi'] if x.get('type')=='function' and not x['inputs'] and [o['type'] for o in x.get('outputs',[])]==['address']][:40]
        X=[adr(r) for r in mc([(t,scan.sel(q+'()')[2:]) for q in vw],b)] if vw else []
        X+=[a for a,k in H.items() if k=='in the code' or k.startswith('slot')]
        X=[a for a in dict.fromkeys(X) if a and int(a,16)>>80 and a!=t]
        for a in X: H.setdefault(a,'getter')
        for a in [a for a in X if SL.look(a,b)['t']=='contract'][:9]:
            L=es(f'module=logs&action=getLogs&address={a}&fromBlock=0&toBlock={b}&page=1&offset=400')
            for l in L if isinstance(L,list) else []:
                for q in l['topics'][1:]+[l['data'][:66]]:
                    if len(q)==66 and int(q,16)>>140 and int(q,16)<2**160: H.setdefault('0x'+q[-40:],'log of '+a[:10])
            for g in mc([(a,scan.sel(q)[2:]) for q in GET],b):
                if adr(g): H.setdefault(adr(g),'owner of '+a[:10])
        H={a:k for a,k in H.items() if a!=t and int(a,16)>>80};HL=[a for a in H if H[a]!='sender'][:420]+[a for a in H if H[a]=='sender'][:100];best=None
        for x in fs[:3]:
            S=f"{x['name']}({','.join(scan.ty(i) for i in x['inputs'])})";cs=[]
            for v in(dict(len=1,n=1,b=True),dict(len=3,n=1,b=True),dict(len=1,n=0,b=False),dict(len=1,n=10**6,b=True)):
                for ro in(roles if any(i['type']=='bytes32' for i in x['inputs']) else [None]):
                    try: cs.append(scan.sel(S)+scan.encode([scan.ty(i) for i in x['inputs']],[scan.val(i,v,ro) for i in x['inputs']]).hex())
                    except Exception: pass
            for d in list(dict.fromkeys(cs))[:8]:
                rs=callers.run(HL+[scan.ST],t,d,b);st=rs[-1]
                ok=[a for a,q in zip(HL,rs) if q[0]];df=[a for a,q in zip(HL,rs) if not q[0] and q[1]!=st[1] and bytes.fromhex(a[2:]) not in q[1] and a[2:].encode() not in q[1]]
                w=('open',[]) if st[0] else ('ok',ok) if ok else ('args',df) if df else ('refused',[])
                rk=dict(refused=0,args=1,open=2,ok=3)
                if best is None or rk[w[0]]>rk[best[1]]: best=(S,w[0],w[1],scan.rv(st[1]) if not st[0] else 'ok',len(HL))
        if best:
            res.append(dict(t=t,fn=best[0],got=best[1],h=[(a,H[a],SL.verdict(a,b)) for a in best[2][:6]],stranger=best[3],nh=best[4],owners={q:SL.verdict(a,b) for a,q in H.items() if q in GET}))
            if best[1]=='ok': break
    return dict(id=n,names=names,res=res)
for n in T:
    if n in done: continue
    try: r=run(n)
    except Exception as e: r=dict(id=n,err=f'{type(e).__name__} {e}'[:150],res=[])
    open(OUTF,'a').write(json.dumps(r)+'\n')
    print(n[:-31],r.get('err',''),[(x['t'][:8],x['fn'][:38],x['got'],[(a[:10],k,v) for a,k,v in x['h'][:2]],x['stranger'][:40],x['owners'] if x['got']!='ok' else '') for x in r['res']],flush=True)
print('finished')
