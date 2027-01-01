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
H={'4b948d64':('0G','https://evmrpc.0g.ai','0x4b948d64de1f71fcd12fb586f4c776421a35b3ee'),'1b0f6590':('Somnia','https://somnia-rpc.publicnode.com','0xc3d4e9ac47d7f37bb07c2f8355bb4940dea3bbc3'),'7ff7fa94':('Vana','https://rpc.vana.org','0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0'),'0d37af9d':('Base','https://base-rpc.publicnode.com','0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2'),'bf59dbc1':('Base','https://base-rpc.publicnode.com','0x88c4c42ed68584ff02f5a00d5d3d985108a3961c'),'d3e53499':('Ink','https://rpc-gel.inkonchain.com','0xfc9ac8d85b400686b195d06cba0004758a99e3e0'),'7fa16ced':('peaq','https://peaq-rpc.publicnode.com','0x7fa16ced60019ade15edd0cdb03d689d557b6d1e'),'84eaac1b':('Camp','https://rpc-mainnet.campnetwork.xyz','0x40368666eff4add443cef30bbad2eacae5f2cbe8')}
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
