import sys,collections
sys.path.insert(0,'.amp/in/orb-backup/sgb')
from ext import es
T='0x44835bbba9d40deda9b64858095ecfb2693c9449'
for a in('0x062f05cd6c835677b05a8658a351969476861316','0x8761f36321f5a7b08813e96b2ba7cb194e90df34','0xe860d18528def30f6351308e71629e37fdbea70c','0x5c19826e72a40cf73681f757d6bf90f5cda89414'):
    r=es(1,module='account',action='txlist',address=a,page=1,offset=1000,sort='asc');c=[x for x in r if x['from']==a]
    print(a,len(r),'created',sum(1 for x in c if not x['to']),'first in',r[0]['from'],collections.Counter(x['functionName'][:28] for x in c).most_common(4))
    print('  transferOwnership to timelock',sum(1 for x in c if x['input'].startswith('0xf2fde38b') and T[2:] in x['input']),'of',sum(1 for x in c if x['input'].startswith('0xf2fde38b')))
