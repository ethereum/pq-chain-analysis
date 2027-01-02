# A transaction that 0x5c2affd4 signed on Monad: recomputes the signed hash and recovers the signer. Run: uv run --with eth-keys,eth_utils,rlp,pycryptodome python3 recover.py
import json,urllib.request
from eth_keys import keys
from eth_utils import keccak
import rlp
def R(m,p): return json.load(urllib.request.urlopen(urllib.request.Request('https://rpc.monad.xyz',json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'content-type':'application/json','user-agent':'Mozilla/5.0'}),timeout=20))['result']
t=R('eth_getTransactionByHash',['0xde46129eb6b5248651130094703d77b784e9df8fbfcd91db84bc0105c38ff23f'])
i=lambda x:int(x,16);b=lambda x:bytes.fromhex(x[2:]);h2=lambda x:x.hex().replace('0x','')
assert t['type']=='0x2'
al=[[b(a['address']),[b(k) for k in a['storageKeys']]] for a in t.get('accessList') or []]
L=[143,i(t['nonce']),i(t['maxPriorityFeePerGas']),i(t['maxFeePerGas']),i(t['gas']),b(t['to']),i(t['value']),b(t['input']),al];h=keccak(b'\2'+rlp.encode(L));v=i(t.get('yParity') or t['v'])
assert '0x'+h2(keccak(b'\2'+rlp.encode(L+[v,i(t['r']),i(t['s'])])))==t['hash']
print('transaction',t['hash'],'block',i(t['blockNumber']),'nonce',i(t['nonce']));print('signed hash 0x'+h2(h));print('signer',keys.Signature(vrs=(v,i(t['r']),i(t['s']))).recover_public_key_from_msg_hash(h).to_address())
print('0x'+h2(h)+f'{v+27:064x}'+t['r'][2:].rjust(64,'0')+t['s'][2:].rjust(64,'0'))
