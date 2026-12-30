import subprocess,json,time,urllib.request,os,sys
from eth_account import Account
from eth_utils import keccak
from eth_abi import encode,decode
CORE='0x98f3c9e6e3face36baad05fe09d375ef1464288b'
w=lambda x:int(x).to_bytes(32,'big')
class Fork:
    def __init__(s,block,port=8600):
        s.p=subprocess.Popen(['anvil','--fork-url','http://127.0.0.1:8546/s4338','--fork-block-number',str(block),'--port',str(port),'--auto-impersonate','--no-rate-limit','--retries','8','--timeout','60000','--silent','--gas-price','0','--base-fee','0'],stdout=subprocess.DEVNULL,stderr=open('/tmp/anvil.err','w')); s.u=f'http://127.0.0.1:{port}'
        for _ in range(60):
            try: s.rpc('eth_blockNumber',[]); return
            except Exception: time.sleep(1)
        raise SystemExit(open('/tmp/anvil.err').read()[-400:])
    def rpc(s,m,p):
        r=json.load(urllib.request.urlopen(urllib.request.Request(s.u,json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'content-type':'application/json'}),timeout=300)); 
        return r['result'] if 'result' in r else {'err':r['error']}
    def tx(s,frm,to,data,value=0,gas=8000000):
        s.rpc('anvil_setBalance',[frm,hex(10**20)]); h=s.rpc('eth_sendTransaction',[{'from':frm,'to':to,'data':data,'value':hex(value),'gas':hex(gas),'gasPrice':'0x0'}])
        if isinstance(h,dict): return h
        for _ in range(600):
            r=s.rpc('eth_getTransactionReceipt',[h])
            if r: break
            time.sleep(.5)
        r['ok']=r['status']=='0x1'
        if not r['ok']: r['why']=s.rpc('eth_call',[{'from':frm,'to':to,'data':data,'value':hex(value)},'latest'])
        return r
    def call(s,to,data,frm='0x'+'11'*20): return s.rpc('eth_call',[{'from':frm,'to':to,'data':data},'latest'])
    def sc(s,to,sig,args=(),frm='0x'+'11'*20): return s.call(to,cd(sig,args),frm)
    def store(s,a,slot,v): return s.rpc('anvil_setStorageAt',[a,'0x'+w(slot).hex() if isinstance(slot,int) else slot,'0x'+(w(v) if isinstance(v,int) else v).hex()])
    @classmethod
    def at(c,port):
        s=c.__new__(c); s.u=f'http://127.0.0.1:{port}'; s.p=None; return s
    def close(s): s.p.terminate(); s.p.wait()
def split(sig):
    i=sig.index('('); d=0; o=[]; c=''
    for ch in sig[i+1:-1]:
        if ch==',' and d==0: o.append(c); c=''; continue
        d+=(ch=='(')-(ch==')'); c+=ch
    return o+[c] if c else o
def cd(sig,args=()): return '0x'+(keccak(text=sig)[:4]+encode(split(sig),list(args))).hex()
G=[Account.from_key(keccak(b'test guardian %d'%i)) for i in range(13)]
def guards(f,n=13):
    ix=int(f.sc(CORE,'getCurrentGuardianSetIndex()'),16); arr=int.from_bytes(keccak(keccak(w(ix)+w(2))),'big')
    for i in range(n): f.store(CORE,arr+i,int(G[i].address,16))
    return ix
def vaa(body,ix,n=13):
    h=keccak(keccak(body)); s=b''
    for i in range(n):
        z=Account.unsafe_sign_hash(h,G[i].key); s+=bytes([i])+w(z.r)+w(z.s)+bytes([z.v-27])
    return b'\1'+ix.to_bytes(4,'big')+bytes([n])+s+body
def body(v): return v[6+66*v[5]:]
