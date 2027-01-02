import re
src=open('/home/user/workspace/repo/.amp/in/orb-backup/m79/read.py').read();exec(src[:src.index("R={r['f']")])
b=26740000
def raw(m,p):
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'content-type':'application/json'}),timeout=60));return r.get('result') or r.get('error',{}).get('message','')[:90]
c=lambda fr,to,d:raw('eth_call',[{'from':fr,'to':to,'data':'0x'+d.hex()},hex(b)])
O='0xeb3107117fead7de89cd14d463d340a2e6917769';C='0xffffffaeff0b96ea8e4f94b2253f31abdd875847';T='0xb2f30a7c980f052f02563fb518dcc39e6bf38175';X='0x'+'11'*20
bs=lambda t:t.encode().ljust(32,b'\0')
for fr in(O,X):
    print(fr[:8],'conf',c(fr,C,s('configureChainlinkCrossChain(address,address)')+encode(['address','address'],[X,X])))
    print('   upg',c(fr,C,s('initOrUpgradeToken(bytes32,string,string,uint8,address)')+encode(['bytes32','string','string','uint8','address'],[bs('USDToken'),'sUSD','sUSD',18,C])))
for fr in(C,X): print('reg',fr[:8],c(fr,T,s('registerUnmanagedSystem(bytes32,address)')+encode(['bytes32','address'],[bs('ccipChainlinkTokenPool'),X])), c(fr,T,s('upgradeTo(address)')+encode(['address'],[C])))
u='0x98c6616f1cc0d3e938a16200830dd55663dd7dd3';old='0xeae89e53b8317cab04165f5323285252d5669b73'
r=raw('eth_createAccessList',[{'from':old,'to':u,'data':'0x'+(s('mint(address,uint256)')+encode(['address','uint256'],[X,10**6])).hex()},hex(b)])
print(r if isinstance(r,str) else [(x['address'],[k[:14] for k in x['storageKeys']]) for x in r['accessList']])
k='0x06b09f6008780771980bfe7d4bb821f5f1aa60a3'
for fn,t,v in(('setIssuerLimits(address,uint256,uint256)',['address','uint256','uint256'],[old,0,0]),('upgradeTo(address)',['address'],[X])): print(fn,c(k,u,s(fn)+encode(t,v)))
print('---');print(c(X,u,s('setIssuerLimits(address,uint256,uint256)')+encode(['address','uint256','uint256'],[old,0,0])), c(k,u,s('setIssuerLimits(address,uint256,uint256)')+encode(['address','uint256','uint256'],[X,10**12,0])))
m=multi([(O,s('getThreshold()')),(O,s('getOwners()'))],b);print(int(m[0][1].hex(),16),len(decode(['address[]'],m[1][1])[0]))
print(c(X,u,s('mintingMaxLimitOf(address)')+encode(['address'],[old])))
import sys
sys.path.insert(0,'.amp/in/orb-backup/sgb')
from ext import es
adr=['0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5','0x9a3ed7007809cfd666999e439076b4ce4120528d','0x44835bbba9d40deda9b64858095ecfb2693c9449','0x80226fc0ee2b096224eeac085bb9a8cba1146f7d','0x408428bca0e24a25ac8baac1b70f64af257717c3']
for a in adr:
    r=es(1,module='contract',action='getcontractcreation',contractaddresses=a);print(a[:10],r[0].get('contractCreator') if isinstance(r,list) else r)
# who deployed what: count deployments of the three deployers
q=open('/tmp/src_0x50d8302c').read()
r=re.search(r'_UTILS_MODULE = (0x[0-9a-fA-F]{40})',q)
if r:
    z=es(1,module='contract',action='getsourcecode',address=r[1])[0]['SourceCode'].replace('\\n','\n');i=z.find('function configureChainlinkCrossChain');
    for mm in re.finditer('function configureChainlinkCrossChain',z): print(z[mm.start():mm.start()+900]);print('==')
