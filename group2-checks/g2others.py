import sys,re,glob,json,yaml;sys.path.insert(0,'/tmp/w8')
import act;from act import *
M='0xca11bde05977b3631167028862be2a173976ca11';OUT={}
J='[justification, action, notes]'
def H(c): p=glob.glob(f'/tmp/w8/g2/{c}*.md')[0]; t=open(p).read(); return p.split('/')[-1][:-3],t,yaml.safe_load(t.split('---',2)[1])
def full(t,a): return re.search(a+r'[0-9a-fA-F]{32}(?![0-9a-fA-F])',t,re.I)[0].lower()
def call(i,a,fn,v,says,fr='[notes]',args=None,at=''): return f'- id: {i}\n  call: "{a}"\n  fn: "{fn}"\n'+(f'  args: {json.dumps(args)}\n' if args else '')+f'  is: {json.dumps(v)}\n{at}  says: "{says}"\n  for: {fr}\n'
def code(i,a,says,fr=J,at='',tgt=None): return f'- id: {i}\n  code: "{a}"\n  is: {"delegation" if tgt else "empty"}\n'+(f'  target: "{tgt}"\n' if tgt else '')+f'{at}  says: "{says}"\n  for: {fr}\n'
def eth(a,n='contract'): 
    b=int(rpc('eth_getBalance',[a,act.B])['result'],16); return b,call('held-eth',M,'getEthBalance(address)(uint256)',b,f'the {n} holds {"no ETH" if not b else str(b/1e18)+" ETH"}','[notes]',[a])
def actor(c,a,role,pre='actor',at=None):
    n,t,h=H(c); b=at or h['block']; act.B=hex(b); a=full(t,a); r=typ(a); A=f'  at: {b}\n' if at else ''
    if r['t']=='eoa': s=code(pre,a,f'{role} is a plain account without code',at=A)
    elif r['t']=='7702': s=code(pre,a,f'{role} is a key with an EIP-7702 delegation, so it still sends transactions itself',at=A,tgt=r['to'])
    elif r['t']=='safe': s=call(pre+'-threshold',a,'getThreshold()(uint256)',r['th'],f'{role} is a Safe that acts on {r["th"]} of its owners\' approvals',J,at=A)+call(pre+'-owners',a,'getOwners()(address[])',[x.lower() for x in r['own']],f'the Safe has {len(r["own"])} owners',J,at=A)
    OUT.setdefault(n,[]).append(s); return r,a,b
for c in ('beaconproxy-7d55','beaconproxy-a04b'): actor(c,'0xcf967a70',"the beacon's owner")
actor('contract-6ccb','0xb741a359',"the proxy admin's owner")
actor('contract-7b24','0x88999248',"the route's owner",at=26700000)
actor('contract-a56e','0x3965ac3d',"the route's owner",at=26700000); actor('contract-a56e','0x562dfaac',"Hyperlane's own account",'routing',at=26700000)
actor('contract-c9bc','0xa7eccdb9',"the route's owner",at=26700000); actor('contract-d2ad','0xe4b9ff64',"the route's owner",at=26700000)
actor('contract-dcdd','0x6d116c3e',"the owner of the bridge and the landing contract"); actor('contract-f483','0x01a49407',"the bridge's owner")
r,a,b=actor('degods','0x28b23eff',"the owner"); print('degods owners',[(x,typ(x)) for x in r['own']])
actor('galnt','0xd937666c',"the proxy admin's owner"); actor('securitizebridge-e9d4','0xe01605f6',"the owner")
for c in('29b9','43b9','f121'): actor('securitizebridge-'+c,'0x59c1eace',"the owner")
for c in('ee0c','fde1'): actor('tokenbridge-'+c,'0x84ecf065',"the proxy admin's owner")
actor('tokenrouter','0x420e8aa3',"the owner")
for c in ('contract-7b24','contract-a56e','contract-c9bc','contract-d2ad','wormholerelayer','tokenrouter'):
    n,t,h=H(c); act.B=hex(h['block']); b,s=eth(h['contract']['address'],{'w':'relayer','t':'router'}.get(c[0],'module')); print(c,'eth',b); OUT.setdefault(n,[]).append(s)
n,t,h=H('contract-7b24'); act.B=hex(h['block']); vt=next(x for x in h['checks'] if x['id']=='vt')['is'][0]
OUT[n].append(''.join(code(f'v{i+1}-empty',v,f'validator {i+1} has no code at the block','[notes]') for i,v in enumerate(vt) if i)); print('v codes',[len(rpc('eth_getCode',[v,act.B])['result']) for v in vt])
n,t,h=H('contract-738'); act.B=hex(h['block']); U='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'; A=h['contract']['address']; v=act.c(U,'balanceOf(address)','uint256','0'*24+A[2:]); print('738 usdc',v); OUT[n]=[call('held-usdc',U,'balanceOf(address)(uint256)',v,'the contract holds 1.000001 USDC','[notes]',[A])]
n,t,h=H('contract-d657'); act.B=hex(h['block']); A=h['contract']['address']; Vt=full(t,'0x0d1a3eff'); St=full(t,'0x71229856')
for i,k,who in (('held-usdc',U,A),('vault-usdc',U,Vt),('vault-stone',St,Vt)):
    v=act.c(k,'balanceOf(address)','uint256','0'*24+who[2:]); print('d657',i,v); OUT.setdefault(n,[]).append(call(i,k,'balanceOf(address)(uint256)',v,f"{'the vault' if who==Vt else 'the contract'} holds {'no' if not v else v} {'USDC' if k==U else 'STONE'}",'[notes]',[who]))
for i,who in(('held-eth',A),('vault-eth',Vt)): v=int(rpc('eth_getBalance',[who,act.B])['result'],16); print(i,v); OUT[n].append(call(i,M,'getEthBalance(address)(uint256)',v,f"{'the vault' if who==Vt else 'the contract'} holds no ETH",'[notes]',[who]))
for n,l in OUT.items(): open(f'/tmp/w8/g2s/{n}.yaml','w').write(''.join(l))
print(len(OUT))
