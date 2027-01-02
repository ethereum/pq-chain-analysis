# lighter.py ACCOUNT_INDEX L1: deposits, transfers and withdrawals of a Lighter account
from ext import *
B='https://mainnet.zklighter.elliot.ai/api/v1/'
def pages(p,k):
  o=[];c=''
  for _ in range(40):
    r=web(B+p+(f'&cursor={c}' if c else ''));x=r.get(k) or [];o+=x;c=r.get('cursor')
    if not x or not c: break
    time.sleep(.4)
  if 'err' in r: print('  ERR',p[:20],r)
  return o
T=lambda t:time.strftime('%y-%m-%d %H:%M',time.gmtime(int(t)/1000))
i,a=sys.argv[1],sys.argv[2].lower()
E=[(x['timestamp'],'deposit',x['asset_id'],x['amount'],x.get('l1_tx_hash','')[:14]) for x in pages(f'deposit/history?account_index={i}&l1_address={a}&filter=all','deposits')]
for x in pages(f'transfer/history?account_index={i}','transfers'):
  f,t=x['from_l1_address'].lower(),x['to_l1_address'].lower();E.append((x['timestamp'],x['type'],x['asset_id'],x['amount'],('from '+(f if f!=a else 'SELF') if t==a else 'to '+t)))
E+=[(x['timestamp'],'WITHDRAW',x.get('asset_id'),x['amount'],x.get('type','')) for x in pages(f'withdraw/history?account_index={i}&filter=all','withdraws')]
print('##',i,a,len(E))
for e in sorted(E): print('  ',T(e[0]),*e[1:])
