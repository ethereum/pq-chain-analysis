from lib7 import *
V='0x7dbac0aa440a25d7fb43951f7b178ff7a809108d';T='0x094c0e36210634c3cfa25dc11b96b562e0b07624';C='0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf';X='0x9999999999999999999999999999999999999999'
def call(to,data,ov={},fr=X):
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':to,'from':fr,'data':'0x'+data.hex()},B,ov]}).encode(),{'content-type':'application/json'}),timeout=60));return r.get('result'),r.get('error')
sup=10**18
for s in list(range(12))+[int('52c63247e1f47db19d5ce0460030c497f067ca4cebf71ba98eeadabe20bace00',16)]:
    k='0x'+keccak(encode(['address','uint256'],[X,s])).hex();r,_=call(T,cd('balanceOf(address)',X),{T:{'stateDiff':{k:'0x'+f'{sup:064x}'}}})
    if r and int(r,16)==sup: print('slot',s);break
ov={T:{'stateDiff':{k:'0x'+f'{sup:064x}'}}}
for a in (26904510,26904511): print(a,call(V,cd('withdraw(address,uint256)',C,a*10**10),ov))
print('no balance',call(V,cd('withdraw(address,uint256)',C,26904510*10**10)))
