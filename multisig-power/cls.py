exec(open('none2.py').read().split("for v in F: \n")[0]); import subprocess
fm=lambda a:next(x for x in F if a in x); cls={}
def put(k,*heads):
    for h in heads:
        for a in fm(h): cls[a]=k
put('fixed','0x00000000219ab540356cbb839cbe05303d7705fa','0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0','0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2','0x8ad599c3a0ff1de082011efddc58f1908eb6e6d8','0xbf4ed7b27f1d666546e30d74d50d173d20bca754','0x1e143b2588705dfea63a17f2032ca123df995ce0','0xdf9eb223bafbe5c5271415c75aecd68c21fe3d7f','0x21b8065d10f73ee2e260e5b47d3344d3ced7596e','0x625e92624bc2d88619accc1788365a69767f6200','0xd001ae433f254283fece51d4acce8c53263aa186','0xc061caa073f3d95f80f8e5428d32d2d76f5e1622','0x383e6b4437b59fff47b619cba855ca29342a8559','0xc2921134073151490193ac7369313c8e0b08e1e7','0x531a8f99c70d6a56a7cee02d6b4281650d7919a0','0x04c8577958ccc170eb3d2cca76f9d51bc6e42d8f','0x21e27a5e5513d6e65c4f830167390997aa84843a','0x9d31771458b421c7ea8a06cb8d12663e91617869','0xa160cdab225685da1d56aa342ad8841c3b53f291')
put('vote','0xbdfa7b7893081b35fb54027489e2bc7a38275129','0x12b54025c112aa61face2cdb7118740875a566e9','0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd','0xa700b4eb416be35b2911fd5dee80678ff64ff6c9','0xc035a7cf15375ce2706766804551791ad035e0c2','0xbcca60bb61934080951369a648fb03df4f96263c','0x9ff58f4ffb29fa2266ab25e75e2a8b3503311656','0xf6e72db5454dd049d0788e411b06cfaf16853042','0xf04a5cc80b1e94c69b48f5ee68a08cd2f09a7c3e','0x2f0b23f53734252bda2277357e97e1517d6b042a','0x99cd4ec3f88a45940936f469e4bb72a2a701eeb9','0xa3931d71877c0e7a3148cb7eb4463524fec27fbd','0x3300f198988e4c9c63f75df86de36421f06af8c4','0xbf72da2bd84c5170618fbe5914b0eca9638d5eb5','0x8be042581f581e3620e29f213ea8b94afa1c8071','0x248ccbf4864221fc0e840f29bb042ad5bfc89b5c','0xa920de414ea4ab66b97da1bfe9e6eca7d4219635')
put('found','0x1b7a4c3797236a1c37f8741c0be35c2c72736fff','0xae0ee0a63a2ce6baeeffe56e7714fb4efe48d419','0xe3cbe3a636ab6a754e9e41b12b09d09ce9e53db3','0x60d2d94acb969ca54e781007ee89f04c1a2e5943')
put('key','0xe41698520e4817b55c1841859a36847d50f0c82f','0x10abe2494e4525f8cd2bac772671f0e1a44c6975','0x217e42ceb2eae9ecb788fdf0e31c806c531760a3')
for h in('0x3bfc20f0b9afcace800d73d2191166ff16540258','0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'): put('ownkeys-nocard',h)
cust=set(fm('0xafcd96e580138cfa2332c632e66308eacd45c5da')+fm('0xc963eb5b4c9e1d9251d012373c3d430f066bcdec'))
for a in C:
    if a in cls: continue
    cls[a]='carded' if a in card or a in cust else 'bitgo-copy' if a in fm('0xbd02c51150a4ab6ce97b9de2025644594f3e75b8') else 'open'
R=collections.defaultdict(list)
for a in C: R[cls[a]].append(a)
for k,v in R.items(): print(k,len(v),round(sum(V[a] for a in v)/1e6))
print([(a,round(V[a]/1e6)) for a in R['open']]); print('carded top',[(a[:10],round(V[a]/1e6)) for a in R['carded'][:12]])
A=json.load(open('cats.json')); M=A['multisig itself']; nc=[a for a in M if a not in card]; print('multisig itself',len(M),'uncarded',len(nc),round(sum(V[a] for a in nc)/1e6),[(a,round(V[a]/1e6)) for a in sorted(nc,key=lambda a:-V[a])[:12]])
json.dump(cls,open('cls.json','w'))
