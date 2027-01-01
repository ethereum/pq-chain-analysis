# who sent LINK to the accounts that fill the 400 Safes, hop by hop
import json,subprocess,time,os,collections
R=json.load(open('tr.json')); F='hop.json'; T=json.load(open(F)) if os.path.exists(F) else {}
def es(q):
    for _ in range(4):
        r=subprocess.run(['bash','-c','. /tmp/es.sh; es "'+q+'"'],capture_output=True,text=True).stdout; time.sleep(.3)
        try: return json.loads(r)['result']
        except Exception: pass
    return []
L={f for a,v in R.items() for b,f,t,x,h in v['t'] if t==a and x>=10}
for hop in range(1,7):
    N=set()
    for i,p in enumerate(sorted(L)):
        if p not in T:
            r=es(f'module=account&action=tokentx&contractaddress=0x514910771af9ca656af840dff83e8264ecf986ca&address={p}&startblock=0&endblock=26740000&page=1&offset=1000&sort=asc')
            T[p]=dict(n=len(r),out=len({x['to'] for x in r if x['from']==p}),inn=collections.defaultdict(float))
            for x in r:
                if x['to']==p: T[p]['inn'][x['from']]+=int(x['value'])/1e18
        if i%50==0: json.dump(T,open(F,'w')); print(hop,i,len(L),flush=True)
        q=T[p]
        if q['n']<300 and q['out']<40: N|={f for f,x in q['inn'].items() if x>=100}
    json.dump(T,open(F,'w')); L=N-set(T)
    print('hop',hop,'next',len(L),flush=True)
    if not L or len(L)>900: break
print('END',flush=True)
