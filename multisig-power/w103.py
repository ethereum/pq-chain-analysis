exec(open('none2.py').read().split("fam=collections.defaultdict")[0]); import subprocess
from run2 import rpc,B,sel
A=json.load(open('cats.json'))['multisig itself']; M=[a for a in A]
gp=lambda *p:subprocess.run(['git','grep','-l','-i','-F','-f','/tmp/addr.txt','origin/main','--',*p],capture_output=True,text=True,cwd='/home/user/workspace/repo').stdout
open('/tmp/addr.txt','w').write('\n'.join(M+C))
def occ(*p):
    o=subprocess.run(['rg','-I','-N','-i','-o','-F','-f','/tmp/addr.txt',*p],capture_output=True,text=True,cwd='/home/user/workspace/runs2').stdout.lower().split(); return set(o)
own=subprocess.run(['git','grep','-h','-A1','-E','^contract:','origin/main','--','findings','triage','fixed'],capture_output=True,text=True,cwd='/home/user/workspace/repo').stdout.lower(); own=set(re.findall(r'0x[0-9a-f]{40}',own))
cop=occ('results'); rev=occ('review'); men=occ('findings','triage','fixed'); pr=open('/tmp/openfiles.txt').read().lower()
cx=lambda a:rpc('eth_getCode',[a,B])['result']; g=lambda a,f:rpc('eth_call',[{'to':a,'data':'0x'+bytes(sel(f)).hex()},B]).get('result') or '0x'
CC={}
def lib(a):
    # every address the code can delegate to: slot 0, EIP-1967, clone and pushed addresses
    c=code(a); L=[]
    m=re.search(r'363d3d373d3d3d363d73([0-9a-f]{40})',c); 
    if m: L.append('0x'+m[1])
    if ops(c)[0xf4]:
        s0=rpc('eth_getStorageAt',[a,'0x0',B])['result'][-40:]
        if '5460' in c[:400] and int(s0,16)>2**120: L.append('0x'+s0)
        if IM.get(a): L.append(IM[a])
        L+=['0x'+x for x in re.findall(r'73([0-9a-f]{40})',c) if int(x,16)>2**130 and x!='f'*40]
    r=[]
    for x in dict.fromkeys(L):
        if x not in CC: CC[x]=len(cx(x))//2-1
        r.append((x,CC[x]))
    return r
if __name__=='__main__':
    R=[]
    for a in sorted(M,key=lambda a:-V[a]):
        if a in own: continue
        th=g(a,'getThreshold()'); kind='Safe'; 
        if len(th)!=66: th=g(a,'required()'); kind='MultiSigWallet'
        if len(th)!=66: th=g(a,'m_required()'); kind='Parity-type wallet'
        o=g(a,'getOwners()'); ow_=['0x'+o[2:][i*64+24:(i+1)*64] for i in range(2,2+int(o[66:130],16))] if len(o)>130 else []
        L=lib(a); tk=sorted(H[a],key=lambda t:-t[1])[:2]
        R.append(dict(address=a,usd=round(V[a]),holds=[[s,round(x)] for s,x in tk],kind=kind if len(th)==66 else 'other',threshold=int(th,16) if len(th)==66 else None,owners=ow_,library=L,dead=bool(L) and any(n<=0 for _,n in L[:1]),copies=a in cop,review=a in rev,named=a in men,pr=sorted({l.split()[0] for l in pr.splitlines() if a[2:10] in l})))
    json.dump(R,open('w103.json','w'),indent=1); print(len(R),round(sum(r['usd'] for r in R)/1e6)); 
    print('dead',[r['address'] for r in R if r['dead']]); print('kinds',collections.Counter(r['kind'] for r in R)); print('copies',[r['address'] for r in R if r['copies']]); print('review',[r['address'] for r in R if r['review']]); print('pr',[(r['address'],r['pr']) for r in R if r['pr']]); print('named',[r['address'] for r in R if r['named']]); print('no owners',[r['address'] for r in R if not r['owners']])
    D=[(a,lib(a)) for a in C]; print('187 dead',[(a,round(V[a]/1e6),l) for a,l in D if l and l[0][1]<=0]); print('187 some dead',[(a,l) for a,l in D if l and any(n<=0 for _,n in l) and l[0][1]>0][:20])
