from lib7 import *
import re
X='0x9999999999999999999999999999999999999999'
def call(to,d,ov=None,fr=X):
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':to,'from':fr,'data':'0x'+d.hex()},B]+([ov] if ov else [])}).encode(),{'content-type':'application/json'}),timeout=60));return r.get('result'),r.get('error')
K='0x5341864d99b50155f782c562bd15ac4a0a3c117e';T='0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39'
F=('paused()','withdrawableAmount()','claimableAmount()','pendingClaimAmount()','totalWithdrawn()','totalClaimed()','submittedETH()','owner()')
print('aspida ETH',int(rpc('eth_getBalance',[K,B]),16)/1e18,{f:(x[1].hex()[-40:] if f=='owner()' else nu(x) is not None and nu(x)/1e18) for f,x in zip(F,mc([(K,cd(f)) for f in F]))})
ER=int('52c63247e1f47db19d5ce0460030c497f067ca4cebf71ba98eeadabe20bace00',16);sl=None
for b in list(range(0,260))+[ER]:
    k='0x'+keccak(encode(['address','uint256'],[X,b])).hex();r,_=call(T,cd('balanceOf(address)',X),{T:{'stateDiff':{k:'0x'+f'{10**18:064x}'}}})
    if r and int(r,16)==10**18: sl=k;print('slot',b);break
for q in (10**15,10**17,10**18,499*10**18):
    print('withdraw',q/1e18,call(K,cd('withdraw(uint256)',q),{T:{'stateDiff':{sl:'0x'+f'{q:064x}'}}}))
M='0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2';US='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48';UT='0xdac17f958d2ee523a2206206994597c13d831ec7';r=mc([(US,cd('balanceOf(address)',M)),(UT,cd('balanceOf(address)',M))]);print('USDmMinting USDC',nu(r[0])/1e6,'USDT',nu(r[1])/1e6)
