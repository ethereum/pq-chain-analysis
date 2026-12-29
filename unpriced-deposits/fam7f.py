import sys,json,re;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/trust')
from cards import *
from eth_abi import decode
B=26738500;L="65e82c7e9b98312559f94fbf4d44ebb9aad50b8b 6f29d258b62286f24efe16a994f85338d15c1c5e 87c948ded6f39406d48a14b6e30f73a0998824c0 1c4236d584191a915daac4f479552ff7e5146295 d8daa146dc3d7f2e5a7df7074164b6ad99bed260 61077b7b5a17c9911840b8dad2c02a7a68866e61 f54635836862aad6e255e9b4fe49275fa5047e5d acb965a9c74b20cec32abb3bd911e585aab5263d 40ab8df5a4481929d8791971c4ec1240a1a3c7cc 163907a71f55c2d29cdc4e36cadd0f09847d4fe1 b2cee8b2c66edf1e20101a1ef12e39e0f7408983 afedf06777839d59eed3163cc3e0a5057b514399 2693122c7e2275b125afae42bc9c47d237ed796e e361990b00ae5093b2ad05f21248bfb64f17dce2 21d18f70bfb9fd72a5b1fcaace345333281500c4 8cbf5bd693f5b1e764f0cde4801f2c6b2e4067b5 da4a4df60bd9318c6a94bedf04bca6f844a7e4ab 15ebeef829061c535cd4ec5236e5064fb9b30a88 e25a3ec30f8f2e4ccc9455557756715b6ed8e2c0 a03f659f38987f1f9d2966aa0a27d7b728d7b17e eb4e5399664fd026298a1721968d6637cba5054c ae6b5333edd9db5bc393e8dc32a03a932dbfec6e a8785e1eea6afb3fabfdc326bf8e0424873752c9 f0a3638b069c403c48831f5867093558660518fb cb4bafcddb97bad9e5660dc0a5d9917cc6765392 a5689d5b1d1761ad962367d0033639a3a3f70597 573487d900d2f1afcce58fdbb9054a3b1c4b015a 548054687ef6c56c6d82e8269e5fd93d8b88fcb2 5096d787b31883c61122fba42b6a332207defc0f e391cca8cfb68563a11eab90007398ff0b4f88f1 f8684c02938dd6a436229fa5d54d7387c98dd080 a65011046d454379188339ee7c93b44c69e14730 ca7fbeb797927ad0fc5357cacae9e60b25308e79".split()
px=json.load(open('/tmp/w9/px.json'));tk={}
def walk(x):
    if isinstance(x,dict):
        if x.get('address'):tk[x['symbol']]=x['address'].lower()
        for q in x.values():walk(q)
    elif isinstance(x,list):[walk(q) for q in x]
walk(json.load(open('/home/user/w6115/tools/tokens.json')))
T=[(s,a,px[s][1],px[s][0]) for s,a in tk.items() if s in px]+[(t['s'],t['a'],t['d'],t['p']) for t in json.load(open('/tmp/w10/atok.json')) if t['tvl']>1e6]
kn=json.load(open('/tmp/w10/known.json'));rows=set(kn['rows'])
for a in L:
    a='0x'+a;r=multi([(t,'70a08231'+a[2:].rjust(64,'0')) for _,t,_,_ in T],B);h={s:round(int(x[1].hex()[:64] or '0',16)/10**d*p) for (s,_,d,p),x in zip(T,r) if x[0]};h={s:v for s,v in h.items() if v>100}
    e=int(rpc('eth_getBalance',[a,hex(B)]),16)/1e18*px['ETH'][0]
    if e>100:h['ETH']=round(e)
    q=ec(a,'0x'+cd('getRequired()',[],[]).hex());o=ec(a,'0x'+cd('getOwners()',[],[]).hex());n=len(decode(['address[]'],bytes.fromhex(o[2:]))[0]) if not o.startswith('ERR') and len(o)>66 else '?'
    print(a,'$%d'%sum(h.values()),h,'%s of %s'%(int(q,16) if not q.startswith('ERR') and len(q)>2 else '?',n),kn['card'].get(a,''),'ROW' if a in rows else '',flush=True)
