import sys; sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/dpow'); from walk import *
code=lambda a:CD.get(a,'0x')
is_ms=lambda a:a in safe or ('a0e67e2b' in code(a) and 'dc8452cd' in code(a)) or ('c01a8c84' in code(a) and '20ea8d86' in code(a))
def paths(a,seen=(),d=0):
    if d>6: return
    for b,l in up(a).items():
        if b in seen: continue
        if is_ms(b): yield b,seen+(a,),l
        elif len(code(b))>4: yield from ((m,p,k_) for m,p,k_ in paths(b,seen+(a,),d+1))
tg=[a for a in V if V[a]>=1e7 and not is_ms(a)]; R=collections.defaultdict(dict); hasms=set()
for a in tg:
    for m,p,l in paths(a):
        hasms.add(a); o=R[m].get(a)
        if o is None or len(p)<len(o[0]): 
            ks=[up(x).get(y) for x,y in zip(p,p[1:]+(m,))]; R[m][a]=(p[1:],ks)
if __name__=='__main__':
    print('targets',len(tg),'reached by a multisig',len(hasms),'multisigs',len(R),'of them other than Safes',sum(m not in safe for m in R))
    S=sorted(R,key=lambda m:-sum(V[a] for a in R[m]))
    print('>=10M in all',len(S))
    for m in S[:70]: print(m,round(sum(V[a] for a in R[m])/1e6),len(R[m]),'S' if m in safe else 'M',[(a[:10],round(V[a]/1e6),'>'.join(R[m][a][1])) for a in sorted(R[m],key=lambda a:-V[a])[:2]])
    json.dump({m:{a:[list(p),k] for a,(p,k) in t.items()} for m,t in R.items()},open(O+'reach.json','w'))
