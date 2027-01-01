# frozen.py ADDRESS…: has Circle or Tether blocked the Safe at the block?
import sys,json,urllib.request
U='http://127.0.0.1:8546/s4338';B=hex(26740000)
def c(t,s,a): return int(json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':t,'data':s+a[2:].rjust(64,'0')},B]}).encode(),{'content-type':'application/json'}),timeout=60))['result'],16)
for a in sys.argv[1:]:
    u=c('0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48','0xfe575a87',a);t=c('0xdac17f958d2ee523a2206206994597c13d831ec7','0xe47d6060',a)
    if u or t: print(a,'USDC blocked' if u else '','USDT blocked' if t else '')
print('END',len(sys.argv)-1)
