# one line per payment of private money that went owner -> own smart account -> Safe, with what the account did in between
import sys;sys.path.insert(0,'/tmp/w14/sf')
from whose import *
import datetime
OA=json.load(open('/tmp/w14/fl/ownacc.json'));sy={v[0].lower():k for k,v in json.load(open('/tmp/w14/sf/prices.json')).items()}
def rows(a):
    R=[]
    learn(sorted({t['contractAddress'].lower() for t in tx('tokentx',a)}))
    for t in tx('tokentx',a):
        if usd(t)>=5000: R.append((int(t['blockNumber']),int(t['timeStamp']),t['from'].lower(),t['to'].lower(),t['tokenSymbol'],int(t['value'])/10**int(t['tokenDecimal'] or 18),usd(t),t['hash']))
    for act in('txlist','txlistinternal'):
        for t in tx(act,a):
            v=int(t['value'])/1e18
            if v*EU>=5000 and t.get('isError')!='1': R.append((int(t['blockNumber']),int(t['timeStamp']),t['from'].lower(),(t['to'] or '').lower(),'ETH',v,v*EU,t['hash']))
    return sorted(R)
for k,o in OA.items():
    s,a=k.split()
    if s[2:10] not in sys.argv[1:]: continue
    A=rows(a);O=rows(o);print('=====',s[2:10],'acct',a,'owner',o)
    first={}
    for t in tx('txlist',o)+tx('txlistinternal',o):
        if t['to'] and t['to'].lower()==o and int(t['value'])>0: first.setdefault(t['from'].lower(),int(t['blockNumber']))
    last=max([int(t['blockNumber']) for t in tx('txlist',s) if t.get('methodId')=='0x6a761202']+[0])
    for r in A:
        tag='IN ' if r[3]==a else 'OUT'
        w=r[2] if tag=='IN ' else r[3]
        print('A',r[0],datetime.datetime.utcfromtimestamp(r[1]).strftime('%y-%m-%d'),tag,('OWNER' if w==o else 'SAFE' if w==s else w[:10]+('c' if code(w) else 'k%d'%nonce(w))),r[4][:10],f'{r[5]:,.4f}',f'${r[6]/1e3:,.0f}k')
    pays=[r for r in A if r[2]==o]
    for r in O:
        if r[3]==o and r[2] not in(a,s) and int(r[2],16) and code(r[2])==0 and any(p[1]-604800<=r[1]<=p[1] for p in pays):
            print('O',r[0],'from',r[2],'k%d'%nonce(r[2]),r[4][:10],f'{r[5]:,.4f}',f'${r[6]/1e3:,.0f}k','first ETH to owner',first.get(r[2]),'safe last run',last)
    sys.stdout.flush()
print('DONE')
