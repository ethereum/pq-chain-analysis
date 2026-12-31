# every Safe with validators: one read-only call per Safe orders an exit and a merge with the owners' approvals
import sys,json,re,os,time
sys.path.insert(0,'../dpow'); sys.path.insert(0,'.')
from lib import *
from eth_abi import encode,decode
from eth_utils import keccak
import urllib.request
U='http://127.0.0.1:8546/s4338'; B=hex(26738500)
def rpc(m,p):
    for t in range(6):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'content-type':'application/json'}),timeout=90))
        except Exception as e: time.sleep(2)
WR='0x00000961ef480eb55e80d19ad83579a64c007002'; CR='0x0000bbddc7ce488642fb579f8b00f3a590007251'; SYS='0x'+'f'*39+'e'; Z='0x'+'0'*40
TG=re.search(r'TG = hex"([0-9a-f]{96})"',open('../dval/Move.t.sol').read())[1]; SX=json.load(open('../dval/safes.json')); PK=dict(l.split() for l in open('../dval/pk.txt')); H=json.load(open('fx/out/SysH.sol/SysH.json'))['deployedBytecode']['object']
T46='2bf916f8 51b4096d c0614578 d19d8ee0 8306300f 749141f0 220866b1 ab4c505e 0621728d 488fb837 27f0e8be 9e475717'.split()
k=lambda b:keccak(b); s4=lambda t:k(t.encode())[:4]; TT='(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,'
def slot(o,h): return '0x'+k(h+k(encode(['address','uint256'],[o,8]))).hex().replace('0x','')
one='0x'+'0'*63+'1'; res={}
for a,x in sorted(SX.items(),key=lambda z:-z[1]['eth']):
    if x['h'] not in('0xb89c1b3b','0xd7d408eb','0xaea7d425','0x4e381985') or a not in PK or a[2:10] in T46 and '-all' not in sys.argv: continue
    t=x['t']; ow=[o for o,c in zip(x['ow'],x['kinds']) if c in(0,23)]
    if len(ow)<t: print('NEST',a,x['eth'],t,'of',len(x['ow'])); continue
    n=rpc('eth_call',[{'to':a,'data':'0x'+s4('nonce()').hex()},B]).get('result'); n=int(n,16)
    d=[bytes.fromhex(PK[a]+'0'*16),bytes.fromhex(PK[a]+TG)]; to=[WR,CR]; hs=[]
    ds=rpc('eth_call',[{'to':a,'data':'0x'+s4('domainSeparator()').hex()},B])['result']; TH=k(b'SafeTx(address to,uint256 value,bytes data,uint8 operation,uint256 safeTxGas,uint256 baseGas,uint256 gasPrice,address gasToken,address refundReceiver,uint256 nonce)')
    for i in(0,1): hs.append(k(b'\x19\x01'+bytes.fromhex(ds[2:])+k(encode(['bytes32','address','uint256','bytes32','uint8','uint256','uint256','uint256','address','address','uint256'],[TH,to[i],1,k(d[i]),0,0,0,0,Z,Z,n+i]))))
    out=[]
    for m in(t-1,t):
        us=sorted(ow[:t],key=lambda o:int(o,16)); ap=us[:m]; sg=b''.join(bytes(12)+bytes.fromhex(o[2:])+bytes(32)+b'\1' for o in us)
        ex=[s4('execTransaction'+TT+'bytes)')+encode(['address','uint256','bytes','uint8','uint256','uint256','uint256','address','address','bytes'],[to[i],1,d[i],0,0,0,0,Z,Z,sg]) for i in(0,1)]
        data='0x'+(s4('run(address[],bytes[],address[])')+encode(['address[]','bytes[]','address[]'],[[a,a],ex,to])).hex(); ov={SYS:{'code':H},a:{'stateDiff':{slot(o,h):one for o in ap for h in hs}}}
        if x.get('low'): ov[a]['balance']='0x10'
        q=rpc('eth_call',[{'from':Z,'to':SYS,'data':data,'gas':hex(20000000)},B,ov])
        if 'result' not in q: out.append(('err',str(q)[:120])); continue
        ok,got,ret=decode(['bool[]','bytes[]','bytes[]'],bytes.fromhex(q['result'][2:])); A=bytes.fromhex(a[2:]); out.append((ok[0],got[0]==A+d[0],ok[1],got[1]==A+d[1],ret[0][-40:] if not ok[0] else b''))
    g=out[1][:4]==(True,True,True,True) and out[0][0] is False and out[0][2] is False; print('OK' if g else 'NO',a,x['eth'],'ETH |',t,'of',len(x['ow']),'| one key short refused',out[0][0] is False,'| exit and merge passed on',out[1][1:4:2] if len(out[1])>3 else out[1],'' if g else out,flush=True)
