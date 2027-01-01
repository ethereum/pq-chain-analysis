# creators and every LINK payment of the 400 Safes
import json,subprocess,time,os
A=json.load(open('link400.json')); R=json.load(open('tr.json')) if os.path.exists('tr.json') else {}
def es(q):
    for _ in range(4):
        r=subprocess.run(['bash','-c','. /tmp/es.sh; es "'+q+'"'],capture_output=True,text=True).stdout; time.sleep(.4)
        try: return json.loads(r)['result']
        except Exception: pass
    return []
C={}
for i in range(0,len(A),5):
    if all(a in R and R[a].get('c') for a in A[i:i+5]): continue
    for x in es('module=contract&action=getcontractcreation&contractaddresses='+','.join(A[i:i+5])): R.setdefault(x['contractAddress'].lower(),{})['c']=[x['contractCreator'].lower(),int(x['blockNumber']),x['txHash'],x.get('contractFactory','')]
json.dump(R,open('tr.json','w')); print('creators',sum('c' in v for v in R.values()),flush=True)
for n,a in enumerate(A):
    if 't' in R.setdefault(a,{}): continue
    R[a]['t']=[[int(x['blockNumber']),x['from'].lower(),x['to'].lower(),int(x['value'])/1e18,x['hash']] for x in es(f'module=account&action=tokentx&contractaddress=0x514910771af9ca656af840dff83e8264ecf986ca&address={a}&startblock=0&endblock=26740000&page=1&offset=500&sort=asc')]
    if n%20==0: json.dump(R,open('tr.json','w')); print(n,flush=True)
json.dump(R,open('tr.json','w')); print('END')
