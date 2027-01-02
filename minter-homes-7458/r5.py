import sys
from home10 import rpc,cd
u='https://rpc.incentiv.io';a='0x23958cba555ac52c9495df9b121ff73003e39dbb'
c=lambda s,*v:rpc(u,'eth_call',[{'to':a,'data':cd(s,*v)},'latest'])
for s in('wrappedToken()','symbol()','totalSupply()','owner()'): z=c(s);print(s,str(z.get('result') or z.get('error'))[:200])
print(rpc(u,'eth_getBalance',[a,'latest']).get('result'),str(c('routers(uint32)',1).get('result')))
sys.path.insert(0,'../sgb')
from acc import L
D='0x943af2ece93118b973c95c2f698ee9d15002e604'
for x in L(1,D,'tokentx',26740000):
    if x['to']==D: print(x['hash'],x['from'],x['tokenSymbol'],x['contractAddress'],int(x['value'])/10**int(x['tokenDecimal']),x['blockNumber'])
