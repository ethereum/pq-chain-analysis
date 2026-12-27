import sys,re; sys.path.insert(0,'../dlow'); import pyrevm,json
from role import rpc
from eth_abi import encode,decode; from eth_utils import keccak; from eth_account import Account
N=26690000; T0=int(rpc('eth_getBlockByNumber',[hex(N),False])['timestamp'],16); A='0xc03858631a160fa1baf6054d4ad734e386952d0e'; VR='0xa8d87c629c153f30619ff7bfec1cbb8be897b755'; X='0x'+'11'*20; NEW='0x'+'99'*20
S=lambda s:keccak(text=s)[:4]
class V:
    def __init__(s): s.e=pyrevm.EVM(fork_url='http://127.0.0.1:8546/s4338',fork_block=hex(N)); s.n=N; s.t=T0; s.env()
    def env(s,d=0): s.n+=d; s.t+=12*d; s.e.set_block_env(pyrevm.BlockEnv(number=s.n,timestamp=s.t,basefee=0,gas_limit=60000000))
    def call(s,d,to=A,fr=X):
        try:return 'ok',bytes(s.e.message_call(caller=fr,to=to,calldata=d,gas=9000000)).hex()
        except Exception as x:return 'REVERT',re.sub(r'(?:00){8,}','..',str(x))[-150:]
op=lambda i,data,dl,sg:bytes.fromhex('47f5be0f')+encode(['uint8','bytes','uint256','bytes'],[i,data,dl,sg])
if __name__=='__main__':
    for i in range(12):
        v=V(); v.e.insert_account_info(VR,pyrevm.AccountInfo(code=bytes.fromhex('600160005260206000f3'))); v.e.insert_account_info(NEW,pyrevm.AccountInfo(code=b'\x00'))
        r=v.call(op(i,encode(['address'],[NEW]),N+1000,b'\x11'*325)); st={k:hex(v.e.storage(A,k)) for k in range(14)}
        ch={k:x for k,x in st.items() if k in(1,2,3,4,5,7,9,10,12,13) and x!='0x0' and not(k==3 and x.endswith('b755'))}
        print(i,r,ch)
        if r[0]=='ok' and ch: print('   install now',v.call(bytes.fromhex('d754b087')));  v.env(8000*3); print('   after 3 days',v.call(bytes.fromhex('d754b087')),v.call(S('verifier()'))[1][-40:])
