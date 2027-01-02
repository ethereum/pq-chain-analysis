# roles.py: who holds a role on the large tokens at the block: RoleGranted from Etherscan, then hasRole read on the node
import json,sys,os,time,urllib.request
sys.path[:0]=['../hold2'];from price import mc,sel,rpc,B,u
W=json.load(open('wide.json'));C=W['C'];X=set(C)|{x for a in C for x in W['G'][a].values() if W['K'].get(x,[''])[0]=='contract'}
R=mc([(a,sel('hasRole(bytes32,address)')+bytes(64)) for a in X],400);L=[a for a,r in zip(list(X),R) if r[0] and len(r[1])==32];print(len(X),'asked',len(L),'have roles',flush=True)
def es(q):
    for _ in range(8):
        try:
            r=json.load(urllib.request.urlopen(urllib.request.Request('https://api.etherscan.io/v2/api?chainid=1&apikey='+os.environ['ETHERSCAN_API_KEY']+'&'+q,headers={'User-Agent':'x'}),timeout=40))
            if isinstance(r['result'],list): return r['result']
        except Exception: pass
        time.sleep(1.3)
    return None
O={}
for n,a in enumerate(L):
    r=es(f'module=logs&action=getLogs&address={a}&topic0=0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d&fromBlock=0&toBlock=26740000&page=1&offset=999')
    if r is None: O[a]=None;continue
    P=sorted({(x['topics'][1],'0x'+x['topics'][2][26:]) for x in r if len(x['topics'])>2});Z=mc([(a,sel('hasRole(bytes32,address)')+bytes.fromhex(k[2:])+bytes(12)+bytes.fromhex(w[2:])) for k,w in P],400)
    O[a]=dict(n=len(r),m=[p for p,z in zip(P,Z) if u(z)==1])
    if n%50==0: print(n,flush=True);json.dump(O,open('roles.json','w'))
    time.sleep(.25)
json.dump(O,open('roles.json','w'));print('DONE',flush=True)
