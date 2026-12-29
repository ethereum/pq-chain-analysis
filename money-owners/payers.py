import sys,json,re,subprocess; sys.path.insert(0,'REPO/d6288b'); sys.path.insert(0,'REPO/d6288')
from es import g,src
from q import R,call
from collections import defaultdict
END=26732540; b=hex(END)
N="f2c50016 8c33d309 8e3a4a72 38968cd2 ac48c371 14a63554 3e408dfe 5481fd7c 999d6bbd 8668ae23 c6e50432 b7edb5d7 2b9f31f8 fac18537 6ee9c261 e2d86d99 794c60af".split()
OUT={}
for n in N:
    f=subprocess.run(['git','-C','REPO','grep','-lE',f'^id: .*{n}-owner','refs/tmp/p6470' if n in('e2d86d99','794c60af') else 'origin/main','--','triage/'],capture_output=True,text=True).stdout.split()[0]
    s=subprocess.run(['git','-C','REPO','show',f],capture_output=True,text=True).stdout; a=re.search(r'address: ["\']?(0x\w{40})',s)[1].lower()
    own=call(a,'getOwners()(address[])',b=b); own=[x.lower() for x in own] if isinstance(own,tuple) else []
    if not own:
        for i in range(8):
            for sg in('signers(uint256)(address)','owners(uint256)(address)','ownersArr(uint256)(address)'):
                z=call(a,sg,(i,),b=b)
                if isinstance(z,str) and z.startswith('0x') and len(z)==42 and int(z,16): own.append(z.lower())
    c=g(module='contract',action='getcontractcreation',contractaddresses=a)[0]['contractCreator']
    m=defaultdict(lambda:[0,0,0,0]); 
    for act in('tokentx','txlist','txlistinternal'):
        r=g(module='account',action=act,address=a,endblock=END,page=1,offset=10000,sort='asc')
        for t in r if isinstance(r,list) else []:
            v=int(t['value'])/10**int(t.get('tokenDecimal') or 18); sy=t.get('tokenSymbol','ETH')
            if t.get('isError')=='1' or v==0 or sy not in('ETH','USDT','USDC','WETH','DAI','WBTC'): continue
            inn=t['to'].lower()==a; k=(sy,(t['from'] if inn else t['to']).lower()); x=m[k]; x[0 if inn else 2]+=1; x[1 if inn else 3]+=v
    OUT[n]=dict(a=a,own=own,creator=c,flows=[(k,v) for k,v in m.items()])
    print(f'\n## {n} {a} owners {[o[:10] for o in own]} creator {c[:10]}')
    for sy in sorted({k[0] for k in m}):
        L=[(k[1],v) for k,v in m.items() if k[0]==sy]; i=sorted([z for z in L if z[1][0]],key=lambda z:-z[1][1]); o=sorted([z for z in L if z[1][2]],key=lambda z:-z[1][3])
        tag=lambda q:q[:10]+('*OWN' if q in own else '')+('*CR' if q==c else '')
        print(' ',sy,'in',len(i),round(sum(z[1][1] for z in i),2),[(tag(q),v[0],round(v[1],2)) for q,v in i[:5]],'| out',len(o),round(sum(z[1][3] for z in o),2),[(tag(q),v[2],round(v[3],2)) for q,v in o[:5]],'| both',len([1 for q,v in L if v[0] and v[2]]))
json.dump(OUT,open('/tmp/f17.json','w'))
