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
H={'fartokenoft-f9fa60ef':('Polygon','https://polygon-bor-rpc.publicnode.com','0x1a53f62a8eeee5cea2aa822dd0c8b5ed1ff20159'),'flowmintburnoftadapter-c1b45896':('Flow','https://mainnet.evm.nodes.onflow.org','0xd296588850bee2770136464ffdddd78c32f2a07c'),'katoftupgradeable-8f051ca7':('Katana','https://rpc.katana.network','0x8f051ca72a3440d83b18e71c3e59676203ab8f91'),'myoft-911eb8e7':('cronosevm','https://evm.cronos.org','0xd5fc2b122b9c085cd196d94bf83f64972371b8aa'),'degenoft-fee29384':('degen','https://rpc.degen.tips','0x962311baf97e6e703f219ae251a181fb8cb9f258')}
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
