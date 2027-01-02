# acc.py CHAIN ADDR [maxblock] [n]: an account's lists, retried
from ext import *
def L(c,a,act,end=99999999999):
  o=[];S=set();lo=0
  while 1:
    for i in range(9):
      r=es(c,module='account',action=act,address=a,sort='asc',startblock=lo,endblock=end)
      if isinstance(r,list) or (r and 'No trans' in str(r)): break
      time.sleep(1.5)
    else: raise RuntimeError(f'no list {c} {a} {act} {str(r)[:60]}')
    if not isinstance(r,list) or not r: break
    for x in r:
      k=(x['hash'],x['from'],x['to'],x['value'],x.get('contractAddress'),x.get('logIndex'),x.get('traceId'),x.get('tokenID'))
      if k not in S: S.add(k);o.append(x)
    hi=int(r[-1]['blockNumber'])
    if len(r)<1000 or hi==lo: break
    lo=hi
  return o
if __name__=='__main__':
  c,a=int(sys.argv[1]),sys.argv[2];e=int(sys.argv[3]) if len(sys.argv)>3 else 99999999999;n=int(sys.argv[4]) if len(sys.argv)>4 else 14
  for act in('txlist','txlistinternal','tokentx'):
    r=L(c,a,act,e);print(act,len(r))
    for x in r[-n:]:
      v=int(x['value'])/10**int(x.get('tokenDecimal') or 18)
      if v or act=='txlist': print('  ',time.strftime('%y-%m-%d %H:%M',time.gmtime(int(x['timeStamp']))),x['from'],x['to'],round(v,2),x.get('tokenSymbol','ETH')[:8],x['hash'][:14],x.get('functionName','')[:24])
