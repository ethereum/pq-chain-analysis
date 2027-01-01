# roles.py: for every row of stakers.md, was the payer ever an owner of the wallet? isOwner at the first and last deposit and at the block, and the wallet's own AddedOwner and RemovedOwner events
import re,json,glob,sys,os,urllib.request,time
from eth_abi import decode
sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/sg')
import es
from eth_utils import keccak
U='http://127.0.0.1:8546/s4338';BL=26738500
def call(t,d,b):
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':t,'data':d},hex(b)]}).encode(),{'content-type':'application/json'}),timeout=120));return r.get('result')
W={}
for f in glob.glob('/home/user/workspace/rmat/../r*/triage/*')+glob.glob('/home/user/workspace/rb3/findings/*'):
    m=re.match(r'.*-([0-9a-f]{8})-[a-z]',os.path.basename(f))
    if m and m[1] not in W:
        q=re.search(r'  address: "(0x[0-9a-f]{40})"',open(f).read(3000));W[m[1]]=q[1] if q else None
rows=[]
for l in open('/home/user/workspace/rmat/validator-withdrawals/stakers.md'):
    m=re.match(r'\| `([0-9a-f]{8})` \| `?([0-9a-f]{8}|the wallet)`? \| ([\d,]+) \| ([\d,]+) to ([\d,]+) \| ?(.*?) ?\|$',l.strip())
    if m and m[2]!='the wallet': rows.append([m[1],m[2],m[3],int(m[4].replace(',','')),int(m[5].replace(',','')),m[6]])
def logs(a,t): return [(int(z['blockNumber'],16),'0x'+(z['topics'][1] if len(z['topics'])>1 else z['data'])[-40:].lower()) for z in es.q(module='logs',action='getLogs',address=a,topic0=t,fromBlock=0,toBlock=BL,page=1,offset=1000)]
OW={}
def own(a,b):
    r=call(a,'0xa0e67e2b',b)
    try: return [x.lower() for x in decode(['address[]'],bytes.fromhex(r[2:]))[0]]
    except Exception: return None
ADD='0x'+keccak(text='AddedOwner(address)').hex();REM='0x'+keccak(text='RemovedOwner(address)').hex()
for w,p,eth,b0,b1,role in rows:
    a=W.get(w)
    if not a: print(w,'no address');continue
    if a not in OW: OW[a]=(own(a,BL) or [],logs(a,ADD),logs(a,REM))
    now,ad,rm=OW[a];o0=own(a,b0);o1=own(a,b1)
    H=lambda L:L is not None and any(x[2:10]==p for x in L)
    ev=[('+',b) for b,x in ad if x[2:10]==p]+[('-',b) for b,x in rm if x[2:10]==p]
    f,l,n=H(o0),H(o1),H(now)
    print(w,p,eth,'first',f if o0 is not None else 'no wallet','last',l if o1 is not None else 'no wallet','today',n,'events',sorted(ev,key=lambda z:z[1]),'| table:',role or '-',flush=True)
print('END')
