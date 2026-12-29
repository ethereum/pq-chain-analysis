import sys,json,re,glob,os,subprocess,collections;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/trust')
from cards import *
B=26738500
T={t['a']:t for t in json.load(open('/tmp/w10/atok.json'))};ix={a[2:8]:a for a in T}
pr=collections.defaultdict(set);cur=None
for l in open('/tmp/w10/a1.txt'):
    if l[0]=='#':cur=l[1:].strip()
    elif re.match('[0-9a-f]{40} ',l):pr[cur].add('0x'+l[:40])
for l in open('/tmp/w10/a2.txt'):
    if re.match('[0-9a-f]{40} ',l):a,_,t=l.split();pr[ix[t]].add('0x'+a)
H=sorted({h for s in pr.values() for h in s if h!='0x'+'0'*40});print(len(H),'holders')
def ext(L,op='3b'):
    o=[]
    for i in range(0,len(L),400):
        q=L[i:i+400];X='0x'+'77'*20
        r=rpc('eth_call',[{'to':X,'data':'0x'+''.join(a[2:].rjust(64,'0') for a in q)},hex(B),{X:{'code':'0x5f5b80361460135780'+'35'+op+'8152602001600156'+'5b5ff3'}}])[2:]
        o+=[int(r[64*j:64*j+64],16) for j in range(len(q))]
    return dict(zip(L,o))
C=ext(H);HH=ext(H,'3f');K=[a for a in H if C[a] not in(0,23)];print(len(K),'with code',sum(C[a]==23 for a in H),'7702',flush=True)
json.dump({a:[C[a],'%064x'%HH[a]] for a in H},open('/tmp/w10/codes.json','w'))
al=[t for t in T.values() if t['tvl']>1e5];W={}
for i in range(0,len(K)):
    r=multi([(t['a'],'70a08231'+K[i][2:].rjust(64,'0')) for t in al],B);h={}
    for t,x in zip(al,r):
        if x[0] and int(x[1].hex()[:64] or '0',16):
            v=int(x[1].hex()[:64],16)/10**t['d']*t['p']
            if v>1000:h[t['s']]=round(v)
    W[K[i]]=h
json.dump(W,open('/tmp/w10/hold.json','w'));print('done',sum(sum(h.values())>=1e6 for h in W.values()))
