# who gave each creator of the 400 Safes its first ETH, and the creator's life; plus the payers' first ETH
import json,subprocess,time,os
R=json.load(open('tr.json')); F='fund.json'; O=json.load(open(F)) if os.path.exists(F) else {}
def es(q):
    for _ in range(4):
        r=subprocess.run(['bash','-c','. /tmp/es.sh; es "'+q+'"'],capture_output=True,text=True).stdout; time.sleep(.3)
        try: return json.loads(r)['result']
        except Exception: pass
    return []
P={}
for a,v in R.items():
    P[v['c'][0]]='creator'
    for b,f,t,x,h in v['t']:
        if t==a and x>=10: P.setdefault(f,'payer')
for i,(p,k) in enumerate(P.items()):
    if p in O: continue
    r=es(f'module=account&action=txlist&address={p}&startblock=0&endblock=26740000&page=1&offset=60&sort=asc'); q=es(f'module=account&action=txlistinternal&address={p}&startblock=0&endblock=26740000&page=1&offset=20&sort=asc') if not any(x['to']==p and int(x['value']) for x in r) else []
    e=[x for x in r+q if x['to']==p and int(x['value'])]
    O[p]=dict(k=k,n=len(r),first=[[x['from'],int(x['blockNumber']),int(x['value'])/1e18,x['hash']] for x in e[:3]],to=sorted({x['to'] for x in r if x['from']==p})[:12])
    if i%40==0: json.dump(O,open(F,'w')); print(i,len(P),flush=True)
json.dump(O,open(F,'w')); print('END',flush=True)
