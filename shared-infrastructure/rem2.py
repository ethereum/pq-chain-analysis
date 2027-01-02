import json,sys,urllib.request,concurrent.futures as cf
sys.stdout.reconfigure(line_buffering=True)
R={11344663589394136015:('BNB Chain','https://bsc-dataseed.binance.org'),15971525489660198786:('Base','https://base-rpc.publicnode.com'),4949039107694359620:('Arbitrum','https://arb1.arbitrum.io/rpc'),6433500567565415381:('Avalanche','https://api.avax.network/ext/bc/C/rpc'),4627098889531055414:('Linea','https://rpc.linea.build'),1673871237479749969:('Sonic','https://rpc.soniclabs.com'),1562403441176082196:('ZKsync','https://mainnet.era.zksync.io'),12505351618335765396:('Soneium','https://rpc.soneium.org'),9027416829622342829:('Sei','https://evm-rpc.sei-apis.com'),3849287863852499584:('BOB','https://rpc.gobob.xyz'),4051577828743386545:('Polygon','https://polygon-bor-rpc.publicnode.com'),1294465214383781161:('Berachain','https://rpc.berachain.com'),3461204551265785888:('Ink','https://rpc-gel.inkonchain.com'),11964252391146578476:('Rootstock','https://public-node.rsk.co'),8481857512324358265:('Monad','https://rpc.monad.xyz'),3734403246176062136:('OP Mainnet','https://mainnet.optimism.io')}
def c(u,to,d):
    for i in range(3):
        try:
            r=json.load(urllib.request.urlopen(urllib.request.Request(u,json.dumps(dict(jsonrpc='2.0',id=1,method='eth_call',params=[{'to':to,'data':d},'latest'])).encode(),{'content-type':'application/json','user-agent':'Mozilla/5.0'}),timeout=12))
            x=r.get('result');return '0x'+x[26:66] if x and len(x)==66 else None
        except Exception as e: err=type(e).__name__
    return err
O=json.load(open('/tmp/rem.json'))
def one(a):
    k,(sel,P,T)=a;n=R.get(sel)
    if not n: return (k,sel,'no rpc',P)
    if not P: return (k,n[0],'no pool')
    p='0x'+P[-1]
    if len(p)!=42: return (k,n[0],'nonEVM',p[:20])
    ow=c(n[1],p,'0x8da5cb5b');ro=c(n[1],p,'0xb0f479a1');rw=c(n[1],ro,'0x8da5cb5b') if ro and len(ro)==42 else None
    t='0x'+T if T else None;to=c(n[1],t,'0x8da5cb5b') if t else None;ca=c(n[1],t,'0x8fd6a6ac') if t else None
    return (k,n[0],p[:10],'owner',ow,'SAME AS ROUTER' if ow==rw and ow else 'router owner '+str(rw),'tokowner',to and to[:12],len(P))
with cf.ThreadPoolExecutor(8) as x:
    for r in x.map(one,[(k,y) for k,v in O.items() for y in v]): print(*r)
