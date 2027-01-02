import json,urllib.request
from eth_abi import encode
from eth_utils import keccak
def r(u,m,p): return json.load(urllib.request.urlopen(urllib.request.Request(u,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json','user-agent':'curl/8'}),timeout=30))
V='0xdddd73f5df1f0dc31373357beac77545dc5a6f3f';S='0xb65b65cff0ca1f3cc12fe58a13110e43dfa999f1';F='0xf6aada00bc2a206f06bce86ddd8348b70daa1059'
for n,u,b in [('plume','https://rpc.plume.org','latest'),('eth','http://127.0.0.1:8546/s4338',hex(26740000))]:
    if b=='latest': b=r(u,'eth_blockNumber',[])['result']
    print(n,int(b,16))
    for bs in range(12):
        sl='0x'+keccak(encode(['address','uint256'],[S,bs])).hex()
        q=r(u,'eth_call',[{'to':V,'data':'0x70a08231'+S[2:].rjust(64,'0')},b,{V:{'stateDiff':{sl:'0x'+f'{10**12:064x}'}}}])
        if q.get('result') and int(q['result'],16)==10**12: break
    else: print('no slot');continue
    for als in range(12):
        al='0x'+keccak(encode(['address','bytes32'],[F,keccak(encode(['address','uint256'],[S,als]))])).hex();ov={V:{'stateDiff':{sl:'0x'+f'{10**12:064x}',al:'0x'+'f'*64}}}
        q=r(u,'eth_call',[{'to':V,'data':'0xdd62ed3e'+S[2:].rjust(64,'0')+F[2:].rjust(64,'0')},b,ov])
        if int(q['result'],16)>10**30: break
    print('slots',bs,als)
    for x in (10**6,99066*10**6,99068*10**6,214674*10**6,214675*10**6):
        print(x/1e6,str(r(u,'eth_call',[{'to':F,'from':S,'data':'0x77a84317'+encode(['uint256','address','address'],[x,S,S]).hex()},b,ov]))[:260])
