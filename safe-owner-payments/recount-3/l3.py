# pass 2: former owners of each Safe, whether they ran it, and who had sent them ETH before that
from es import *
from an import *
D=json.load(open('l3.json')) if os.path.exists('l3.json') else {};L=json.load(open('l2.json'));TX=json.load(open('fund.json'))
RM='0xf8d49fc529812e9a7c5c50e69c20f0dccc0db8fa95c98bc58cc9a4f1c1299eaf'
for n,s in enumerate(L):
    if s in D: continue
    f=f'es/{s[2:10]}.json'
    try:
        lg=q(module='logs',action='getLogs',address=s,topic0=RM,fromBlock=0,toBlock=26738500)
        fm={}
        for l in lg:
            o='0x'+(l['topics'][1][-40:] if len(l['topics'])>1 else l['data'][-40:]);fm[o]=int(l['blockNumber'],16)
        fm={o:b for o,b in fm.items() if o not in O[s]}
        out=[];ran=[]
        if fm:
            T=json.load(open(f))['txlist'] if os.path.exists(f) else q(module='account',action='txlist',address=s,startblock=0,endblock=26738500,page=1,offset=1000,sort='asc')
            last={}
            for t in T:
                if t['to']==s and t['input'][:10]=='0x6a761202' and t['isError']=='0' and t['from'] in fm and int(t['blockNumber'])<=fm[t['from']]: last[t['from']]=(int(t['blockNumber']),t['hash'])
            ran=list(last);pay={a for a,x in F[s].items() if a not in O[s] and kind(a)!='c' and int(a,16) and x[0]-x[1]>1}
            for o,(b,h) in last.items():
                if o not in TX: TX[o]=[[int(t['blockNumber']),t['hash'],t['from'],int(t['value'])] for t in q(module='account',action='txlist',address=o,startblock=0,endblock=26738500,page=1,offset=1000,sort='asc') if t['to']==o and t['value']!='0' and t['isError']=='0'];json.dump(TX,open('fund.json','w'))
                for bb,hh,fr,v in TX[o]:
                    if fr in pay and bb<b: out.append([fr,o,bb,hh,v/1e18,b,h])
        D[s]=dict(former=fm,ran=ran,fund=out);json.dump(D,open('l3.json','w'))
        print(n,len(L),s[2:10],[(a[2:10],round(F[s][a][0]/1e3)) for a in fm if a in F[s] and F[s][a][0]>1000],sorted({x[0][2:10] for x in out}),flush=True)
    except SystemExit as e: print(s,e,flush=True)
print('L3DONE')
