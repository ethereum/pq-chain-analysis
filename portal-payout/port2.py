from port1 import c,ad,who,node,B,cd,json,A1967
P={'World Chain':('0xd5ec14a83b7d95be1e2ac12523e2dee12cbeea6c','0x470458c91978d2d929704489ad730dc3e3001113'),'Mode':('0x8b34b14c7c7123459cf3076b8cb929be097d0c07','0x735adbbe72226bd52e818e7181953f42e3b0ff21'),'Zora':('0x1a0ad011913a150f69f6a19df447a0cfd9551054','0x3e2ea9b92b7e48a52296fd261dc26fd995284631'),'BOB':('0x8adee124447435fe03e3cd24df3f4cae32e65a3e','0x3f6ce1b36e5120bbc59d0cfe8a5ac8b6464ac1f7')}
IM='0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
out={}
for n,(p,br) in P.items():
    d=dict(portal=p,bridge=br,impl=ad(node('eth_getStorageAt',[p,IM,B])),ver=bytes.fromhex(c(p,'version()')[2:])[64:72].rstrip(b'\0').decode()); d['lock']=ad(c(p,'ethLockbox()')); d['padmin']=ad(node('eth_getStorageAt',[p,A1967,B])); d['pown']=ad(c(d['padmin'],'owner()')); d['guardian']=ad(c(p,'guardian()')); d['asr']=ad(c(p,'anchorStateRegistry()')); d['fact']=ad(c(p,'disputeGameFactory()')); d['fown']=ad(c(d['fact'],'owner()')); rt=int(c(p,'respectedGameType()'),16); d['type']=rt; d['sc']=ad(c(p,'systemConfig()'))
    g=ad(c(d['fact'],'gameImpls(uint32)',(rt,))); a=c(d['fact'],'gameArgs(uint32)',(rt,)); d['game']=g; d['args']=a[:20] if a!='ERR' else a
    gc=int(c(d['fact'],'gameCount()'),16); 
    for i in range(gc-1,max(gc-40,0),-1):
        x=c(d['fact'],'gameAtIndex(uint256)',(i,)); 
        if int(x[2:66],16)==rt: d['last']=ad('0x'+x[130:194]); d['lastix']=i; break
    G=d.get('last',g)
    for s in ('proposer()','challenger()','vm()','anchorStateRegistry()'): d[s[:-2]]=ad(c(G,s))
    d['oracle']=ad(c(d['vm'],'oracle()')); d['clock']=int(c(G,'maxClockDuration()'),16); d['pre']=c(G,'absolutePrestate()'); d['l2']=int(c(G,'l2BlockNumber()') if c(G,'l2BlockNumber()')!='ERR' else c(G,'l2SequenceNumber()'),16)
    d['lockETH']=int(node('eth_getBalance',[d['lock'],B]),16)/1e18 if len(d['lock'])==42 else None; d['ETH']=int(node('eth_getBalance',[p,B]),16)/1e18; d['bh']=c(d['sc'],'batcherHash()'); d['delay']=[c(d['asr'],'disputeGameFinalityDelaySeconds()')[-6:],c(p,'proofMaturityDelaySeconds()')[-6:]]
    print('\n##',n,json.dumps(d)); 
    for r in ('pown','guardian','fown','proposer','challenger'): print('  ',r,who(d[r]))
    out[n]=d
json.dump(out,open('port.json','w'))
