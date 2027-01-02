# power.py: what a direct controller can do to the token: eth_call from it at the block, each with a control from a stranger
import json,sys,os,re
sys.path[:0]=['../hold2'];from price import sel,rpc,B
exec(open('wide.py').read().split("def ask(L")[0].split("T=json.load")[0]);W=json.load(open('wide.json'));G,K,V,S,C=W['G'],W['K'],W['V'],W['S'],W['C'];RO=json.load(open('roles.json'))
src=open('wide.py').read();exec(src[src.index('CODE={}'):src.index('def ask(')])
X='99'*20;p=lambda a:a.replace('0x','').rjust(64,'0');MR='9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6';one=f'{10**18:064x}'
F=[('mint(address,uint256)',p(X)+one),('mint(uint256)',one),('mintTo(address,uint256)',p(X)+one),('issue(uint256)',one),('issue(address,uint256)',p(X)+one),('minter_mint(address,uint256)',p(X)+one),('pool_mint(address,uint256)',p(X)+one),('crosschainMint(address,uint256)',p(X)+one),
('addMinter(address)',p(X)),('setMinter(address)',p(X)),('setMinter(address,bool)',p(X)+f'{1:064x}'),('addMinters(address[])',f'{32:064x}{1:064x}'+p(X)),('updateMinter(address,bool)',p(X)+f'{1:064x}'),('configureMinter(address,uint256)',p(X)+one),('updateMasterMinter(address)',p(X)),('setMasterMinter(address)',p(X)),('addPool(address)',p(X)),('grantRole(bytes32,address)',MR+p(X)),('setMintController(address)',p(X)),('setSupplyController(address)',p(X)),('increaseSupply(uint256)',one),('setBridge(address)',p(X)),('setController(address)',p(X)),('setVault(address)',p(X)),('rely(address)',p(X)),('setPeer(uint32,bytes32)',f'{30110:064x}'+p(X)),('changeController(address)',p(X)),('generateTokens(address,uint256)',p(X)+one),('setGovernor(address)',p(X)),('addMintableAddress(address)',p(X)),('setLimits(address,uint256,uint256)',p(X)+one+one),('burn(address,uint256)',None),('upgradeTo(address)',p('0xca11bde05977b3631167028862be2a173976ca11')),('upgradeToAndCall(address,bytes)',p('0xca11bde05977b3631167028862be2a173976ca11')+f'{64:064x}{0:064x}')]
F=[f for f in F if f[1]];SL_={f:sel(f).hex() for f,_ in F}
P={a:{} for a in C};codes(C)
def ok(fr,to,d): return 'result' in rpc('eth_call',[{'from':fr,'to':to,'data':'0x'+d},B])
KX=json.load(open('kinds.json'));K.update(KX)
def msig(x,d=0,seen=()):
    k=K.get(x,['?'])[0]
    return k=='multisig' or (k in('contract','timelock') and d<4 and any(msig(y,d+1,seen+(x,)) for y in G.get(x,{}).values() if y not in seen))
C=[a for a in C if any(msig(x) for x in list(G[a].values())+[w for k,w in ((RO.get(a) or {}).get('m') or [])])];print(len(C),'tokens with a multisig behind them',flush=True)
O=json.load(open('power.json')) if os.path.exists('power.json') else {}
for n,a in enumerate(C):
    if a in O: continue
    c,_=full(a);D={x for g,x in G[a].items() if g!='PROXY'}|{w for k,w in ((RO.get(a) or {}).get('m') or [])}|({G[a]['PROXY']} if 'PROXY' in G[a] else set());r={}
    for f,arg in F:
        if c is None or SL_[f] in c:
            if ok('0x'+'88'*20,a,SL_[f]+arg): continue
            for w in [x for x in D if msig(x)]:
                if ok(w,a,SL_[f]+arg): r.setdefault(w,[]).append(f)
    O[a]=r
    if n%25==0: print(n,flush=True);json.dump(O,open('power.json','w'))
json.dump(O,open('power.json','w'));print('DONE',flush=True)
