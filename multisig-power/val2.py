import sys,os,json; os.environ['ETH_RPC_URL']='http://127.0.0.1:8611/'
sys.path.insert(0,'/home/user/workspace/rpol/tools'); sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/dpow')
import new_finding as nf
from facts_b import batch

T=['0x44f1b02d78ed39962600df6440cf8eed3e02a96b', '0xbee64116bd2b1b6373273d01664fbc5532dad06d', '0x5b234aaab0f61d346a3ef8faca474c1c19f80c1f', '0x6d6cc65e2060d0a280fcd47b6c22ec5636797fec', '0x651f1d419c548125d7e5456fb61f3df47c29600d', '0x470458c91978d2d929704489ad730dc3e3001113', '0x604dd02d620633ae427888d41bfd15e38483736e', '0x93c4b944d05dfe6df7645a86cd2206016c51564d', '0x036676389e48133b63a802f8635ad39e752d375d', '0x2e7df4faf35a1599979c7e764444e112d936ec42', '0x4aa42145aa6ebf72e164c9bbc74fbd3788045016', '0x88ad09518695c6c3712ac10a214be5109a655671', '0x5efc9d10e42fb517456f4ac41eb5e2ebe42c8918', '0x207158a267cbd2598bb3d611d8cbdee2709f2f8c', '0xd19d4b5d358258f05d7b411e21a1460d11b0876f', '0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0', '0xe00c629afaccb0510995a2b95560e446a24c85b9', '0x2a3dd3eb832af982ec71669e178424b10dca2ede', '0x250893ca4ba5d05626c785e8da758026928fcd24', '0x19449f0f696703aa3b1485dfa2d855f33659397a', '0x9168765ee952de7c6f8fc6fad5ec209b960b7622', '0x4082c9647c098a6493fb499eae63b5ce3259c574', '0x6774bcbd5cecef1336b5300fb5186a12ddd8b367', '0xf820fb4680712cd7263a0d3d024d5b5aea82fd70']
bn=26740000; n,ts=nf.block_time(bn); v=nf.Value(hex(bn),ts); P=v.priced(); eth=v.feed_price('ETH / USD'); print(len(P),eth,flush=True)
out=json.load(open('val.json')); out.update({'eth':eth,'price':P})
for a in T:
    b=batch([(t['address'],'0x70a08231'+a[2:].rjust(64,'0')) for t in P.values()]); e=int(nf.rpc('eth_getBalance',[a,hex(bn)]),16)
    d={s:int(x,16) for s,x in zip(P,b) if x and int(x,16)}; u=e/1e18*eth+sum(q/10**P[s]['decimals']*P[s]['usd'] for s,q in d.items()); assert all(x is not None for x in b)
    out[a]={'eth':e,'t':d,'usd':u}; print(a[:10],round(u),round(e/1e18,2),{s:round(q/10**P[s]['decimals']) for s,q in sorted(d.items(),key=lambda z:-z[1]/10**P[z[0]]['decimals']*P[z[0]]['usd'])[:4]},flush=True)
json.dump(out,open('val.json','w')); print('END')
