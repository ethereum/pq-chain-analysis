import os; os.environ['FP']='8613'
from pqr import *
X='0xae7ab96520de3a18e5e111b5eaab095312d7fe84'; TH='0x'+'c7'*20; bc2=json.load(open('pq/out/P1271.sol/P1271.json'))['bytecode']['object']; S=f.rpc('evm_snapshot',[])
try:
    W=dep(bc2+pk(0).hex()); W2='0x'+'e4'*20; f.rpc('anvil_setCode',[W2,'0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3']); al=lambda o:int(f.sc(X,'allowance(address,address)',(o,TH)),16)
    p=lambda o,k=K1:why(f.tx(TH,X,cd('permit(address,address,uint256,uint256,uint8,bytes32,bytes32)',(o,TH,10**18,2**40,27,w(5),w(6))),gas=3000000))
    print('wallet that needs a hash-based signature: permit',p(W)[:110],al(W)); print('wallet that approved the hash beforehand: permit',p(W2)[:110],al(W2)); print('approve by the first wallet',why(f.tx(W,X,cd('approve(address,uint256)',(TH,10**18)))),al(W)); print('invented signature for an account without code',p('0x'+'e5'*20)[:110])
finally: print('back',f.rpc('evm_revert',[S]))
