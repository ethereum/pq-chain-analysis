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
H={'bitwayoft-3a63de35-dvn-mint': ('bsc', 'https://bsc-dataseed.binance.org', '0x76d77531258b4dddfa4087e97a6c89bc0f0f1e50'), 'wolf-044fe338-dvn-mint': ('arbitrum', 'https://arb1.arbitrum.io/rpc', '0x0829b87d4f8b4c347a0643248d3017d7bc7fa0b0'), 'fxrpoft-ce6170ea-dvn-mint': ('flare', 'https://flare-api.flare.network/ext/C/rpc', '0xd70659a6396285bf7214d7ea9673184e7c72e07e'), 'vatreniethereumoft-4cda244c-dvn-mint': ('polygon', 'https://polygon-bor-rpc.publicnode.com', '0xe6df5184caaa77907969e4c90db1c92cc79b2990'), 'wfraxtokenoftupgradeable-04acaf8d-dvn-mint': ('fraxtal', 'https://rpc.frax.com', '0xd86fbbd0c8715d2c1f40e451e5c3514e65e7576a'), 'bridgedgensyntokenmintburnoftadapter-44a39b6b-dvn-mint': ('gensyn', 'https://gensyn-mainnet.g.alchemy.com/public', '0x5b90bcb2630ada13836fb6ebfc9e7c8b4b2cf509'), 'bridgedfp-d34a99bc-dvn-mint': ('base', 'https://mainnet.base.org', '0xab152db8aac047b6757ffcf495ffe88d7712690a'), 'peaqoft-1eef2089-dvn-mint': ('peaq', 'https://peaq.api.onfinality.io/public', '0xe4103e80c967f58591a1d7ca443ed7e392fed862'), 'oadapter-ffc10029-dvn-mint': ('arbitrum', 'https://arb1.arbitrum.io/rpc', '0xffc1002994b1e9a744036d0abdaefe8356b7cf4e'), 'oftimplementation-bdf43eca-dvn-mint': ('sei', 'https://evm-rpc.sei-apis.com', '0xbdf43ecadc5cef51b7d1772f722e40596bc1788b'), 'goatoft-5d7909f9-dvn-mint': ('goat', 'https://rpc.ankr.com/goat_mainnet', '0x5d7909f951436d4e6974d841316057df3a622962'), 'oft-06ea695b-dvn-mint': ('hemi', 'https://hemi.drpc.org', '0xdefa4a253a0ec96a2e6d74a409b3b348924bf390')}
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
