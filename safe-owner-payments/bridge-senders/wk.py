# wk.py OWNER CHAIN UNIXTIME [days] : what came into OWNER on CHAIN in the week before
from ext import *
def wk(a,c,t,days=7):
  a=a.lower();b0=es(c,module='block',action='getblocknobytime',timestamp=t-days*86400,closest='before');b1=es(c,module='block',action='getblocknobytime',timestamp=t,closest='before')
  out=[]
  for act in('txlist','txlistinternal','tokentx'):
    r=es(c,module='account',action=act,address=a,startblock=b0,endblock=b1,sort='desc')
    if not isinstance(r,list): print('  ',act,str(r)[:100],b0,b1);continue
    for x in r:
      if x.get('isError')=='1':continue
      v=int(x['value'])/10**int(x.get('tokenDecimal') or 18)
      if v>0: out.append((int(x['timeStamp']),'IN ' if x['to'].lower()==a else 'OUT',x.get('tokenSymbol','NATIVE')[:10],round(v,3),x['from'] if x['to'].lower()==a else x['to'],x['hash'][:12]))
  return sorted(out)
if __name__=='__main__':
  for o in wk(sys.argv[1],sys.argv[2],int(sys.argv[3]),int(sys.argv[4]) if len(sys.argv)>4 else 7)[-45:]: print(time.strftime('%y-%m-%d %H:%M',time.gmtime(o[0])),*o[1:])
