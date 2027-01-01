import json,re,subprocess,sys
S=json.load(open('searchT.json'));B=json.load(open(sys.argv[1]));EP=1610
W=sys.argv[3] if len(sys.argv)>3 else '/home/user/workspace/rhf'
g=subprocess.run(['git','grep','-hoE','^  address: .?0x[0-9a-fA-F]{40}','origin/main','--','findings','fixed','triage'],cwd=W,capture_output=True,text=True).stdout
C=set([x.lower() for x in re.findall('0x[0-9a-fA-F]{40}',g)]);print('carded addresses',len(C))
O=[]
for a,x in B.items():
    c=x['eth']*EP;m=0;t=[]
    for k,n in x['tok'].items():
        v=n*S[k]['px']
        if S[k]['cash']: c+=v
        else: m+=v
        t.append((v,S[k]['sym'],S[k]['cash'],k))
    O.append(dict(a=a,cash=c,mkt=m,eth=x['eth'],top=sorted(t,reverse=True)[:5],carded=a in C))
for cut,nm in ((0,'all'),(1,'uncarded')):
    for lo,hi in ((1e7,9e99),(5e6,1e7),(2e6,5e6),(1e6,2e6)):
        q=[o for o in O if lo<=o['cash']<hi and not(cut and o['carded'])]
        r=[o for o in O if o['cash']<1e6 and lo<=o['mkt']+o['cash']<hi and not(cut and o['carded'])]
        print(nm,f'{lo/1e6:.0f}M+',len(q),round(sum(o['cash'] for o in q)/1e6,1),'| only by market tokens',len(r))
json.dump([o for o in O if not o['carded'] and o['cash']+o['mkt']>=1e6],open(sys.argv[2],'w'))
U=sorted([o for o in O if not o['carded'] and o['cash']>=1e6],key=lambda o:-o['cash'])
for o in U[:45]: print(o['a'],round(o['cash']/1e6,2),round(o['mkt']/1e6,1),round(o['eth']),[(s.encode('ascii','replace').decode()[:10],round(v/1e6,2)) for v,s,c,k in o['top'] if v>1e5])
