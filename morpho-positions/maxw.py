import sys,json;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/mo')
import urllib.request
from eth_abi import encode,decode
from eth_utils import keccak
U='http://127.0.0.1:8546/v';MO='0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb';S='0x7ee29373f075ee1d83b1b93b4fe94ae242df5178';X='0x'+'99'*20;B=hex(26738500);M='e7e9694b754c4d4f7e21faf7223f6fa71abaeb10296a4c43a54a7977149687d2'
def call(d,fr=S):
  r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'from':fr,'to':MO,'data':d},B]}).encode(),{'content-type':'application/json'}),timeout=60));return r.get('result'),r.get('error')
p=decode(['address','address','address','address','uint256'],bytes.fromhex(call('0x2c3c9157'+M)[0][2:]));print(p)
def w(a): return '0x'+(keccak(text='withdrawCollateral((address,address,address,address,uint256),uint256,address,address)')[:4]+encode(['(address,address,address,address,uint256)','uint256','address','address'],[p,a*10**18,S,X])).hex()
lo,hi=40302,80604
while hi-lo>1:
  m=(lo+hi)//2
  if call(w(m))[0] is not None: lo=m
  else: hi=m
print(lo,hi,call(w(lo)),str(call(w(hi)))[:250]);print(w(lo//100*100));print(call(w(lo//100*100)),call(w(lo//100*100),X)[1])
