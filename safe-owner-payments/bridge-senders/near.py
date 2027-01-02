# near.py ADDR LO HI [min]: every move of value of ADDR between two Ethereum blocks
from acc import *
a=sys.argv[1].lower();lo,hi=int(sys.argv[2]),int(sys.argv[3]);mn=float(sys.argv[4]) if len(sys.argv)>4 else 1
for act in('txlist','txlistinternal','tokentx'):
  for i in range(6):
    r=es(1,module='account',action=act,address=a,sort='asc',startblock=lo,endblock=hi)
    if isinstance(r,list): break
    if r and 'No trans' in str(r): r=[];break
    time.sleep(1.5)
  print(act,len(r) if isinstance(r,list) else r)
  for x in (r if isinstance(r,list) else [])[:45]:
    v=int(x['value'])/10**int(x.get('tokenDecimal') or 18)
    if v>=mn or (act=='txlist' and x['from']==a): print('  ',x['blockNumber'],time.strftime('%m-%d %H:%M',time.gmtime(int(x['timeStamp']))),'IN ' if x['to'].lower()==a else 'OUT',(x['from'] if x['to'].lower()==a else x['to']),x.get('tokenSymbol','ETH')[:10],round(v,2),x['hash'][:12],x.get('functionName','')[:30])
