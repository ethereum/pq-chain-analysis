import re,yaml
from collections import defaultdict,Counter
W=[c for c in open('/tmp/w8/g115').read().split() if 'wallets-fixed' in c]
R=defaultdict(list); ids=Counter(); bad=[]
for c in W:
    t=open(f'/tmp/w8/g2/{c}.md').read(); h=yaml.safe_load(t.split('---',2)[1]); b=t.split('---',2)[2]; ch={x['id']:x for x in h['checks']}
    A=h['contract']['address']; en=ch['enclave']['is']; cl=ch['client']['is']; he=ch.get('heir-key',{}).get('is'); sp=ch['spends']['is']
    ids[tuple(ch)]+=1
    p=[]
    if A[:10] not in c.replace('contract-','0x'): p.append('id')
    for k in('code','enclave-code'): pass
    if ch['enclave-code']['code']!=en or ch['enclave-code']['is']!='empty' or ch['enclave-nonce']['nonce']!=en: p.append('enclave checks point elsewhere')
    for k in('codesize','proxy','reinit','delayoff','modeoff','open','enclave-needed','enclave','client','spends'):
        x=ch[k]; a=x.get('call') or x.get('code') or x.get('bytecode')
        if a.lower()!=A.lower(): p.append(k+' other address')
    m=b.split('### Mechanism')[1]
    if en not in m: p.append('enclave not in notes')
    if cl not in m: p.append('client not in notes')
    if he and he not in m: p.append('heir')
    if f"nonce {ch['enclave-nonce']['is']}" not in m: p.append('enclave nonce '+str(ch['enclave-nonce']['is']))
    s=re.search(r'has made (\d+) signed calls?',b); 
    if not s or int(s[1])!=int(sp): p.append(f'spends {sp} vs {s and s[1]}')
    if p: bad.append((c,p))
    n=re.sub(r'0x[0-9a-fA-F]+(?:\.\.\.[0-9a-f]+)?|contract-\w{8}','~',b); n=re.sub(r'\b\d[\d,.]*\b','N',n)
    for l in re.split(r'(?<=[.!?])\s+|\n',n.split('### History')[0]):
        if l.strip(): R[l.strip()].append(c)
    v=re.search(r'value at block[^\n]*',b); R['V '+(v[0] if v else 'none')].append(c); R['usd %s %s'%(h['value'].get('usd'),h['value'].get('whose'))].append(c)
print(len(W),'id sets',[(len(k),v) for k,v in ids.items()]); base=set(ids.most_common(1)[0][0])
for k,v in ids.items(): print(v,'extra',set(k)-base,'missing',base-set(k))
print(bad)
for l,v in sorted(R.items(),key=lambda x:-len(x[1])):
    if len(v)<80: print(len(v),l[:330],'|',v[0][9:17] if len(v)<4 else '')
