import os,sys,json,time,urllib.request
K=os.environ.get('ETHERSCAN_API_KEY','')
def q(**p):
    p.update(chainid=1,apikey=K);u='https://api.etherscan.io/v2/api?'+'&'.join(f'{a}={b}' for a,b in p.items())
    for t in range(6):
        time.sleep(2.0)
        try:
            r=json.load(urllib.request.urlopen(urllib.request.Request(u,headers={'User-Agent':'x'}),timeout=60))
            if r.get('status')=='1' or 'No ' in str(r.get('message')): return r['result'] if isinstance(r['result'],list) else []
            m=str(r.get('result'))[:80]
        except Exception as e: m=type(e).__name__
        time.sleep(3)
    raise SystemExit('etherscan: '+m.replace(K,'K') if K else m)
def allp(action,addr,**x):
    out=[];sb=0;seen=set()
    while 1:
        r=q(module='account',action=action,address=addr,startblock=sb,endblock=26738500,page=1,offset=1000,sort='asc',**x)
        for t in r:
            k=json.dumps(t,sort_keys=True)
            if k in seen: continue
            out.append(t)
        if len(r)<1000: return out
        nb=int(r[-1]['blockNumber']);seen={json.dumps(t,sort_keys=True) for t in out if int(t['blockNumber'])==nb};sb=nb
