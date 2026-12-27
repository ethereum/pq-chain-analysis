# Wormhole's core: 13 stand-in guardians upgrade it by a signed message; does every consumer's verifier then answer by the new code?
import sys,re; sys.path.insert(0,'../dlow'); import pyrevm
from role import rpc
from eth_abi import encode,decode; from eth_utils import keccak; from eth_account import Account
N=26717900; T0=int(rpc('eth_getBlockByNumber',[hex(N),False])['timestamp'],16); W='0x98f3c9e6e3face36baad05fe09d375ef1464288b'; X='0x'+'11'*20; NEW='0x'+'99'*20
S=lambda s:keccak(text=s)[:4]; u=lambda n:n.to_bytes(32,'big')
K=[Account.from_key(keccak(text=f'pq-standin-guardian-{i}')) for i in range(19)]
def vm(nonce,payload,signers,gs=8,chain=1,emitter=4):
    body=(0).to_bytes(4,'big')+nonce.to_bytes(4,'big')+chain.to_bytes(2,'big')+u(emitter)+nonce.to_bytes(8,'big')+b'\x20'+payload; h=keccak(keccak(body)); o=b''
    for i in signers: g=K[i].unsafe_sign_hash(h); o+=bytes([i])+g.r.to_bytes(32,'big')+g.s.to_bytes(32,'big')+bytes([g.v-27])
    return b'\1'+gs.to_bytes(4,'big')+bytes([len(signers)])+o+body
class V:
    def __init__(s,standin=True):
        s.e=pyrevm.EVM(fork_url='http://127.0.0.1:8546/s4338',fork_block=hex(N)); s.e.set_block_env(pyrevm.BlockEnv(number=N,timestamp=T0,basefee=0,gas_limit=60000000))
        if standin:
            base=int.from_bytes(keccak(keccak(u(8)+u(2))),'big')
            assert s.e.storage(W,int.from_bytes(keccak(u(8)+u(2)),'big'))==19
            for i,k in enumerate(K): s.e.insert_account_storage(W,base+i,int(k.address,16))
    def call(s,d,to=W):
        try:return 'ok',bytes(s.e.message_call(caller=X,to=to,calldata=d,gas=9000000)).hex()
        except Exception as x:return 'REVERT',re.sub(r'(?:00){8,}','..',str(x))[-170:]
# new code: answers initialize() with nothing, and anything else with 32 bytes: 0x...c0de
RT=bytes.fromhex('60003560e01c638129fc1c14601a5761c0de60005260206000f35b00')
UP=u(int.from_bytes(b'Core','big'))+b'\1'+(2).to_bytes(2,'big')+u(int(NEW,16))
f=lambda m:S('submitContractUpgrade(bytes)')+encode(['bytes'],[m]); p=lambda m:S('parseAndVerifyVM(bytes)')+encode(['bytes'],[m])
if __name__=='__main__':
    for n,m,st in (('12 of 19 sign',vm(1,UP,range(12)),True),('13 sign, real guardian set',vm(1,UP,range(13)),False),('13 sign',vm(1,UP,range(13)),True)):
        v=V(st); v.e.insert_account_info(NEW,pyrevm.AccountInfo(code=RT)); test=vm(2,b'hello',range(13))
        a=v.call(p(test)); print(n,'| before:',a[0],a[1][:64] if a[0]=='ok' else a[1],'| upgrade:',v.call(f(m)),'| after:',v.call(p(test))[1][:80])
