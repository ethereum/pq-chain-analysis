import json,collections,re
C=json.load(open('/tmp/w9/cards.json'));by=collections.defaultdict(list)
for c in C: by[c['address']].append(c)
rows=set(json.load(open('/tmp/w9/rows.json')))
W1='''28878305 4;727bf4ba 3;2dcdc6b5 5;d0e3f82a 9;1a5de76e 1;21404f88 2;4bc57f8e 7;315a31b9 2;287ed35e 1;95df7e34 1;a90004f5 1;70b2c1b8 1;ba2a995b 2;b12ca3db 3;02863c14 4;3191c486 1;659c6747 1;053172d4 3;33953d8d 1;5f01d8db 1;142c2f34 1;0a66bb08 1;8b5f6ff7 1;564d81b8 1;039a26c8 1;054fd342 1;2c4a81e2 2;0a99b6f0 1;5ab4a300 3;dcaf094f 2;b4fd4803 1;8fee279f 2;127b77df 1;57d7cb78 2;023d7404 1;74943c67 2;7a1bb70a 2;6fa7683e 3;3ffd8b91 1;22754dad 1;11d03067 1;01b5362e 1;7ff43e65 1;6770f0c1 1;3643ed1e 1;b3eddde1 1;0a180cf0 1;4624a5a7 1'''
W2='''64aa40d6 1;ea5edef1 8;d87026a5 2;ab1231f5 1;7aa1005b 1;9706b148 1;a9515623 1;876338f9 2;bf7d92af 1;9a90445b 3;bb49b456 1;1b031b4a 1;4d8ed5d3 1;e90a3bc5 1;605e9291 1;4274b153 1;2fcd5653 1;e8d3160d 1;48c6efab 1;ab675bbb 1;0c36a451 1;961e78b2 4;8e534962 1;12f0a9f5 1;f2559911 1;af5c15e7 2;288e4789 1;46a2b849 1;edfec0cb 2;cd82b509 1'''
W3='''062dfae0 2;1932d192 1;b75bb4c7 2;723be41f 0;ba8deefe 1;1287059e 1;12b82431 0;4b5ad00f 1;b8f4bde9 2;b9c6d2fd 1;e9684d8f 0;15d5ecb1 1;0d7f9657 1;29ab41e4 1;d3e2fc96 1;f600070c 1;2a8b992c 1;121cf791 0;0fa22508 1;31acaaea 1;7b0ce4d8 2;0ec1118d 8;d7c3935c 1;096bf55e 1'''
W=dict(x.split() for x in (W1+';'+W2+';'+W3).replace('\n','').split(';'))
P=collections.OrderedDict()
full={a[2:10]:a for a in by if (by[a][0]['run'] or {}).get('p')}
for i,p,n,c,_ in json.load(open('/tmp/w9/im4.json')): P.setdefault(full[i],[]).append((p,n,c))
for a,v in json.load(open('/tmp/w9/im7.json')).items():
    for p,n,c,r in v: P.setdefault(a,[]).append((p,n=='now',c))
skip={'3722359b','97076a3c','23fea551','896a4f34','b3eddde1'}
T={'now':[],'moved':[]};n=collections.Counter();held=[]
for a,v in P.items():
    k=a[2:10]
    if k in skip: continue
    cs=by[a];usd=[c.get('usd') for c in cs if c.get('usd') not in('0',None,'')]
    if usd: held.append((cs[0]['id'],usd))
    v=sorted(v,key=lambda x:(not x[1],not x[2]));cur=[x for x in v if x[1]];kind='now' if cur else 'moved'
    use=(cur or v);cov='card' if any(x[2] for x in use) else 'row' if any(x[0] in rows for x in use) else 'none'
    n[kind,cov]+=1
    pr=f"`{use[0][0]}`"+(f' and {len(use)-1} more' if len(use)>1 else '')
    cc=next((', '.join('`'+c.split(' ')[0]+'`' for c in x[2]) for x in use if x[2]),None) or ('a row' if cov=='row' else '**none**')
    T[kind].append((cov,'; '.join(f"`{c['dir']}/{c['id']}`" for c in cs)+(' (not INFORMATIONAL: '+cs[0]['severity']+')' if cs[0]['severity']!='INFORMATIONAL' else ''),W.get(k,'0'),pr,cc,a))
print(n,held)
R={}
M=[]
cl={'29ab41e4':1,'15d5ecb1':6,'12b82431':1,'7b0ce4d8':1,'ba8deefe':2,'0fa22508':15,'1287059e':6}
for x in W3.replace('\n','').split(';'):
    k,w=x.split();a=next(a for a in by if a[2:10]==k);cs=by[a];M.append(('; '.join(f"`{c['dir']}/{c['id']}`" for c in cs),w,cs[0]['run']['d'],[c.get('usd') for c in cs]))
print(len(M),[m for m in M if any(u not in('0',None,'') for u in m[3])])
O={'card':2,'row':1,'none':0}
def tab(L): return '| Card on the implementation | Own use | Proxy | The proxy\'s card |\n|---|--:|---|---|\n'+'\n'.join(f'| {c} | {w} | {p} | {cc} |' for cov,c,w,p,cc,_ in sorted(L,key=lambda x:(O[x[0]],x[1])))
json.dump(dict(n={k[0]+k[1]:v for k,v in n.items()},cards=[t[1] for L in T.values() for t in L]),open('/tmp/w9/im8.json','w'))
open('/tmp/w9/t_now.md','w').write(tab(T['now']));open('/tmp/w9/t_moved.md','w').write(tab(T['moved']))
open('/tmp/w9/t_m.md','w').write('| Card on the master copy | Own use | Clones |\n|---|--:|--:|\n'+'\n'.join(f'| {c} | {w} | {d} |' for c,w,d,_ in sorted(M)))
print({k:len(v) for k,v in T.items()});import collections as z;print(z.Counter(c['dir'] for L in T.values() for t in L for c in by[t[5]]),z.Counter(c['pattern'] for L in T.values() for t in L for c in by[t[5]]))
print([t[1] for L in T.values() for t in L if 'not INFO' in t[1]])
