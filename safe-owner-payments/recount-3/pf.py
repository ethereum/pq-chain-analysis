# from the payer's side: did a payer of >=1% send ETH to an owner (or former owner) before that owner last ran the Safe
from es import *
from fin2 import *
D=json.load(open('pf.json')) if os.path.exists('pf.json') else {}
NN={}
def rpc(m,*p):
    import urllib.request
    return json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/v',json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'content-type':'application/json'}),timeout=60)).get('result')
CACHE={}
for s in sorted(R,key=lambda s:(R[s][1]=='',s)):
    if s in D: continue
    e=ev(s);ow=set(O[s])|set((L3.get(s) or {}).get('former',{}))
    if e['i']+sum(e['fund'].values())+sum(e['form'].values())<500 and R[s][1]=='' : pass
    try:
        f=f'es/{s[2:10]}.json';hit=[]
        big=[a for a,x in F[s].items() if a not in ow and kind(a)=='eoa' and int(a,16) and x[0]-x[1]>.01*max(e['T'],1) and a not in e['fund'] and a not in POCKET]
        run=None
        for a in big:
            if a not in NC: NC[a]=int(rpc('eth_getTransactionCount',a,hex(26738500)),16)
            if NC[a]>=5000: continue
            if run is None:
                T=json.load(open(f))['txlist'] if os.path.exists(f) else q(module='account',action='txlist',address=s,startblock=0,endblock=26738500,page=1,offset=1000,sort='desc')
                run={}
                for t in T:
                    if t['to']==s and t['input'][:10]=='0x6a761202' and t['isError']=='0' and t['from'] in ow: run[t['from']]=max(run.get(t['from'],0),int(t['blockNumber']))
            if not run: break
            if a not in CACHE: CACHE[a]=allp('txlist',a)
            h=[(int(t['blockNumber']),t['hash'],t['to'],int(t['value'])/1e18) for t in CACHE[a] if t['from']==a and t['value']!='0' and t['isError']=='0' and t['to'] in run and int(t['blockNumber'])<run[t['to']]]
            if h: hit.append([a,h[0][2],h[0][0],h[0][1],h[0][3],run[h[0][2]],''])
        D[s]=hit;json.dump(D,open('pf.json','w'))
        if big: print(len(D),s[2:10],[a[2:10] for a in big][:6],'HIT' if hit else '',[(h[0][2:10],round(F[s][h[0]][0]/1e3)) for h in hit],flush=True)
    except SystemExit as x: print(s,x,flush=True)
json.dump(NC,open('nonce.json','w'));print('PFDONE',flush=True)
