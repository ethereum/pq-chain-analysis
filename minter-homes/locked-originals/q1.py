import sys,json; sys.path.insert(0,'../d5413'); from rp import rpc
from Crypto.Hash import keccak
from eth_abi import encode,decode
k=lambda s: keccak.new(digest_bits=256,data=s.encode()).digest()
B=hex(26700000)
def call(to,sig,args=(),out=None):
    n=sig[:sig.index('(')]; ty=[t for t in sig[sig.index('(')+1:-1].split(',') if t]
    r=rpc('eth_call',[{'to':to,'data':'0x'+(k(sig)[:4]+encode(ty,list(args))).hex()},B])
    if not isinstance(r,str): return 'ERR'
    if not out: return r
    try: return decode(out,bytes.fromhex(r[2:]))[0]
    except Exception: return r[:80]
def cl(a): return len(rpc('eth_getCode',[a,B]))//2-1
def fa(p): return next(x['a'] for f in('nm2.json','nm.json') for x in json.load(open(f)) if x['a'].startswith(p))
if __name__=='__main__':
    for p in('0x44f1b02d','0xbee64116','0x5b234aaa'):
        a=fa(p); n=call(a,'getRoleMemberCount(bytes32)',[k('PAYER_ROLE')],['uint256']); print(p,'payers',n,'owner',call(a,'owner()',[],['address']))
        for i in range(min(n,4)): m=call(a,'getRoleMember(bytes32,uint256)',[k('PAYER_ROLE'),i],['address']); print('  ',m,cl(m))
    a=fa('0x294c10d5'); c=call(a,'getAllAuthorizedCallers()',[],['address[]']); print('lockbox',c,[cl(x) for x in c],'owner',call(a,'owner()',[],['address']))
    a=fa('0x9a709b7b')
    for r in('PROPOSER_ROLE','BYPASSER_ROLE','ADMIN_ROLE','EXECUTOR_ROLE'):
        n=call(a,'getRoleMemberCount(bytes32)',[k(r)],['uint256']); print(r,n,[(m,cl(m)) for m in [call(a,'getRoleMember(bytes32,uint256)',[k(r),i],['address']) for i in range(n)]])
    for p in('0xeeffe309','0x35381f63'):
        a=fa(p); r=call(a,'rollup()',[],['address']); print(p,'rollup',r,'cm',call(r,'challengeManager()',[],['address']),'inbox',call(a,'sequencerInbox()',[],['address']))
    for p in('0xa10c7ce4',):
        a=fa(p)
    for p in('0x99c9fc46','0x470458c9','0x34c0bd58'):
        a=fa(p); m=call(a,'messenger()',[],['address']); po=call(m,'PORTAL()',[],['address'])
        if len(str(po))!=42: po=call(m,'portal()',[],['address'])
        g=call(po,'disputeGameFactory()',[],['address']); t=call(po,'respectedGameType()',[],['uint32']); im=call(g,'gameImpls(uint32)',[t],['address']) if len(str(g))==42 else ''; vm=call(im,'vm()',[],['address']) if len(str(im))==42 else ''; print(p,'portal',po,'dgf',g,'type',t,'impl',im,'vm',vm,'oracle',call(vm,'oracle()',[],['address']) if len(str(vm))==42 else '')
    for p in('0xafc34e2e','0x18171f31'):
        a=fa(p); print(p,'endpoint',call(a,'endpoint()',[],['address']),'owner',call(a,'owner()',[],['address']))
    for p in('0x2146aa58','0x472864d4','0xfb62bd06','0xeb892628','0xc81fd894'):
        a=fa(p); im='0x'+rpc('eth_getStorageAt',[a,'0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc',B])[-40:]; print(p,cl(a),'impl',im,cl(im),'owner',call(a,'owner()',[],['address']))
