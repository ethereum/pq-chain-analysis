import sys,json,collections;sys.path.insert(0,'/tmp/w14/fl');sys.path.insert(0,'/tmp/w14/apos')
from es import q
import lib;from lib import mc,cd,sel,I,AD
from eth_utils import keccak
import subprocess,re
T='0x'+keccak(text='VerifierRegistered(uint256,address)').hex()
P=[re.search(r'0x[0-9a-f]{40}',subprocess.run(f'git -C /home/user/workspace/repo show origin/main:findings/hinkal-{p}-groth16-verifiers.md | grep -m1 "address:"',shell=True,capture_output=True,text=True).stdout)[0] for p in('25e5e82f','2ea81946','7cb60446')]
OLD={'56651dc0':'45926fe3','bfabaf16':'5099c001','376725ab':'5b3fb770','109569e8':'73567fbb','c54d0326':'96a0ea20','dbc1309d':'96b3597f'}
for p in P:
    ids=collections.OrderedDict();sb=0
    while 1:
        r=q(module='logs',action='getLogs',address=p,topic0=T,fromBlock=sb,toBlock=26740000,page=1,offset=1000)
        if not r: break
        for l in r: ids.setdefault(int(l['data'][2:66],16),[]).append((int(l['blockNumber'],16),'0x'+l['data'][90:130]))
        sb=int(r[-1]['blockNumber'],16)+1
    print(p,'ids',len(ids),'events',sum(map(len,ids.values())),'last event',max(x[0] for v in ids.values() for x in v),'wrappers ever',len({x[1] for v in ids.values() for x in v}))
    for b in(26438999,26740000):
        lib.B=hex(b);r=mc([(p,cd('verifierMap(uint256)',('uint256',),(i,))) for i in ids]);now=collections.Counter(AD(x) for x in r);print('  at',b,'distinct',len(now),'old ones still set:',[(k,OLD[k[2:10]],n) for k,n in now.items() if k and k[2:10] in OLD])
    was=collections.defaultdict(list)
    for i,v in ids.items():
        for b,w in v:
            if w[2:10] in OLD: was[w[:10]].append((b,hex(i)[:10]))
    print('  registered then',{k:(len(v),min(v)[0],max(v)[0]) for k,v in was.items()})
    json.dump({hex(i):v for i,v in ids.items()},open(f'/tmp/w14/hk-{p[:10]}.json','w'))
