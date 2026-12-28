# does refund pay on the depositor's word alone? runs with a stored deposit, a depositor that signs, and real / test notaries
import json,urllib.request
from eth_abi import encode
from eth_account import Account
from eth_utils import keccak
def rpc(m,p):
    r=urllib.request.Request('http://127.0.0.1:8546/s4338',data=json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),headers={'content-type':'application/json'}); j=json.load(urllib.request.urlopen(r)); return j.get('result',j.get('error'))
B=hex(26731353); k=lambda s:keccak(text=s); DEP='0x'+'ab'*20; USDC='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'; h32=lambda n:'0x%064x'%n
TH=k("NotaryApproval(bytes32 snapshotHash,uint64 paymentId,uint8 action,bytes32 depositRef,uint256 amount,address recipient,uint64 epoch,uint64 deadline)")
ks=sorted([Account.from_key(keccak(text=f'test notary {i}')) for i in range(2)],key=lambda a:int(a.address,16))
for a in('0x7c6ac39304be1f3a2aa69ab6b5a9a97f5fb8d5b2','0xc3cab050d74f9bc21e078b3e20f2f1ff57916824'):
    g=lambda f:rpc('eth_call',[{'to':a,'data':'0x'+k(f)[:4].hex()},B])
    print(a,'typehash ok',g('NOTARY_APPROVAL_TYPEHASH()')=='0x'+TH.hex()); dom=bytes.fromhex(g('domainSeparator()')[2:]); ep=int(g('epoch()'),16)
    for slot in(3,2,4):
        s0=int.from_bytes(keccak(encode(['uint64','uint256'],[1,slot])),'big'); dep={hex(s0):h32(int(DEP,16)),h32(s0+1):h32(20_000_000)}; dep={h32(s0):h32(int(DEP,16)),h32(s0+1):h32(20_000_000)}
        r=rpc('eth_call',[{'to':a,'data':'0x'+(k('depositOf(uint64)')[:4]+encode(['uint64'],[1])).hex()},B,{a:{'stateDiff':dep}}])
        if isinstance(r,str) and DEP[2:] in r: break
    print(' deposits slot',slot,r[:140]); dl=1900000000; dl=int(rpc('eth_getBlockByNumber',[B,False])['timestamp'],16)+3600
    for act in range(1,5):
        sh=keccak(encode(['bytes32','bytes32','uint64','uint8','bytes32','uint256','address','uint64','uint64'],[TH,b'\1'*32,1,act,b'\2'*32,20_000_000,DEP,ep,dl])); dg=keccak(b'\x19\x01'+dom+sh)
        sg=[bytes(Account.unsafe_sign_hash(dg,x.key).signature) for x in ks]
        d='0x'+(k('refund(uint64,bytes32,bytes32,uint64,bytes,bytes[])')[:4]+encode(['uint64','bytes32','bytes32','uint64','bytes','bytes[]'],[1,b'\1'*32,b'\2'*32,dl,b'\1',sg])).hex()
        m={DEP:{'code':'0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'},USDC:{'stateDiff':{('0x'+keccak(encode(['address','uint256'],[a,9])).hex()):h32(20_000_000)}}}
        n0=int.from_bytes(keccak(b'\0'*32),'big'); real=rpc('eth_call',[{'to':a,'from':DEP,'data':d},B,{a:{'stateDiff':dep},**m}]); test=rpc('eth_call',[{'to':a,'from':DEP,'data':d},B,{a:{'stateDiff':{**dep,h32(n0):h32(int(ks[0].address,16)),h32(n0+1):h32(int(ks[1].address,16))}},**m}])
        if act==1: json.dump({'a':a,'d':d,'dep':dep,'usdc':m[USDC]['stateDiff'],'not':{h32(n0):h32(int(ks[0].address,16)),h32(n0+1):h32(int(ks[1].address,16))},'code':m[DEP]['code'],'DEP':DEP},open(f'refund_{a[2:10]}.json','w'))
        print('  action',act,'real:',real if isinstance(real,str) else real.get('data'),'test:',test if isinstance(test,str) else test.get('data'))
    # the check that passes, and the one refused
    json.dump({'data':0},open('/dev/null','w'))
