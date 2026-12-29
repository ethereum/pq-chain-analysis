import sys,json; sys.path.insert(0,'REPO/d6288b'); sys.path.insert(0,'REPO/d6288')
from es import g,src
from q import R,call
import functools; print=functools.partial(print,flush=True)
END=26732540; b=hex(END); D=json.load(open('/tmp/f17.json')); C={}
def info(a):
    if a in C: return C[a]
    cd=R('eth_getCode',a,b)['result']; n=int(R('eth_getTransactionCount',a,b)['result'],16); z=dict(code=len(cd)//2-1,nonce=n)
    t=[]
    for act in('txlist','txlistinternal'):
        r=g(module='account',action=act,address=a,page=1,offset=200,sort='asc',endblock=END); t+=[x for x in r if isinstance(x,dict)] if isinstance(r,list) else []
    t.sort(key=lambda x:int(x['blockNumber'])); z['fund']=next((x['from'] for x in t if x['to'].lower()==a and int(x['value'])>0),None); z['peers']={x['from'].lower() for x in t}|{x['to'].lower() for x in t if x['to']}
    k=g(module='account',action='tokentx',address=a,page=1,offset=300,sort='desc',endblock=END); k=k if isinstance(k,list) else []; z['tok']={x['from'].lower() for x in k if int(x['value'])>10**5}|{x['to'].lower() for x in k if int(x['value'])>10**5}; z['npay']=len({x['from'] for x in k if x['to'].lower()==a}); z['many']=len(k)
    if z['code']>30:
        s=src(a); z['name']=s[0]; c=g(module='contract',action='getcontractcreation',contractaddresses=a); z['by']=c[0]['contractCreator'] if isinstance(c,list) and c else None
        o=call(a,'owner()(address)',b=b); z['owner']=o if isinstance(o,str) and len(o)==42 else None; ow=call(a,'getOwners()(address[])',b=b); z['owners']=[x.lower() for x in ow] if isinstance(ow,tuple) else None
    C[a]=z; return z
for n,d in D.items():
    a=d['a']; own=[o for o in d['own'] if o!=d['creator'].lower()]; cr=d['creator'].lower()
    r=g(module='account',action='txlist',address=a,page=1,offset=500,sort='desc',endblock=END); snd={}
    for t in r if isinstance(r,list) else []: 
        if t['to'].lower()==a and t['input']!='0x': snd[t['from'].lower()]=snd.get(t['from'].lower(),0)+1
    pay=sorted([(k[1],k[0],v) for k,v in d['flows'] if v[0] and (v[1]>=100 or k[0] in('ETH','WETH','WBTC') and v[1]>=1)],key=lambda z:-z[2][1]*(1580 if z[1] in('ETH','WETH') else 1)); P=list(dict.fromkeys(p[0] for p in pay))[:6]
    print(f'\n## {n} senders {[(k[:10],v) for k,v in sorted(snd.items(),key=lambda z:-z[1])[:4]]}'); S=own+[cr]+[s for s in snd if s not in own and s!=cr][:3]+P; role=lambda q:'own' if q in own else 'creator' if q==cr else 'payer' if q in P else 'sender'
    for q in dict.fromkeys(S):
        z=info(q); lk=[(role(o),o[:10]) for o in dict.fromkeys(S) if o!=q and (o in z['peers'] or o in z['tok'])]
        print('  ',role(q),q,'code',z['code'],'nonce',z['nonce'],'fund',(z['fund'] or '-')[:10],'payers',z['npay'],'/',z['many'],z.get('name',''),'by',(z.get('by') or '')[:10],'owner',(z.get('owner') or '')[:10],[o[:8] for o in z.get('owners') or []],'LINKS',lk)
