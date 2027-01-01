# open Morpho positions and Aave v4 traces for Safes: morpho.py ADDRESS…
import sys;sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/sg/pos','/home/user/workspace/repo/.amp/in/orb-backup/sg'];import es
from lib import *
MO='0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb'
for a in sys.argv[1:]:
    w='0x'+a[2:].lower().rjust(64,'0');ids=set()
    for t in('topic2','topic3'):
        for z in es.q(module='logs',action='getLogs',address=MO,fromBlock=18000000,toBlock=26740000,page=1,offset=1000,**{t:w}): ids.add(z['topics'][1])
    out=[]
    for i in ids:
        b=mc([(MO,sel('position(bytes32,address)')+bytes.fromhex(i[2:])+bytes.fromhex(w[2:]))])[0]
        if I(b) or I(b,1) or I(b,2): out.append((i,I(b),I(b,1),I(b,2)))
    print(a[:10],'markets',len(ids),'open',out,flush=True)
