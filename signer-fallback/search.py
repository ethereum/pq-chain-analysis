exec(open('/tmp/w14/yr.py').read().split("R='0xb3bd")[0])
import json,re
L=[x for x in json.load(open('/tmp/w14/iv.json')) if x['pat'] not in('PQ-20','PQ-26','PQ-40','PQ-19')]
ok=lambda a:re.fullmatch('0x[0-9a-f]{40}',a or '')
C={}
def load(A_):
    A_=[a for a in dict.fromkeys(A_) if a not in C]
    i=0;n=40
    while i<len(A_):
        b=A_[i:i+n];code='5f'+''.join('73'+a[2:]+'3b'+'808252'+'805f83602001'+'73'+a[2:]+'3c'+'602001'+'01' for a in b)+'5ff3'
        r=rpc('eth_call',[{'to':'0x00000000000000000000000000000000000c0de5','data':'0x'},B,{'0x00000000000000000000000000000000000c0de5':{'code':'0x'+code}}])
        if 'result' not in r:
            if n>5: n//=2;continue
            print('ERR',str(r)[:200]);i+=n;continue
        h=r['result'][2:];p=0
        for a in b: s=int(h[p:p+64],16);C[a]=h[p+64:p+64+2*s];p+=64+2*s
        i+=n;print(i,len(A_),flush=True)
load([a for x in L for a in(x['a'],x['p']) if ok(a)])
libs=lambda c:{'0x'+l for l in re.findall('73([0-9a-f]{40})',c) if 1<<100<int(l,16)<(1<<160)-1 and l!='f'*40}
load([l for a in list(C) for l in list(libs(C[a]))[:15]])
S=('1626ba7e','20c13b0b')
def kinds(c):
    r=set()
    for s in S:
        for m in re.finditer(s,c):
            i=m.start()
            if i%2: continue
            pre=c[max(0,i-2):i];post=c[i+8:i+20];r.add(s[:4]+(':D' if pre=='63' and re.match(r'(81)?14|8114|(..)?1461',post) else ':C'))
    return r
out=[]
for x in L:
    r={a:sorted(kinds(C[a])) for a in(x['a'],x['p']) if ok(a) and a in C and kinds(C[a])}
    for a in(x['a'],x['p']):
        if ok(a) and a in C:
            for l in libs(C[a]):
                if l in C and len(C[l])>400 and kinds(C[l]) : r['lib '+l]=sorted(kinds(C[l]))
    if r: out.append({**x,'hits':r})
json.dump(out,open('/tmp/w14/iv.out','w'));json.dump(C,open('/tmp/w14/codes.json','w'))
import collections
print('IVDONE',len(L),len(out),collections.Counter((x['sev'],x['pat'],x['st']) for x in out))
