# burns that are not bridge sends: no OFTSent in the same transaction. All burn logs (up to 1000) for the tokens given
import sys,collections;sys.path.insert(0,'../sgb')
from ext import *
U='http://127.0.0.1:8546/v4'
def rpc(m,p): return web(U,{'jsonrpc':'2.0','id':1,'method':m,'params':p}).get('result')
A={**json.load(open('../c7379/addr.json')),**json.load(open('addr.json'))}
T='0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef';S='0x85496b760a4b7f8d66384b9df21b381f5d1b1e79f229a47aaf4c232edc2fe59a'
for w,a in A.items():
  if sys.argv[1:] and not any(q in w for q in sys.argv[1:]): continue
  t=rpc('eth_call',[{'to':a,'data':'0xfc0c546a'},hex(26740000)]);t='0x'+t[-40:] if t and len(t)==66 else a
  def logs(**k):
    for i in range(6):
      r=es(1,module='logs',action='getLogs',page=1,offset=1000,toBlock=26740000,**k)
      if isinstance(r,list): return r
      if 'No rec' in str(r): return []
      time.sleep(1.5)
    return None
  B=[];lo=0
  for _ in range(12):
    r=logs(address=t,topic0=T,topic2='0x'+'0'*64,topic0_2_opr='and',fromBlock=lo)
    if r is None: B.append(None);break
    B+=r
    if len(r)<1000: break
    lo=int(r[-1]['blockNumber'],16)
  O=set();lo=0
  for _ in range(12):
    r=logs(address=a,topic0=S,fromBlock=lo)
    if r is None: print('OFT fail');break
    O|={x['transactionHash'] for x in r}
    if len(r)<1000: break
    lo=int(r[-1]['blockNumber'],16)
  N={}
  for x in B:
    if x and x['transactionHash'] not in O: N[x['transactionHash']]=(int(x['data'],16),x['topics'][1][-40:][:8],int(x['blockNumber'],16))
  F=collections.Counter()
  for h in list(N)[-40:]:
    q=rpc('eth_getTransactionByHash',[h]);F[(q['to'] and q['to'][:10],q['input'][:10],h[:12])]+=1
  G=collections.Counter((k[0],k[1]) for k in F);print('##',w[:22],'token',t[:10],'burns',len(B),'sends',len(O),'other burns',len(N),G.most_common(8),[k[2] for k in F][-3:],flush=True)
