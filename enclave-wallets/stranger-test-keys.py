import json,re,subprocess,os,urllib.request
W=open('/tmp/w7/all89.txt').read().split(); DATA=open('/tmp/w7/open.hex').read().strip()[2:].replace('6b2b3a1f','6b49d200')
D=os.path.dirname(os.path.abspath(__file__)); B=26726400
if not os.path.exists(D+'/dig.json'):
    s='pragma solidity ^0.8.20; interface VM{function createSelectFork(string calldata,uint256) external returns(uint256);}\ncontract T{VM vm=VM(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D);function test_h() public{vm.createSelectFork("http://127.0.0.1:8546/v",%d);bool k;bytes memory d=hex"%s";'%(B,DATA)
    s+=''.join('(k,)=address(bytes20(hex"%s")).call(d);'%a[2:] for a in W)+'}}'
    open(D+'/test/T.t.sol','w').write(s)
    o=subprocess.run(['forge','test','--root',D,'-vvvv'],capture_output=True,text=True).stdout
    open('/tmp/w8/forge.log','w').write(o)
    dig={}; cur=None
    for l in o.split('\n'):
        m=re.search(r'\] (0x[0-9a-fA-F]{40})::(?:execute|865cc004)',l)
        if m and m.group(1).lower() in W: cur=m.group(1).lower()
        m=re.search(r'PRECOMPILES::ecrecover\((0x[0-9a-f]{64})',l)
        if m and cur: dig.setdefault(cur,m.group(1))
    print(len(dig)); json.dump(dig,open(D+'/dig.json','w'))
dig=json.load(open(D+'/dig.json'))
from eth_keys import keys
c=keys.PrivateKey(b'\x11'*32); e=keys.PrivateKey(b'\x22'*32)
def rpc(m,p):
    r=urllib.request.Request('http://127.0.0.1:8546/v',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}); return json.load(urllib.request.urlopen(r,timeout=60))
w32=lambda a:'0x'+a[2:].lower().rjust(64,'0'); sg=lambda k,h:(lambda s:s.r.to_bytes(32,'big')+s.s.to_bytes(32,'big')+bytes([27+s.v]))(k.sign_msg_hash(bytes.fromhex(h[2:]))).hex()
import collections; C=collections.Counter()
old=[DATA[i:i+130] for i in [m.start()+64 for m in re.finditer('0'*62+'41',DATA)]]; assert len(old)==2
for a in W:
    if a not in dig: C['no digest']+=1; continue
    ov={a:{'stateDiff':{w32('0x0'):w32(e.public_key.to_checksum_address()),w32('0x3'):w32(c.public_key.to_checksum_address())}}}
    good=DATA.replace(old[0],sg(c,dig[a])).replace(old[1],sg(e,dig[a])); bad=DATA.replace(old[0],sg(c,dig[a])).replace(old[1],sg(c,dig[a]))
    f=lambda d,o:(lambda x:'ok' if 'result' in x else 'REV '+str(x['error'].get('data'))[:10])(rpc('eth_call',[{'to':a,'data':'0x'+d,'from':'0x'+'7'*38+'13'},hex(B)]+([o] if o else [])))
    r=(f(good,ov),f(bad,ov),f(good,None)); C[r]+=1
print('stranger with (client+test enclave key, client key twice, real keys kept):',dict(C))
