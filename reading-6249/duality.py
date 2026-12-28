import json,urllib.request
from eth_abi import encode
from eth_utils import keccak
def rpc(m,p):
    r=urllib.request.Request('http://127.0.0.1:8546/s4338',data=json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),headers={'content-type':'application/json'}); j=json.load(urllib.request.urlopen(r)); return j.get('result',j.get('error'))
B=hex(26731353); D='0xb7f6c893b98aa5eeedbfe0346cb8ce86a5e77d76'; V='0x7214b0db334472110ee6976781b94d556591c3b2'; k=lambda s:keccak(text=s)[:4]; R='0x'+'11'*20
import re
s=open('/tmp/s49/duality/contracts_DualityV4ZK.sol').read(); print(re.search(r'function withdrawParamsHashOf\([^{]*',s)[0]); print([l.strip() for l in s.split('\n') if re.search(r'knownRoot|currentRoot|roots\[|event .*Root',l)][:10])
g=lambda f,x=b'':rpc('eth_call',[{'to':D,'data':'0x'+(k(f)+x).hex()},B])
pid=int(g('poolIdHash()'),16); ts=int(rpc('eth_getBlockByNumber',[B,False])['timestamp'],16); amt=4*10**15
root=None
for f in('currentRoot()','lastRoot()','root()','getLastRoot()','latestRoot()'):
    r=g(f); 
    if isinstance(r,str) and len(r)==66: root=int(r,16); print(f,r)
E_=0
for l in s.split('\n'):
    if re.search(r'ASSET_(ETH|TOKEN) *=',l): print(l.strip())
json.dump({'pid':pid,'ts':ts,'root':root},open('/tmp/du.json','w'))
u=json.load(open('/tmp/du.json')); FR=0x73eda753299d7d483339d80809a1d80553bda402fffe5bfeffffffff00000001
p=[int(R,16),amt,0,1,int(D,16),pid,ts+3600]; ph=int(g('withdrawParamsHashOf(uint256,uint256,uint256,uint256,uint256,uint256,uint256)',encode(['uint256']*7,p)),16)
pub=[root,12345,p[0],amt,0,0,1,p[4],pid,p[6],ph]
d='0x'+(k('withdraw(uint256[16],uint256[11])')+encode(['uint256[16]','uint256[11]'],[[1]*16,pub])).hex()
for n,ov in(('verifier answers yes',{V:{'code':'0x600160005260206000f3'}}),('as deployed',{})):
    r=rpc('eth_call',[{'to':D,'from':'0x'+'99'*20,'data':d},B]+([ov] if ov else [])); print(n,r if isinstance(r,str) else r.get('message')); 
pub[3]=amt+1; pub[10]=int(g('withdrawParamsHashOf(uint256,uint256,uint256,uint256,uint256,uint256,uint256)',encode(['uint256']*7,[p[0],amt+1]+p[2:])),16)
d2='0x'+(k('withdraw(uint256[16],uint256[11])')+encode(['uint256[16]','uint256[11]'],[[1]*16,pub])).hex(); r=rpc('eth_call',[{'to':D,'from':'0x'+'99'*20,'data':d2},B,{V:{'code':'0x600160005260206000f3'}}]); print('one wei more',r if isinstance(r,str) else r.get('message'))
open('duality_check.txt','w').write(d)
