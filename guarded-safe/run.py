import sys; import json,urllib.request
import os; U=os.environ['ETH_RPC_URL']
import pyrevm
from eth_abi import encode,decode
from eth_utils import keccak
N=26588000
def rpc(m,p):
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=60)); return r.get('result') or r.get('error')
T0=int(rpc('eth_getBlockByNumber',[hex(N),False])['timestamp'],16)
S=lambda x:keccak(text=x)[:4]; O='0x5885b93aabed8fa8bc56e2ab6cc38127ec77e834'; NEW='0x397a5f7f3dbd538f23de225b51f532c34448da9b'; X='0x'+'11'*20
def go(snap,safe,tl):
    evm=pyrevm.EVM(fork_url=U,fork_block=hex(N)); st={'t':T0,'n':N}
    def env(d=0): st['t']+=d; st['n']+=d//12; evm.set_block_env(pyrevm.BlockEnv(number=st['n'],timestamp=st['t'],basefee=0,gas_limit=60000000))
    env()
    for a in(O,X): evm.set_balance(a,10**19)
    def call(fr,to,data,static=False):
        try: return 'ok',bytes(evm.message_call(caller=fr,to=to,calldata=data,gas=5000000,is_static=static)).hex()
        except Exception as e: return 'REVERT',str(e)[:260]
    zk=lambda:call(X,snap,S('zkVerifier()'),True)[1][-40:]
    d=S('setZkVerifier(address)')+encode(['address'],[NEW]); print('##',snap,'verifier',zk())
    sig=bytes(12)+bytes.fromhex(O[2:])+bytes(32)+b'\x01'
    ex=S('execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)')+encode(['address','uint256','bytes','uint8','uint256','uint256','uint256','address','address','bytes'],[snap,0,d,0,0,0,0,'0x'+'00'*20,'0x'+'00'*20,sig])
    print(' owner execTransaction:',call(O,safe,ex),zk())
    q=bytes.fromhex('3153823c')+encode(['address','uint256','bytes','uint8'],[snap,0,d,0]); print(' stranger schedules:',call(X,tl,q)); r=call(O,tl,q); print(' owner schedules:',r); id_=bytes.fromhex(r[1][:64])
    print(' readyAt',int(call(X,tl,S('readyAt(bytes32)')+id_,True)[1],16)-T0,'nonce',call(X,tl,S('nextNonce()'),True)[1][-4:])
    e=bytes.fromhex('00773040')+encode(['uint256','address','uint256','bytes','uint8'],[0,snap,0,d,0])
    env(1209600-12); print(' execute early:',call(O,tl,e)); env(24); print(' execute after 14 days:',call(O,tl,e),zk())
    sel=lambda a,s:None
for a in(('0x19cff74072f59a22a83d48846025bc25a17e00d0','0x5af00ddde5366b15c5c235b48a16180d48a67d67','0x32b6f885ade10e1ba5072f9997604619f4574d64'),('0xb496f02cf099f966ed12baa76a2a89f7e00919c6','0x610753236320258090264ad835549d6059eb5102','0x616b848dcb6cd8a06f824f4ec2707754483cc5a7')): go(*a)
