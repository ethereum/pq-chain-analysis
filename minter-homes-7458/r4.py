import json,hashlib,base64,urllib.request
from home10 import rpc,cd as CD
from eth_abi import encode,decode
from eth_utils import keccak
X='0x00000000000000000000000000000000c7379001'
def call(u,to,d,fr,b,val=0,ov=None):
    r=rpc(u,'eth_call',[{'to':to,'data':d,'from':fr,'value':hex(val)},b]+([ov] if ov else []));return r.get('result'),str(r.get('error'))[:200]
def ok(r): return 'PASSES' if r[0] is not None else 'refused '+r[1]
# EDU, BNB Chain
u='https://bsc-dataseed.binance.org';h='0x67fb304001ad03c282266b965b51e97aa54a2fab';E='0xf8173a39c56a554837c4c7f104153a005d284d11';b=rpc(u,'eth_blockNumber',[])['result']
t='0xbdeae1ca48894a1759a8374d63925f21f2ee2639';bal=int(call(u,t,CD('balanceOf(address)',h),X,b)[0],16);sd=int(call(u,h,CD('sharedDecimals()'),X,b)[0],16);cap=bal//10**(18-sd);path=bytes.fromhex(E[2:]+h[2:])
ep='0x'+call(u,h,CD('lzEndpoint()'),X,b)[0][-40:]
def rel(x,p=path,fr=h,f='nonblockingLzReceive(uint16,bytes,uint64,bytes)'): return call(u,h,CD(f,101,p,10**6,b'\0'+bytes.fromhex(X[2:].rjust(64,'0'))+x.to_bytes(8,'big')),fr,b)
print('EDU bsc block',int(b,16),'locked',bal/1e18,'sd',sd,'endpoint',ep,'trusted',call(u,h,CD('trustedRemoteLookup(uint16)',101),X,b)[0][130:210])
print(' all it locks:',ok(rel(cap)),'| one more:',ok(rel(cap+1))[:80],'| from the endpoint, real sender:',ok(rel(cap,fr=ep,f='lzReceive(uint16,bytes,uint64,bytes)')),'| other sender:',ok(rel(cap,p=bytes.fromhex(X[2:]+h[2:]),fr=ep,f='lzReceive(uint16,bytes,uint64,bytes)'))[:110],'| not the endpoint:',ok(rel(cap,fr=X,f='lzReceive(uint16,bytes,uint64,bytes)'))[:90])
# CTC, Creditcoin
u='https://mainnet3.creditcoin.network';h='0x6bd1fbf1e8147c444b4cb121914b02124f4dad4f';G='0xe334fe70a1049a9759d72676ce745ff7da7a04cb';T='0x2b42ac605a98978ea5d6874a145532deeaaa16e2';t='0x1f40d7292cfbe5ed4c66afc60c72f7b1012673df';b=rpc(u,'eth_blockNumber',[])['result'];bal=int(call(u,t,CD('balanceOf(address)',h),X,b)[0],16);cap=bal//10**10
def pay(x,fr=T,s=G):
    pl=bytes.fromhex('994e5454')+b'\x08'+x.to_bytes(8,'big')+bytes.fromhex('8dbb837418719a478674c3398d6716971b604dd5'.rjust(64,'0'))+bytes.fromhex(X[2:].rjust(64,'0'))+(59).to_bytes(2,'big')
    return call(u,h,CD('attestationReceived(uint16,bytes32,(bytes32,bytes32,bytes))',2,bytes.fromhex(s[2:].rjust(64,'0')),(b'\7'*32,bytes.fromhex(X[2:].rjust(64,'0')),pl)),fr,b)
print('CTC creditcoin block',int(b,16),'locked',bal/1e18,'| all it locks:',ok(pay(cap)),'| one more:',ok(pay(cap+1))[:110],'| other sender:',ok(pay(cap,s=X))[:110],'| not the transceiver:',ok(pay(cap,fr=X))[:110])
# sends home from Ethereum
U='http://127.0.0.1:8546/c7458';B=hex(26740000)
def slot(tok,am):
    for base in list(range(12))+[0x52c63247e1f47db19d5ce0460030c497f067ca4cebf71ba98eeadabe20bace00]+list(range(12,300)):
        k='0x'+keccak(encode(['address','uint256'],[X,base])).hex();r=rpc(U,'eth_call',[{'to':tok,'data':CD('balanceOf(address)',X)},B,{tok:{'stateDiff':{k:'0x'+f'{am:064x}'}}}]).get('result')
        if r and r!='0x' and int(r,16)==am: return k,base
am=2475269188155570000000000//10**10*10**10;k,_=slot(E,am)
ov={E:{'stateDiff':{k:'0x'+f'{am:064x}'}},X:{'balance':hex(10**21)}};ap=b'\0\1'+(200000).to_bytes(32,'big')
q=call(U,E,CD('estimateSendFee(uint16,bytes32,uint256,bool,bytes)',102,bytes.fromhex(X[2:].rjust(64,'0')),am,False,ap),X,B,0,ov);fee=int(q[0][2:66],16) if q[0] else 0;print('EDU quote',fee/1e18,q[1][:100])
print('EDU send home, the whole supply:',ok(call(U,E,CD('sendFrom(address,uint16,bytes32,uint256,(address,address,bytes))',X,102,bytes.fromhex(X[2:].rjust(64,'0')),am,(X,'0x'+'0'*40,ap)),X,B,fee,ov)))
C='0x8dbb837418719a478674c3398d6716971b604dd5';am=1001325*10**18;k,bs=slot(C,am);al=None
for s2 in range(0,300):
    z='0x'+keccak(encode(['address','bytes32'],[G,keccak(encode(['address','uint256'],[X,s2]))])).hex();r=rpc(U,'eth_call',[{'to':C,'data':CD('allowance(address,address)',X,G)},B,{C:{'stateDiff':{z:'0x'+f'{am:064x}'}}}]).get('result')
    if r and int(r,16)==am: al=z;break
ov={C:{'stateDiff':{k:'0x'+f'{am:064x}',al:'0x'+f'{am:064x}'}},X:{'balance':hex(10**21)}}
q=call(U,G,CD('quoteDeliveryPrice(uint16,bytes)',59,b'\1\0\1\1'),X,B,0,ov);q2=call(U,G,CD('quoteDeliveryPrice(uint16,bytes)',59,b''),X,B,0,ov)
fee=decode(['uint256[]','uint256'],bytes.fromhex((q[0] or q2[0])[2:]))[1] if (q[0] or q2[0]) else 10**17
print('CTC quote',fee/1e18,q[1][:60]);
for ins,nm in ((b'\1\0\1\1','skip relayer'),(b'\0','default')):
    print('CTC transfer home',nm,ok(call(U,G,CD('transfer(uint256,uint16,bytes32,bytes32,bool,bytes)',am,59,bytes.fromhex(X[2:].rjust(64,'0')),bytes.fromhex(X[2:].rjust(64,'0')),False,ins),X,B,fee,ov)))
