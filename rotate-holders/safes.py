"""Classify every holder at its card's block: account, delegation, Safe (followed through its owners and modules), zero or burn, contract."""
import json,collections,re
from node import *
C=json.load(open('/tmp/w8/holders.json'))
def burn(a): n=int(a,16); return n<2**20 or a[-4:]=='dead' and n<2**32 or a in('0x'+'dead'*10,'0x'+'f'*40,'0x000000000000000000000000000000000000dead','0xdead000000000000000042069420694206942069')
for c in C.values():
    H=re.findall(r'0x[0-9a-f]{40}\b',c['holder'])
    c['named']=H; c['alt']=[a for a in dict.fromkeys([*c['get'].values(),*([c['admin']] if re.fullmatch('0x[0-9a-f]{40}',c['admin']) else []),*c['checks']]) if a not in H and a!=c['a'] and re.fullmatch('0x[0-9a-f]{40}',a)]
by=collections.defaultdict(set)
for c in C.values(): by[c['block']]|=set(c['named']+c['alt'])
K={}
SEN='0000000000000000000000000000000000000000000000000000000000000001'
for b,A in by.items():
    seen=set();todo={a for a in A if not burn(a)}
    for a in A-todo: K[a,b]=dict(t='burn')
    while todo:
        L=sorted(todo);seen|=todo;todo=set();cd=codes(L,b);con=[a for a in L if cd[a][0] and not(cd[a][0]==23 and cd[a][1][:3]==b'\xef\x01\0')]
        for a in L:
            if a not in con: K[a,b]=dict(t='7702' if cd[a][0] else 'eoa')
        r=multi([(a,s) for a in con for s in('e75235b8','a0e67e2b','cc2f8452'+SEN+f'{10:064x}',sel('owner()'),sel('admin()'),sel('getMinDelay()'),sel('delay()'))],b)
        for i,a in enumerate(con):
            x=r[7*i:7*i+7];k=dict(t='contract',n=cd[a][0])
            try: th=decode(['uint256'],x[0][1])[0];ow=list(decode(['address[]'],x[1][1])[0])
            except Exception: th=0;ow=[]
            if x[0][0] and x[1][0] and th and ow:
                k.update(t='safe',th=th,own=ow)
                try: k['mod']=list(decode(['address[]','address'],x[2][1])[0]) if x[2][0] else None
                except Exception: k['mod']=None
                todo|={o for o in ow+(k['mod'] or []) if (o not in seen and not burn(o))}
                for o in ow:
                    if burn(o): K[o,b]=dict(t='burn')
            else:
                k['owner']=adr(x[3]);k['adm']=adr(x[4]);k['delay']=[int.from_bytes(z[1],'big') if z[0] and len(z[1])==32 else None for z in x[5:7]]
                todo|={o for o in(k['owner'],k['adm']) if o and o not in seen and not burn(o)}
                for o in(k['owner'],k['adm']):
                    if o and burn(o): K[o,b]=dict(t='burn')
            K[a,b]=k
        todo-=seen
        print(b,len(L),'contracts',len(con),flush=True)
def can(a,b,p=()):
    """True, False, or 'read' when a contract has to be read"""
    k=K[a,b]
    if k['t']=='burn' or a in p: return False
    if k['t'] in('eoa','7702'): return True
    if k['t']=='safe':
        v=[can(o,b,p+(a,)) for o in k['own']]
        if sum(x is True for x in v)>=k['th']: return True
        if sum(x is not False for x in v)>=k['th'] or k['mod']: return 'read'
        return False
    return 'read'
S=collections.Counter();out={}
for n,c in C.items():
    b=c['block'];N={a:can(a,b) for a in c['named']};A={a:can(a,b) for a in c['alt']}
    v='ok' if True in N.values() else ('named-'+('read' if 'read' in N.values() else 'dead')) if N else 'alt-ok' if True in A.values() else 'alt-read' if 'read' in A.values() else 'alt-dead' if A else 'none'
    iss='rotate' if n.endswith('rotate-signer-before-migrating') else 'other'
    S[iss,v]+=1;out[n]=dict(v=v,N=N,A=A,**c)
    # a dead owner-like address beside a live one, for cards without a named holder
    if v=='alt-ok' and any(x is False for x in A.values()): S[iss,'alt-ok with a dead one']+=1;out[n]['mixed']=True
print(S);json.dump(out,open('/tmp/w8/verdict.json','w'));json.dump({f'{a}|{b}':k for (a,b),k in K.items()},open('/tmp/w8/K.json','w'))
