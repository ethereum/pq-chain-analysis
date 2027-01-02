# flow.py CHAIN ADDR TFROM TTO: value in and out of ADDR by counterpart and token
from acc import *
import collections
c=int(sys.argv[1]);a=sys.argv[2].lower();lo,hi=int(sys.argv[3]),int(sys.argv[4])
I=collections.Counter();N=collections.Counter()
for act in('txlist','txlistinternal','tokentx'):
  r=L(c,a,act);n=0
  for x in r:
    t=int(x['timeStamp'])
    if not lo<=t<=hi or x.get('isError')=='1': continue
    v=int(x['value'])/10**int(x.get('tokenDecimal') or 18);d='IN ' if x['to'].lower()==a else 'OUT';k=(x.get('tokenSymbol','NATIVE')[:10],d,(x['from'] if d=='IN ' else x['to'])[:12]);I[k]+=v;N[k]+=1;n+=1
  print(act,len(r),n,r and time.strftime('%y-%m-%d',time.gmtime(int(r[0]['timeStamp']))),r and time.strftime('%y-%m-%d',time.gmtime(int(r[-1]['timeStamp']))))
for k in sorted(I,key=lambda k:(k[0],k[1],-I[k])):
  if I[k]>(float(sys.argv[5]) if len(sys.argv)>5 else 10): print('  ',*k,round(I[k],1),N[k])
