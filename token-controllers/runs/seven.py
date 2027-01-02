import sys,json;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/mo')
import urllib.request,time
from eth_abi import encode,decode
from eth_utils import keccak
U='http://127.0.0.1:8546/v4';B=hex(26740000);MC='0xca11bde05977b3631167028862be2a173976ca11'
def rpc(m,p):
  for i in range(5):
    try: return json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=90))
    except Exception as e: er=e;time.sleep(2)
  raise er
cd=lambda f,t=(),v=():keccak(text=f)[:4]+encode(t,v)
def mc(L):
  r=rpc('eth_call',[{'to':MC,'data':'0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(t,True,d) for t,d in L]]).hex()},B])['result'];return [x[1] if x[0] else b'' for x in decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0]]
A=lambda b:'0x'+b[12:32].hex() if len(b)>=32 else ''
def S(b):
  try: return decode(['string'],b)[0]
  except Exception: return b.rstrip(b'\0').decode('latin1')[:20] if b else ''
AS='0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
if __name__=='__main__':
  w=sys.argv[1]
  for c in sys.argv[2:]:
    n,s,o,p,g,dr,ts=mc([(c,cd('name()')),(c,cd('symbol()')),(c,cd('owner()')),(c,cd('pendingOwner()')),(c,cd('getRoleMemberCount(bytes32)',['bytes32'],[bytes(32)])),(c,cd('hasRole(bytes32,address)',['bytes32','address'],[bytes(32),w])),(c,cd('totalSupply()'))])
    ad=rpc('eth_getStorageAt',[c,AS,B])['result'];print(c,S(n),S(s),'owner',A(o)[:10],'OWNED' if A(o)==w else '','defAdmin' if dr and int.from_bytes(dr,'big') else '','admins',int.from_bytes(g,'big') if g else '-','supply',int.from_bytes(ts,'big') if ts else '-','proxyadmin','0x'+ad[26:36],flush=True)
