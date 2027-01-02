import json,urllib.request,time
from eth_abi import encode,decode
from eth_utils import keccak
A=json.load(open('addr.json'));X='0x00000000000000000000000000000000c7379001'
def cd(s,*v):
    i=s.index('(');t=[];d=0;c=''
    for ch in s[i+1:-1]:
        if ch==',' and d==0: t.append(c);c='';continue
        d+=(ch=='(')-(ch==')');c+=ch
    if c: t.append(c)
    return '0x'+(keccak(text=s)[:4]+encode(t,list(v))).hex()
def rpc(u,m,p):
    for i in range(3):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(u,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json','user-agent':'Mozilla/5.0'}),timeout=20))
        except Exception as e: er=str(e);time.sleep(1)
    return {'error':er}
H={'13a95a22': ('bsc', 'https://bsc-rpc.publicnode.com', '0x0844aa2628441d955cd032e2a839d5b9ab227acc'), '4c4d8fc4': ('bsc', 'https://bsc-rpc.publicnode.com', '0x4c4d8fc4f42670d491ca5e6bcee8a62a9ea585c6'), '52c66b5e': ('monad', 'https://rpc.monad.xyz', '0x7b2cba10e42e33c0a91b3216f0529eacc88392a2'), '821128f0': ('bsc', 'https://bsc-rpc.publicnode.com', '0xc5f5f1b8cfc64edebf623e9b92afda5866e628d6'), '901a0209': ('blast', 'https://blast-rpc.publicnode.com', '0x082f716bece8cc6174e8bc82f65adaf1d8f122f0'), 'bb1e1399': ('joc', 'https://rpc-1.japanopenchain.org:8545', '0xbb1e1399eee1f577f1b4359224155f5db39ca084'), 'f0187b76': ('polygon', 'https://polygon-bor-rpc.publicnode.com', '0x35a7bd2953d4a51dec307100dcd169b67dc2bf5b'), 'fd3ed5b7': ('fraxtal', 'https://rpc.frax.com', '0x4e7d4ab846dc0e7e81a79e93bfd5d1e28255dfa5')}
M=json.load(open('lzm.json'))
if __name__=='__main__':
    for w,(n,u,h) in H.items():
        b=rpc(u,'eth_blockNumber',[]).get('result')
        if not b:
            for k,v in M.items():
                if k==n.lower():
                    for q in v.get('rpcs') or []:
                        b=rpc(q['url'],'eth_blockNumber',[]).get('result')
                        if b: u=q['url'];break
        if not b: print(w,n,'no node');continue
        c=lambda to,d,fr=None:rpc(u,'eth_call',[dict(to=to,data=d,**({'from':fr} if fr else {})),b])
        ad=lambda r:'0x'+r['result'][-40:] if r.get('result') and len(r['result'])>=66 else None
        ep=ad(c(h,cd('endpoint()')));t=ad(c(h,cd('token()')));nat=t=='0x'+'0'*40
        bal=int(rpc(u,'eth_getBalance',[h,b])['result'],16) if nat else int(c(t,cd('balanceOf(address)',h))['result'],16)
        sd=int(c(h,cd('sharedDecimals()'))['result'],16);dec=18 if nat else int(c(t,cd('decimals()'))['result'],16);pb=c(h,cd('peers(uint32)',30101)).get('result');cap=bal//10**(dec-sd)
        def rel(x,fr=ep,snd=A[w]): return c(h,cd('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)',(30101,bytes.fromhex(snd[2:].rjust(64,'0')),10**6),b'\1'*32,bytes.fromhex(X[2:].rjust(64,'0'))+x.to_bytes(8,'big'),X,b''),fr)
        s=lambda r:'PAID' if 'result' in r else 'refused: '+str(r.get('error'))[:110]
        print(w,n,'block',int(b,16),'contract',h,'token','native' if nat else t,'locked',bal/10**dec,'peer back',pb and pb[-40:]==A[w][2:],'| all it locks:',s(rel(cap)),'| one unit more:',s(rel(cap+1)),'| another sender:',s(rel(cap,snd=X)),'| not the endpoint:',s(rel(cap,fr=X)),flush=True)
