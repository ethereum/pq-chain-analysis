import json,sys,collections,time
sys.path.insert(0,'.')
from acc import L
OW={'2081':'0x20811867707eb9f2c8a1b2bb8bae6ce3f9befbdd','c98b':'0xc98b5ef1ab3587e2c53013c822252578b9a056e2'};S=json.load(open('selfs6.json'));E=[e for e in json.load(open('led.json')) if e[4]=='?0x556790e']
M=[]
for n,a in OW.items():
  for act in('tokentx','txlist'):
    for x in L(143,a,act):
      if x['from'].lower()==a and x['to'].lower().startswith('0xfea937f7') and int(x['value']): M.append([int(x['timeStamp']),n,int(x['value'])/1e18,x.get('tokenSymbol','MON'),x['hash']])
  print(n,len(M))
hit=0;tot=0
for e in sorted({tuple(e) for e in E}):
  m=next((m for m in M if m[1]==e[2] and m[3]=='WETH' and abs(m[2]-e[6])<.02*e[6]/1+.02 and -3600<e[0]-m[0]<5*86400),None);tot+=e[6]
  if m: hit+=e[6];M.remove(m);S[e[7]+OW[e[2]]]=['six',0,e[6],'','',['NTT','SELF']]
  else: print('no match',time.strftime('%y-%m-%d',time.gmtime(e[0])),e[2],e[5],e[6])
print('matched',round(hit),'of',round(tot));json.dump(S,open('selfs6.json','w'))
