import json,collections,sys,time
sys.path.insert(0,'.')
from snd import words
R={'WETH':1,'ETH':1,'wstETH':1.245,'weETH':1.095,'stETH':1,'aEthWETH':1,'aEthwstETH':1.245,'aEthweETH':1.095,'spWETH':1,'spwstETH':1.245,'aMonwstETH':1.245,'variableDebtEthWETH':0};OWN={'2081':'20811867707eb9f2c8a1b2bb8bae6ce3f9befbdd','c98b':'c98b5ef1ab3587e2c53013c822252578b9a056e2','429a':'429a56a319ef01ba4bfd97c45fb88312cab35962'}
E=[]
for e in sorted({tuple(e) for e in json.load(open('led.json'))}):
  e=list(e)
  if e[4].startswith('?0xa586') and e[3]=='<-':
    t=words(e[7]);w=[t[8+i:72+i] for i in range(0,len(t)-8,64)];ad=[x[24:] for x in w if x[:24]=='0'*24 and int(x,16)>2**130];j=next((i for i,x in enumerate(ad) if x==OWN[e[2]] and i+1<len(ad) and i+2<len(ad) and ad[i+2].startswith('7f39c581')),None)
    if j is not None: s=ad[j+1];e[4]='OWNER' if s in OWN.values() else '0x'+s[:8]
  E.append(e)
S=json.load(open('selfs.json'));B=collections.defaultdict(float);out=collections.Counter();low={}
for e in E:
  v=e[6]*R[e[5]];w=e[4];key=e[7]+'0x'+OWN[e[2]]
  if e[3]=='->': B[w]+=v;continue
  if w=='OWNER': S[key]=['six',0,v,'','',['CCIP','SELF']];continue
  if w.startswith('?'): out[w]+=v;continue
  if B[w]-v>=-1:
    if e[1]==1: S[key]=['six',0,v,'','',['return','SELF']]
  else: out[w]+=v-max(B[w],0)
  B[w]=max(B[w]-v,0)
json.dump(S,open('selfs6.json','w'));print('beyond what the owners had sent, ETH:',{k:round(v) for k,v in out.items()})
