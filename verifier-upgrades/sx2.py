from sx import *
data=encode(['address'],[NEW]); dl=N+1000
K=[Account.from_key(keccak(text=f'pq-standin-council-{i}')) for i in range(7)]; base=int.from_bytes(keccak((6).to_bytes(32,'big')),'big')
def setup(standin=True):
    v=V(); real=[hex(v.e.storage(A,base+i)) for i in range(7)]
    if standin:
        for i,k in enumerate(K):
            v.e.insert_account_storage(A,base+i,int(k.address,16))
            v.e.insert_account_storage(A,int.from_bytes(keccak(encode(['address','uint256'],[k.address,7])),'big'),1)
    v.e.insert_account_info(NEW,pyrevm.AccountInfo(code=bytes.fromhex('600160005260206000f3'))); return v,real
v,real=setup(); print('council in slot 6 array:',real[:2]); v.e.insert_account_info(VR,pyrevm.AccountInfo(code=bytes.fromhex('3660006000373660006000fd'.replace('3660006000fd','366000fd'))))
try: v.e.message_call(caller=X,to=A,calldata=op(4,data,dl,b'\x11'*325),gas=9000000); print('?')
except Exception as x: s=str(x); 
o=re.search(r'0x([0-9a-f]+)',s)[1]; print(len(o)//2,o[:8]); W=[o[8+i:72+i] for i in range(0,len(o)-8,64)]
for i,w in enumerate(W[:8]): print(i,w)
dig=bytes.fromhex(next(w for w in W[:4] if int(w,16)>2**200))
def sg(ks,h): return b''.join(bytes(k.unsafe_sign_hash(h).signature) for k in ks)
for nm,h in (('raw',dig),('eip191',keccak(b'\x19Ethereum Signed Message:\n32'+dig))):
    for order in (K,sorted(K,key=lambda k:int(k.address,16))):
        v,_=setup(); r=v.call(op(4,data,dl,sg(order[:5],h))); print(nm,r)
        if r[0]=='ok': best=(order,h)
order,h=best
v,_=setup(); print('four sign:',v.call(op(4,data,dl,sg(order[:4],h))))
v,_=setup(False); print('five sign, real council:',v.call(op(4,data,dl,sg(order[:5],h))))
v,_=setup(); print('five sign:',v.call(op(4,data,dl,sg(order[:5],h)))); v.env(21599); print(' install a block early',v.call(bytes.fromhex('d754b087'))); v.env(1); print(' install at 21,600 blocks',v.call(bytes.fromhex('d754b087')),'verifier',v.call(S('verifier()'))[1][-40:])
