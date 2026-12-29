from graph import *
import time,collections,os
while not os.path.exists('/tmp/w9/h1.json') or os.path.getmtime('/tmp/w9/h1.json')<os.path.getmtime('/tmp/w9/graph.out')-7200: time.sleep(10)
time.sleep(5);t0=time.time()
code,st,ref=pickle.load(open('/tmp/w9/g0.pkl','rb'))
S={l.strip() for l in open('/tmp/w9/tcset.txt') if l.strip()};R=set(json.load(open('/tmp/w9/rich.json')))
def near(a):
    o={'0x'+x for x in pushes(code[a])[0]}
    for v in st[a].values():
        for sh in (0,8,16,96):
            x=(v>>sh)&(2**160-1)
            if x>2**120 : o.add(f'0x{x:040x}')
    return o
par=collections.defaultdict(set)
for a in st:
    for x in near(a):
        if x not in R: par[x].add(a)
C=[x for x in par if x not in S]
sz=codes(sorted(C),B);I=[x for x in C if sz[x][0]>25]
print('cands',len(C),'contracts',len(I),int(time.time()-t0),flush=True)
json.dump({x:sorted(par[x]) for x in I},open('/tmp/w9/par.json','w'))
g=G();g.code=dict(code);cc=getcodes([x for x in I if x not in g.code]);g.code.update(cc)
n=collections.Counter();K=[]
for x in sorted(I,key=lambda x:-len(par[x])):
    n[g.code[x]]+=1
    if g.code[x] and n[g.code[x]]<=6:K.append(x)
print('kept',len(K),int(time.time()-t0),flush=True)
for i in range(0,len(K),400):
    g.load(K[i:i+400]);print(i,int(time.time()-t0),flush=True)
    pickle.dump((g.st,g.ref),open('/tmp/w9/g2.pkl','wb'))
h={}
for x in K:
    for y in g.ref.get(x,()):
        if y in S and y!=x:h.setdefault(y,[]).append(x)
json.dump(h,open('/tmp/w9/h2.json','w'));print('done',len(h))
