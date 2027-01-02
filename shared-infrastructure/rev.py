src=open('.amp/in/orb-backup/m79/read.py').read();exec(src[:src.index("R={r['f']")])
M='0x'+keccak(text='MINTER_ROLE').hex().replace('0x','');b=26740000
def call(fr,to,data):
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps(dict(jsonrpc='2.0',id=1,method='eth_call',params=[{'from':fr,'to':to,'data':'0x'+data.hex()},hex(b)])).encode(),{'content-type':'application/json'}),timeout=60))
    return 'ok' if 'result' in r else str(r['error'].get('message'))[:40]
import subprocess
def topic(t,p): return p
SB='0x21c4541b'
# full solv role from logs
sys.path.insert(0,'.amp/in/orb-backup/sgb')
from ext import es
def full(t,pre):
    RG='0x'+keccak(text='RoleGranted(bytes32,address,address)').hex().replace('0x','')
    for l in es(1,module='logs',action='getLogs',address=t,fromBlock=0,toBlock=b,topic0=RG,page=1,offset=1000):
        if l['topics'][1].startswith(pre): return l['topics'][1]
T=[('WMTX','0xdbb5cf12408a3ac17d668037ce289f9ea75439d7','0xf4e55757cae99b8be73f345b7353c34f2c5dc161',M,'0x229a1956929489870a31b01854a80ef9b0fd27c9'),
('SolvBTC','0x7a56e1c57c7475ccf742a1832b028f0456652f97','0xfd4b809ad88db6ca9dbb295a4b9d23bb0093f497',SB,'0xdf4cd86259bee33bf74e94c8207e9cd44cfd2e94'),
('xSolvBTC','0xd9d920aa40f578ab794426f5c90f6c731d159def','0xfd4b809ad88db6ca9dbb295a4b9d23bb0093f497',SB,'0x779a9dc99636053de16f7c357376935cef4afff7'),
('SolvTRADING','0x325dc9ebcec31940c658acaca45f8293418d811e','0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d',SB,'0xba0e1c1f702d7ec44a555759517bdbe9f7c824c3'),
('SolvBERA','0xe7c253ead50976caf7b0c2cbca569146a7741b50','0x0c2bc4d2698820e12e6ebe863e7b9e2650cd5b7d',SB,'0x7b6e9ea71a78ce23c7abc0f421d2d71b8b4340ac'),
('USDM','0x59d9356e565ab3a36dd77763fc0d87feaf85508c','0x313d5b7efdcd84e8a52d425282b03860e9354d74',M,'0x4109f7e577596432458f8d4dc2e78637428d5614'),
('PST','0x22ae3d9a738471f405169af055d31c687087d4c7','0x8c245711032b426945d04df60c28df04d30c15eb',M,'0xfd34e1866092f2d422ae77acd242a88bacb123a8'),
('STABLE','0x60b9c41d99fe3eb64ecc1344bad31d87f1bced6d','0x08d71c2f24f77c2e46574c999bf24e4e3f0a3d54',M,'0x06f9817a91595e1b595f789fb91529e8651da9b8'),
('USDFI','0xa7a0b3fe94121e366d774d60d075f6386f750884','0x08d71c2f24f77c2e46574c999bf24e4e3f0a3d54',M,'0x44622f4604353e4815a4212d5a3dd137a1c7ff14'),
('SKYA','0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9','0x68789e65b2439d51481f24e8c35f5d68e898cb56',M,'0x1b89cb4e324af944383d70074527c6751caed01b')]
for n,t,ad_,r,m in T:
    if r==SB: r=full(t,SB)
    d=bytes.fromhex(r[2:])+encode(['address'],[m])
    print(n,ad_[:10],'revoke',call(ad_,t,s('revokeRole(bytes32,address)')+d),'grant',call(ad_,t,s('grantRole(bytes32,address)')+bytes.fromhex(r[2:])+encode(['address'],['0x'+'11'*20])),'stranger',call('0x'+'22'*20,t,s('revokeRole(bytes32,address)')+d))
t='0x153a381d1207862ca003f68600462faa66a828a7';o=ad(multi([(t,s('owner()'))],b)[0]);p='0xd4c6184dec4e10395ab84b9e7a7ab46d0d57329e'
print('ANIMA',o,call(o,t,s('removeMinter(address)')+encode(['address'],[p])),call(o,t,s('addMinter(address)')+encode(['address'],['0x'+'11'*20])),call('0x'+'22'*20,t,s('removeMinter(address)')+encode(['address'],[p])))
u='0x98c6616f1cc0d3e938a16200830dd55663dd7dd3';dd='0xf60f689ec22fc2d485b3c734efe58538ccc28766';k='0x06b09f6008780771980bfe7d4bb821f5f1aa60a3'
for rn in('MINTER_ROLE','TOKEN_OPERATOR_ROLE'):
    x=keccak(text=rn);q='0xeae89e53';m=multi([(dd,s('getRoleAdmin(bytes32)')+x),(dd,s('hasRole(bytes32,address)')+bytes(32)+encode(['address'],[k]))],b)
    print('USD+',rn,[o[1].hex()[-10:] for o in m],call(k,dd,s('grantRole(bytes32,address)')+x+encode(['address'],['0x'+'11'*20])))
