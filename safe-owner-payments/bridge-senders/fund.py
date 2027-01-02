# fund.py: for each flagged wallet, every payer behind its owner-side payments, and whether that payer is tied to the owner side
from acc import *
import who as WW;from who import *
import json,collections
sys.argv=sys.argv
OWN=json.load(open('/tmp/w14/pay/c_own.json'))
IDS=sys.argv[1:]
for l in open('share2.out'):
  q=l.rstrip('\n').split('\t')
  if len(q)<8 or not any(i in q[0] for i in IDS): continue
  import ast;fr=ast.literal_eval(q[7]);sid=q[0];P=None
  import glob;t=open(glob.glob(f'/tmp/hcx/*/{sid}.md')[0]).read();sa=re.search(r'address: .?(0x[0-9a-f]{40})',t)[1]
  ow=OWN.get(sa) or re.findall(r'(0x[0-9a-f]{40})',re.search(r'getOwners.*?\n  is: (.*?)\n',t,re.S)[1]);ow=[o.lower() for o in ow]
  print('##',sid,sa,'owners',[o[:10] for o in ow],'paid',q[4],'passed',q[5])
  for p,v in fr:
    p=p.lower()
    if v<5000: continue
    f=web('http://127.0.0.1:8546/v4',{'jsonrpc':'2.0','id':1,'method':'eth_getCode','params':[p,'latest']}).get('result') or ''
    o2=web('http://127.0.0.1:8546/v4',{'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':p,'data':'0xa0e67e2b'},'latest']}).get('result') or ''
    sown=[w for w in re.findall(r'0{24}([0-9a-f]{40})',o2[2:])] if len(o2)>130 else []
    tie=[]
    if len(f)<60:
      E=L(1,p,'txlist')
      for x in E:
        for o in ow:
          if x['from']==p and x['to']==o and int(x['value'])>0: tie.append(('ETH to owner',o[:8],x['blockNumber'],round(int(x['value'])/1e18,3)))
          if x['from']==o and x['to']==p: tie.append(('ETH from owner',o[:8],x['blockNumber'],round(int(x['value'])/1e18,3)))
    print('   ',p,v,'code',(len(f)-2)//2,'sown by owner' if any('0x'+s in ow for s in sown) else ('Safe of '+str([s[:8] for s in sown[:4]]) if sown else ''),tie[:3],len(tie),flush=True)
