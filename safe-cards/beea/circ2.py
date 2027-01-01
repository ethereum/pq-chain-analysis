# circ.py: open Safes of ours that received USDC minted straight to them by Circle (USDC.mint called directly, not through the cross-chain bridge)
import json,glob,re,os,subprocess,time,sys
Z='0x'+'0'*40;U='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
import urllib.request
def es(q):
    for t in range(6):
        try:
            r=json.load(urllib.request.urlopen(f'https://api.etherscan.io/v2/api?chainid=1&apikey={os.environ["ETHERSCAN_API_KEY"]}&{q}',timeout=40))['result']
            if isinstance(r,(list,dict)): return r
        except Exception: pass
        time.sleep(1.3)
    return []
files={}
for d in('/home/user/workspace/repo/.git',):
    for f in subprocess.run(['git','-C','/home/user/workspace/repo','ls-tree','-r','--name-only','origin/main','triage/','findings/'],capture_output=True,text=True).stdout.split(): files.setdefault(re.sub(r'.*-([0-9a-f]{8})-.*',r'\1',f),[]).append(f)
for f in os.listdir('/home/user/workspace/rp1/triage'): files.setdefault(re.sub(r'.*-([0-9a-f]{8})-.*',r'\1',f),[]).append('W'+f)
n=0
for r in sorted(glob.glob('R/*.json')):
    s=os.path.basename(r)[:8];R=json.load(open(r));V=R.get('V',{})
    P=[p for p in V if p!=Z and V[p][0]>1e5 and (p in R.get("owners",[]) or p in R.get("tied",[]) or p in R.get("half",[]))]
    if not P: continue
    fs=[f for f in files.get(s,[]) if 'owner-ecdsa' in f or 'owner-keys' in f]
    if not fs: continue
    t=open('/home/user/workspace/rp1/triage/'+fs[0][1:]).read() if fs[0][0]=='W' else subprocess.run(['git','-C','/home/user/workspace/repo','show','origin/main:'+fs[0]],capture_output=True,text=True).stdout
    who=(re.search(r'(?m)^  whose:(.*)$',t) or [0,''])[1].strip()
    if who not in('','mixed'): continue
    a=re.search(r'address: "?\'?(0x[0-9a-f]{40})',t)[1]
    for a in P:
     L=[x for x in es(f'module=account&action=tokentx&contractaddress={U}&address={a}&startblock=0&endblock=26740000&page=1&offset=999&sort=desc') if x['from']==Z];time.sleep(.35)
     d=c=0;ex=''
     for x in L[:40]:
         q=es(f'module=proxy&action=eth_getTransactionByHash&txhash={x["hash"]}');time.sleep(.35)
         v=int(x['value'])/1e6
         if q and q.get('input','')[:10]=='0x40c10f19': d+=v;ex=x['hash']
         else: c+=v
     n+=1;print(s,who or 'open','in from zero',a[:10],round(V[a][0]),'usdc mints',len(L),'direct',round(d),'other way',round(c),ex,flush=True)
print('CDONE',n)
