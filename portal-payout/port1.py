from d1 import *
e=json.load(open('port/escrow.json')); cs={(x['chain_id'],x['factory']):x for x in json.load(open('port/consumers-at-block.json'))}
for o in ('0x1e1d73536a081ef2f355d29794547a9770aeb1e0','0x70a3e3112467e177585ef070b63521c9368f9aa1'): 
    z=e[o]; print(o[:10],z['usd'],sorted([(x['usd'] or 0,x['chain_id'],x['respected'] or 0) for x in z['chains']],key=lambda q:-q[0]))
A1967='0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
ad=lambda x:'0x'+x[-40:] if isinstance(x,str) and len(x)==66 else str(x)[:40]
def c(a,s,ar=(),h=B): 
    r=node('eth_call',[{'to':a,'data':cd(s,ar)},h]); return r if isinstance(r,str) else 'ERR'
def who(a):
    if not a.startswith('0x') or len(a)!=42: return a
    k=node('eth_getCode',[a,B]); 
    if len(k)<4: return a+' KEY nonce %d'%int(node('eth_getTransactionCount',[a,B]),16)
    t=c(a,'getThreshold()'); 
    if len(t)==66:
        ow=c(a,'getOwners()'); n=int(ow[66:130],16); os_=['0x'+ow[130+64*i+24:130+64*i+64] for i in range(n)]; return f'{a} SAFE {int(t,16)}/{n} {[x[:8] for x in os_[:3]]}'
    return a+' contract %d'%(len(k)//2-1)
for (cid,fa),x in cs.items():
    if cid not in (10,480,34443,7777777,60808,130,57073): continue
    p=x['portal']; print('\n##',cid,'portal',p,'factory',fa,'factory owner',who(ad(c(fa,'owner()'))))
    if not p: continue
    pa=ad(node('eth_getStorageAt',[p,A1967,B])); print(' proxyAdmin',pa,'owner',who(ad(c(pa,'owner()'))),'| version',bytes.fromhex(c(p,'version()')[2:])[64:80] if c(p,'version()')!='ERR' else '')
    g=ad(c(p,'guardian()')); asr=ad(c(p,'anchorStateRegistry()')); print(' guardian',who(g),'| respected',c(p,'respectedGameType()')[-4:],'| asr',asr,'asr factory',ad(c(asr,'disputeGameFactory()')) if len(asr)==42 else '','| superchainConfig',ad(c(p,'superchainConfig()')),'| paused',c(p,'paused()')[-1:],'proofMaturity',c(p,'proofMaturityDelaySeconds()')[-6:],'| ETH',int(node('eth_getBalance',[p,B]),16)/1e18)
    fpa=ad(node('eth_getStorageAt',[fa,A1967,B])); print(' factory admin',fpa, 'impl(1)',ad(c(fa,'gameImpls(uint32)',(1,))),'impl(0)',ad(c(fa,'gameImpls(uint32)',(0,))),'impl(8)',ad(c(fa,'gameImpls(uint32)',(8,))))
