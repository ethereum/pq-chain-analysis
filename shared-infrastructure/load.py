import subprocess,yaml,json,tarfile,io,collections
d=subprocess.run(['git','archive','origin/main','findings','triage'],stdout=subprocess.PIPE).stdout
t=tarfile.open(fileobj=io.BytesIO(d));R=[]
for m in t:
    if not m.name.endswith('.md') or m.name.count('/')!=1: continue
    s=t.extractfile(m).read().decode()
    if 'severity: MEDIUM' not in s[:1500]: continue
    try: h,b=s[4:].split('\n---\n',1); y=yaml.load(h,Loader=yaml.CSafeLoader)
    except Exception as e: print('bad',m.name);continue
    R.append(dict(f=m.name,y={k:y.get(k) for k in('id','title','status','severity','justification','pattern','contract','value','action','block','category')},b=b.split('## Reviewer notes')[0],n=b.split('## Reviewer notes')[-1]))
json.dump(R,open('/tmp/m79.json','w'),default=str)
c=collections.Counter((r['y']['pattern'],r['y']['status'],r['f'].split('/')[0]) for r in R)
for k,v in c.most_common(40):print(v,k)
