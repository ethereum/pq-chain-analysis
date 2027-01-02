import sys,json,re,functools
print=functools.partial(print,flush=True)
sys.path.insert(0,'.amp/in/orb-backup/sgb')
from ext import es
src=open('.amp/in/orb-backup/m79/read.py').read();exec(src[:src.index("R={r['f']")])
D=json.load(open('/tmp/m79r2.json'))
h=lambda t:'0x'+keccak(text=t).hex().replace('0x','')
EV={h('OwnershipTransferRequested(address,address)'):'req',h('OwnershipTransferred(address,address)'):'owner',h('LiquidityRemoved(address,uint256)'):'liqrem',h('LiquidityAdded(address,uint256)'):'liqadd',h('RebalancerSet(address,address)'):'rebal',h('LiquidityTransferred(address,uint256)'):'liqtransf'}
L=['hybridwithexternalmintertokenpool-36a72ed0','contract-294c10d5','3a2ea8ba','04790065','5686ccb5','5882d12b','799a3560','b18ee118','b8545362','d27f8850','e26d9c68','f33341f2']
L+=['057152db','ce8342b8']
for p in L:
    f=[x for x in D if p in x][0];a=D[f]['a']
    c=es(1,module='contract',action='getcontractcreation',contractaddresses=a)
    c=c[0] if isinstance(c,list) else {}
    print('##',p,a,'creator',c.get('contractCreator'),'factory',c.get('contractFactory'),'blk',c.get('blockNumber'))
    for t,n in EV.items():
        r=es(1,module='logs',action='getLogs',address=a,fromBlock=0,toBlock=26740000,topic0=t,page=1,offset=100)
        for l in (r if isinstance(r,list) else [])[:6]: print('   ',n,int(l['blockNumber'],16),['0x'+x[-40:] for x in l['topics'][1:]],l['data'][:140] if l['data']!='0x' else '')
