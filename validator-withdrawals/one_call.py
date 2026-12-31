# one read-only call per wallet: its owners' approvals order an exit or a merge, against the real system contracts
import json,re,time,urllib.request,sys
from eth_abi import encode,decode
from Crypto.Hash import keccak as KK
k=lambda b:KK.new(digest_bits=256,data=b).digest(); s4=lambda t:k(t.encode())[:4]
U_='http://127.0.0.1:8546/s4338'
def rp(m,p):
    for t in range(6):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(U_,json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'content-type':'application/json'}),timeout=90))
        except Exception: time.sleep(2)
WR='0x00000961ef480eb55e80d19ad83579a64c007002'; CR='0x0000bbddc7ce488642fb579f8b00f3a590007251'; SYS='0x'+'f'*39+'e'; Z='0x'+'0'*40; ONE='0x'+'0'*63+'1'
TG=re.search(r'TG = hex"([0-9a-f]{96})"',open('Move.t.sol').read())[1]
# empties the queue, makes the call that follows two words of input, and returns what the queue passes on
HC='0x60006000600060006000602035 5af150 60403603 6040 6000 37 60006000 60403603 6000 6000 600035 5af1 6032 57 60006000fd 5b 60006000600060006000602035 5af150 3d 6000 6000 3e 3d 6000 f3'.replace(' ','')
m2=lambda a,b,s: k(encode(['address','uint256'],[b,0])[:32]+k(encode(['uint256','uint256'],[a,s])))   # mapping(uint=>mapping(address=>..))
ma=lambda a,s: '0x'+k(encode(['address','uint256'],[a,s])).hex()
TH=k(b'SafeTx(address to,uint256 value,bytes data,uint8 operation,uint256 safeTxGas,uint256 baseGas,uint256 gasPrice,address gasToken,address refundReceiver,uint256 nonce)')
def safe(a,B,to,d,us,m):
    n=int(rp('eth_call',[{'to':a,'data':'0x'+s4('nonce()').hex()},B])['result'],16); ds=bytes.fromhex(rp('eth_call',[{'to':a,'data':'0x'+s4('domainSeparator()').hex()},B])['result'][2:])
    h=k(b'\x19\x01'+ds+k(encode(['bytes32','address','uint256','bytes32','uint8','uint256','uint256','uint256','address','address','uint256'],[TH,to,1,k(d),0,0,0,0,Z,Z,n]))); us=sorted(us,key=lambda o:int(o,16))
    sg=b''.join(bytes(12)+bytes.fromhex(o[2:])+bytes(32)+b'\1' for o in us); ex=s4('execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)')+encode(['address','uint256','bytes','uint8','uint256','uint256','uint256','address','address','bytes'],[to,1,d,0,0,0,0,Z,Z,sg])
    return ex,{'stateDiff':{'0x'+k(h+k(encode(['address','uint256'],[o,8]))).hex():ONE for o in us[:m]}}
def msw(a,B,to,d,us,m):
    n=int(rp('eth_call',[{'to':a,'data':'0x'+s4('transactionCount()').hex()},B])['result'],16)
    return s4('submitTransaction(address,uint256,bytes)')+encode(['address','uint256','bytes'],[to,1,d]),{'stateDiff':{ma(SYS,2):ONE,**{'0x'+k(encode(['address'],[o])+k(encode(['uint256','uint256'],[n,1]))).hex():ONE for o in us[:m]}}}
def ask(kind,a,B,which,pk,us,m,low=False):
    to=WR if which=='exit' else CR; d=bytes.fromhex(pk+('0'*16 if which=='exit' else TG)); ex,ov=kind(a,B,to,d,us,m)
    if low: ov['balance']='0x10'
    data='0x'+(encode(['address','address'],[a,to])+ex).hex(); O={SYS:{'code':HC},a:ov}; q=rp('eth_call',[{'to':SYS,'data':data},B,O]); return data,O,q.get('result'),(a[2:]+d.hex()).lower(),q
