exec(open('none.py').read().split("k=collections.defaultdict(list)")[0]); import hashlib,subprocess
fam=collections.defaultdict(list)
for a in C:
    c=code(a); im=IM.get(a); h=hashlib.sha256((im+str(len(c)) if im else re.sub(r'73[0-9a-f]{40}|7f[0-9a-f]{64}','',c)).encode()).hexdigest()[:8] if c else 'x'; fam[h].append(a)
txt=subprocess.run(['git','grep','-h','-o','-i','-E','address: ["\']?0x[0-9a-f]{40}','origin/main','--','findings','triage','fixed'],capture_output=True,text=True,cwd='/home/user/workspace/repo').stdout.lower(); card=set(re.findall(r'0x[0-9a-f]{40}',txt))
F=sorted(fam.values(),key=lambda v:-sum(V[a] for a in v)); json.dump(F,open('fam.json','w')); print(len(F))
for v in F: 
    a=v[0]; im=IM.get(a); s=sum(V[x] for x in v); print(round(s/1e6),len(v),'carded',sum(x in card for x in v),a,'len',len(code(a))//2-1,'impl',(im or '')[:10],'dc' if ops(code(a))[0xf4] else '-', 'x'.join(sorted({z for z,_ in H[a]}))[:30])
