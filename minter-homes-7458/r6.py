import json,urllib.request
from home10 import rpc,cd as CD
from eth_abi import encode
from eth_utils import keccak
X='0x00000000000000000000000000000000c7379001';u='https://rpc.incentiv.io';h='0x23958cba555ac52c9495df9b121ff73003e39dbb';G='0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e'
b=rpc(u,'eth_blockNumber',[])['result'];c=lambda s,*v:rpc(u,'eth_call',[{'to':h,'data':CD(s,*v)},b]).get('result')
mb='0x'+c('mailbox()')[-40:];bal=int(rpc(u,'eth_getBalance',[h,b])['result'],16)
def pay(x,s=G,f=mb):
    r=rpc(u,'eth_call',[{'to':h,'from':f,'data':CD('handle(uint32,bytes32,bytes)',1,bytes.fromhex(s[2:].rjust(64,'0')),bytes.fromhex(X[2:].rjust(64,'0'))+x.to_bytes(32,'big'))},b]);return 'PASSES' if 'result' in r else 'refused '+str(r['error'])[:110]
sc=rpc(u,'eth_call',[{'to':h,'data':CD('scale()')},b]);print('CENT incentiv block',int(b,16),'mailbox',mb,'holds native',bal/1e18,'scale',str(sc.get('result'))[:70],'chain',rpc(u,'eth_chainId',[])['result'])
print(' all it holds:',pay(bal),'| one more:',pay(bal+1),'| other sender:',pay(bal,s=X),'| not the mailbox:',pay(bal,f=X))
U='http://127.0.0.1:8546/c7458';B=hex(26740000);am=105*10**24
for base in list(range(0,12))+[51,52,101,151,201,251]+list(range(12,420)):
    k='0x'+keccak(encode(['address','uint256'],[X,base])).hex();r=rpc(U,'eth_call',[{'to':G,'data':CD('balanceOf(address)',X)},B,{G:{'stateDiff':{k:'0x'+f'{am:064x}'}}}]).get('result')
    if r and r!='0x' and int(r,16)==am: break
ov={G:{'stateDiff':{k:'0x'+f'{am:064x}'}},X:{'balance':hex(10**21)}}
q=rpc(U,'eth_call',[{'to':G,'data':CD('quoteGasPayment(uint32)',24101)},B]);fee=int(q.get('result') or '0x0',16)
for d in (24101,56):
    r=rpc(U,'eth_call',[{'to':G,'from':X,'value':hex(fee if d==24101 else 10**17),'data':CD('transferRemote(uint32,bytes32,uint256)',d,bytes.fromhex(X[2:].rjust(64,'0')),am)},B,ov]);print('CENT send home to',d,am/1e18,'fee',fee/1e18,'PASSES' if 'result' in r else str(r['error'])[:200])
print(json.load(urllib.request.urlopen(urllib.request.Request('https://coins.llama.fi/prices/current/ethereum:'+G+',bsc:0x1e9a8531548aed9b7fb83e80ef66422d182998c3',headers={'user-agent':'x'})))['coins'])
for q_ in ('ethereum/'+G,'bsc/0x1e9a8531548aed9b7fb83e80ef66422d182998c3'):
    r=json.load(urllib.request.urlopen(urllib.request.Request('https://api.dexscreener.com/token-pairs/v1/'+q_,headers={'user-agent':'Mozilla/5.0'})));print(q_[:12],[(p['dexId'],p['priceUsd'],round((p.get('liquidity') or {}).get('usd',0))) for p in r[:5]])
