# ledger of the two owners' group with each trader, Monad and Ethereum, in ETH terms, in time order
from snd import *
from acc import L
import collections
G={'2081':'0x20811867707eb9f2c8a1b2bb8bae6ce3f9befbdd','c98b':'0xc98b5ef1ab3587e2c53013c822252578b9a056e2','429a':'0x429a56a319ef01ba4bfd97c45fb88312cab35962'}
T=('0x044808e4','0x713ab45c','0xeeaee01c','0x0fb06bdf','0xd1da09bd','0x7902bc5b','0x4f285bbc','0xe8385fb3','0x4c09dd7c','0x35cc2dea','0xc2f76b25')
R={'WETH':1,'ETH':1,'wstETH':1.245,'weETH':1.095,'stETH':1,'aEthWETH':1,'aEthwstETH':1.245,'aEthweETH':1.095,'spWETH':1,'spwstETH':1.245,'aMonwstETH':1.245,'variableDebtEthWETH':0}
E=json.load(open('led.json')) if os.path.exists('led.json') else None
if E is None:
  E=[]
  for c in(143,1):
    for n,a in G.items():
      for act in('tokentx','txlist','txlistinternal'):
        for x in L(c,a,act):
          f,t=x['from'].lower(),x['to'].lower();s=x.get('tokenSymbol','ETH') if act=='tokentx' else ('ETH' if c==1 else 'MON')
          if s not in R or x.get('isError')=='1': continue
          v=int(x['value'])/1e18
          if v<.5: continue
          o=t if f==a else f;w=None
          if o.startswith(T): w=o[:10]
          elif t==a and c==1 and f.startswith(('0xa586a732','0xcc40a491','0x556790e9')):
            q=words(x['hash']);m=re.search('20'+'0'*24+'([0-9a-f]{40})14'+a[2:],q);z='0x'+m[1] if m else None
            if not z: y=sender(x['hash'],a);z=y[1] if y[0]=='NTT' else '?'+f[:10]
            if z!=a: w=z[:10]
          if w: E.append((int(x['timeStamp']),c,n,'->' if f==a else '<-',w,s,round(v,2),x['hash']))
  json.dump(E,open('led.json','w'))
E=sorted({tuple(e) for e in E});B=collections.defaultdict(float)
for e in E:
  v=e[6]*R[e[5]];B[e[4]]+=v if e[3]=='->' else -v
  if e[1]==1 and e[6]>20: print(time.strftime('%y-%m-%d',time.gmtime(e[0])),*e[2:7],'| owners ahead by',round(B[e[4]]))
print({k:round(v) for k,v in B.items()},len(E))
