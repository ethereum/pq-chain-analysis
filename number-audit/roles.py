import sys,re,glob,yaml; sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/numcheck'); import numcheck as n
NOUN=r'signers?|signatures?|validators?|keepers?|peers?|guardians?|members?|owners?|keys?|notar(?:y|ies)|attestors?|relayers?|executors?|cosigners?|hours?|days?|minutes?|years?|seconds|blocks|percent|%'
for p in sorted(glob.glob(sys.argv[1])):
    t=open(p).read(); h,b=t.split('\n---\n',1); H=yaml.safe_load(h.strip().removeprefix('---')); C=H.get('checks') or []
    th=[]
    for c in C:
        f=str(c.get('fn') or c.get('storage') and 'slot' or ''); i=c.get('is')
        if isinstance(i,list) : th.append(f"{c['id']}={'list'+str(len(i)) if len(i)>2 or not all(isinstance(x,(int,bool)) for x in i) else i}"+(''.join('/'+str(len(x)) for x in i if isinstance(x,list))))
        elif n.TH.search(f) or re.search(r'(?i)count|size|delay|length|n\b|number|period|duration|deadline|end|start|time',f): th.append(f"{c['id']}:{f.split('(')[0]}={i}")
    txt=' '.join(str(H.get(k) or '') for k in('title','justification','action'))+' ¶ '+b.split('### History')[0]+' ¶SAYS '+' ; '.join(str(c.get('says')) for c in C)
    txt=re.sub(r'\]\([^)]*\)',']',re.sub(r'\s+',' ',txt)); S=[]
    for m in re.finditer(r'(?i)\b(\d[\d,.]*|'+n.wd+r'|all|quarter|third|thirds)[ -](?:[a-z\'-]+ ){0,2}?('+NOUN+r')(?![a-z])',txt):
        s=txt[max(0,m.start()-18):m.end()+14].strip()
        if m[1].lower() in('all','single') : continue
        S.append(s)
    seen=[]; [seen.append(x) for x in S if x[14:44].lower() not in [y[14:44].lower() for y in seen]]
    print('##',p.split('/')[-1][:-3][:38],'|',', '.join(th)[:420]); print('   ',' · '.join(seen)[:1500])
