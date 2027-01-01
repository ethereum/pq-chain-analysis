# prices at the block: the value tool's for its tokens, DefiLlama's for the rest
import sys,json,os,urllib.request
os.environ['ETH_RPC_URL']='http://127.0.0.1:8546/s4338'; sys.path.insert(0,'/home/user/workspace/rhf/tools'); os.chdir('/home/user/workspace/rhf')
import new_finding as N
G='/home/user/workspace/repo/.amp/in/orb-backup/sg/'; BL=26740000
ts=int(N.rpc('eth_getBlockByNumber',[hex(BL),False])['timestamp'],16); v=N.Value(hex(BL),ts); p=v.priced(); print(ts,type(p),str(p)[:600])
json.dump(p,open(G+'sf/tool.json','w'),default=str)
O=json.load(open(G+'sf/prices.json')); T={}
n=[v[0].lower() for v in O.values()]+['0x57e114b691db790c35207b2e685d4a43181e6061','0x99cd4ec3f88a45940936f469e4bb72a2a701eeb9']
L=json.load(urllib.request.urlopen(urllib.request.Request(f'https://coins.llama.fi/prices/historical/{ts}/'+','.join('ethereum:'+x for x in n)+'?searchWidth=12h',headers={'User-Agent':'curl/8'}),timeout=60))['coins']
ll={k[9:].lower():x for k,x in L.items()}
for s,x in p.items(): T[s]=[x['address'],x['decimals'],x['usd']]
have={x[0].lower() for x in T.values()}
for s,x in list(O.items())+[('ENA',[n[-2],18,0]),('stUSDS',[n[-1],18,0])]:
    if x[0].lower() in have: continue
    q=ll.get(x[0].lower()); print('llama',s,x[2],q and q['price'])
    if q: T[s]=[x[0],x[1],q['price']]
json.dump(T,open(G+'sf/prices.json','w'))
