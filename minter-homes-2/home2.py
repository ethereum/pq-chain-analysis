import json,sys
from home import rpc,cd,X
A=json.load(open('addr.json'));P=json.load(open('peers.json'));M=json.load(open('lzm.json'));ST='0x9999999999999999999999999999999999999999'
RP={}
for k,v in M.items():
    for d in v.get('deployments') or []:
        if str(d.get('version'))=='2' and d.get('eid'): RP[int(d['eid'])]=(k,[r['url'] for r in v.get('rpcs') or [] if r.get('url')])
H=[('2da17faf',30183,['https://rpc.linea.build','https://linea-rpc.publicnode.com']),('9b74d3bd',30367,['https://rpc.hyperliquid.xyz/evm','https://hyperliquid.drpc.org']),('c9b53ab2',30292,['https://node.mainnet.etherlink.com']),('ffa10065',30110,['https://arb1.arbitrum.io/rpc','https://arbitrum-one-rpc.publicnode.com']),('d459eced',30293,['https://fullnode-mainnet.bouncebitapi.com'])]
for w,e,us in H:
    h='0x'+P[w][str(e)][-40:];us+=RP.get(e,('',[]))[1]
    for u in us:
        b=rpc(u,'eth_blockNumber',[]).get('result')
        if b: break
    else: print(w,'no node');continue
    c=lambda to,d,fr=None,ov=None:rpc(u,'eth_call',[dict(to=to,data=d,**({'from':fr} if fr else {})),b]+([ov] if ov else []))
    ad=lambda r:'0x'+r['result'][-40:] if r.get('result') and len(r['result'])>=66 else None
    iv=lambda r:int(r['result'],16) if r.get('result') and len(r['result'])>2 else None
    ep=ad(c(h,cd('endpoint()')));t=ad(c(h,cd('token()')));nat=t=='0x'+'0'*40
    bal=int(rpc(u,'eth_getBalance',[h,b])['result'],16) if nat or t==h else iv(c(t,cd('balanceOf(address)',h)));sd=iv(c(h,cd('sharedDecimals()')));dec=18 if nat else iv(c(t,cd('decimals()')));pb=c(h,cd('peers(uint32)',30101)).get('result')
    print('#',w,u,'block',int(b,16),'contract',h,'token',t,'endpoint',ep,'bal',bal and bal/10**dec,'sd',sd,'dec',dec,'approval',iv(c(h,cd('approvalRequired()'))),'peer back',pb and pb[-40:]==A[w][2:],'owner',ad(c(h,cd('owner()'))),'supply',None if nat else iv(c(t,cd('totalSupply()')))/10**dec)
    f=10**(dec-sd);cap=bal//f
    if w=='c9b53ab2': cap=(bal-iv(c(t,cd('totalSupply()'))))//f
    if w=='ffa10065': cap=iv(c(t,cd('bridgedSupply()')))//f
    def rel(x,fr=ep,snd=A[w]): return c(h,cd('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)',(30101,bytes.fromhex(snd[2:].rjust(64,'0')),10**6),b'\1'*32,bytes.fromhex(X[2:].rjust(64,'0'))+x.to_bytes(8,'big'),X,b''),fr)
    s=lambda r:'PAID' if 'result' in r else 'refused: '+str(r.get('error'))[:140]
    print('   cap',cap/10**sd,'| all:',s(rel(cap)),'| one more:',s(rel(cap+1)),'| other sender:',s(rel(cap,snd=X)),'| not endpoint:',s(rel(cap,fr=X)))
