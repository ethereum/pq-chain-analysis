"""Name, proxy implementation, owner and code hash of every contract holder #6132 didn't read."""
import json,csv,sys,os,hashlib,collections
sys.path.insert(0,'../rotate');os.environ.setdefault('X','1')
import scan
from node import *
V=json.load(open('/tmp/w8/verdict.json'));K=json.load(open('/tmp/w8/K.json'))
done={(r['card']) for r in csv.DictReader(open('/home/user/wmat/ok-contract-holders/holders.tsv'),delimiter='\t')}
R=collections.defaultdict(list)
for n,c in V.items():
    if n in done or c['v'] not in('named-read','alt-read'): continue
    for a in (c['named'] if c['v']=='named-read' else [a for a,o in c['A'].items() if o=='read']): R[a,c['block']].append(n)
out=[]
IM='360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
for (a,b),N in sorted(R.items(),key=lambda x:-len(x[1])):
    code=rpc('eth_getCode',[a,hex(b)]);imp='0x'+rpc('eth_getStorageAt',[a,'0x'+IM,hex(b)])[-40:]
    if int(imp,16)==0:
        import re
        m=re.match(r'0x363d3d373d3d3d363d73([0-9a-f]{40})',code);imp='0x'+m[1] if m else ('0x'+rpc('eth_getStorageAt',[a,'0x0',hex(b)])[-40:] if len(code)<700 else None)
    nm=[]
    for q in (a,imp):
        if not q or int(q,16)<2**32: continue
        try:
            r=scan.es(f'module=contract&action=getsourcecode&address={q}');nm.append(r[0]['ContractName'] if isinstance(r,list) else '?')
        except Exception as e: nm.append('err')
    k=K[f'{a}|{b}'];o=k.get('owner') or k.get('adm');ok=K.get(f'{o}|{b}',{}) if o else {}
    row=dict(a=a,b=b,t=k['t'],n=k.get('n'),imp=imp,name=nm,owner=o,ot=ok.get('t'),oth=ok.get('th'),delay=k.get('delay'),cards=N,nonce=int(rpc('eth_getTransactionCount',[a,hex(b)]),16))
    out.append(row);print(a,k['t'],k.get('n'),nm,'own',(o or '')[:10],ok.get('t'),'delay',k.get('delay'),len(N),N[0][:45],V[N[0]]['fn'][:40],V[N[0]]['how'][:10],flush=True)
json.dump(out,open('/tmp/w8/rd.json','w'));print('done',len(out))
