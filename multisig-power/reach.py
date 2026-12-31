# the line on the cards of the contracts these Safes reach. usage: reach.py WORKTREE group
import sys; sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/dpow')
from run2 import *
import run2,re
W=sys.argv[1]+'/findings/'; ES='https://etherscan.io/address/'; SHA=open('/tmp/rsha').read().strip(); REF=f'https://github.com/ethereum/pq-chain-analysis/blob/{SHA}/multisig-power/fork/'; ST_='0x9999999999999999999999999999999999999999'; PRO='0x'+bytes(keccak(text='PROPOSER_ROLE')).hex(); AT='0x00000000000000000000000000000000000a77ac'
def edit(f,safe,sid,n,rel,power,bullet,out,why,append=False):
    p=W+f+'.md'; s=open(p).read(); blk=int(re.search(r'^block: (\d+)',s,re.M)[1]); b=hex(blk); C=[]; ei=len(re.findall(r'^- ',s[s.index('## Evidence'):s.index('## Reviewer')],re.M))+(0 if append else 1); E=f'evidence-{ei}'
    ca=lambda to,d,fr=None: rpc('eth_call',[{'to':to,'data':d,**({'from':fr} if fr else {})},b])
    th=int(ca(safe,'0xe75235b8')['result'],16); assert th==n,(f,th); C.append(f'- id: second-need\n  call: "{safe}"\n  fn: "getThreshold()(uint256)"\n  is: {n}\n  says: "the Safe behind the second route needs {n} of its owners"\n  for: [{E}, notes]')
    for i,(a,fn,args,says) in enumerate(rel,1):
        ty=fn[fn.index('(')+1:fn.index(')')]; d='0x'+(sel(fn[:fn.index(')')+1])+encode(ty.split(',') if ty else [],[bytes.fromhex(v[2:]) if t.startswith('bytes') else v for t,v in zip(ty.split(','),args)])).hex(); r=ca(a,d); assert 'result' in r,(f,i,r); v=r['result']; out_=fn[fn.rindex('(')+1:-1]; val='"0x'+v[-40:]+'"' if out_=='address' else ('true' if int(v,16) else 'false') if out_=='bool' else str(int(v,16))
        C.append(f'- id: second-{i}\n  call: "{a}"\n  fn: "{fn}"\n'+(f'  args: {json.dumps(args)}\n' if args else '')+f'  is: {val}\n  says: "{says}"\n  for: [{E}, notes]'); print('  ',f[:28],says,val)
    to,d,fr,says=power(b); r=ca(to,d,fr); assert r.get('result') is not None,(f,r); r2=ca(to,d,ST_); assert 'error' in r2
    C.append(f'- id: second-power\n  call: "{to}"\n  from: "{fr}"\n  data: "{d}"\n  is: "{r["result"]}"\n  says: "{says}"\n  for: [{E}, notes]'); C.append(f'- id: second-stranger\n  call: "{to}"\n  from: "{ST_}"\n  data: "{d}"\n  reverts: true\n  says: "nobody else can"\n  for: [notes]'); C.append(f'- id: second-run\n  ref: "{REF}{out}"\n  says: "the run on a fork: the forged owner keys take what the contract holds"\n  for: [{E}, notes]')
    s=s.replace('\nchecks:\n','\nchecks:\n'+'\n'.join(C)+'\n',1) if s.index('\nchecks:\n')>s.index('\nsources:\n') else re.sub(r'\n+sources:\n','\n'+'\n'.join(C)+'\nsources:\n',s,count=1)
    i=s.index('\n## Reviewer notes'); body=s[:i].rstrip(); s=body+(' '+bullet if append else '\n- '+bullet)+'\n'+s[i:]
    if 'related: []' in s: s=s.replace('related: []',f'related: [{sid}]',1)
    elif re.search(r'^related: \[',s,re.M): s=re.sub(r'^related: \[',f'related: [{sid}, ',s,count=1,flags=re.M)
    else: s=re.sub(r'^related:\n',f'related:\n- {sid}\n',s,count=1,flags=re.M)
    s=s.rstrip()+f'\n- 2026-12-30: a second route added (#209): the forged owners of Safe {safe[:10]} reach the same money. Rating unchanged: {why}\n'
    n_=len(s[s.index('## Reviewer notes')+17:].strip())
    for l in (r'- eth_getCode at block.*\n',r'- EIP-1967, EIP-1822.*\n',r'- not a proxy: .*\n',r'- owner\(\) and admin\(\) at.*\n',r'- Sourcify.*\n',r'- Header facts:.*\n'):
        if len(s[s.index('## Reviewer notes')+17:].strip())>3000: s=re.sub('^'+l,'',s,flags=re.M)
    open(p,'w').write(s); print(f,'evidence',len(re.sub(r'\]\([^)]*\)','',s[:s.index('## Reviewer')].rstrip().split('\n- ')[-1])),'notes',len(s[s.index('## Reviewer notes')+17:].strip()),flush=True)
IM_=lambda a,b:'0x'+rpc('eth_getStorageAt',[a,'0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc',b])['result'][-40:]
def pu(PA,a,fr,v5,who):
    def f(b):
        im=IM_(a,b) if IM_(a,b)!='0x'+'0'*40 else '0x'+rpc('eth_call',[{'to':PA,'data':ad(a,s='204e1c7a')},b])['result'][-40:]
        d='0x'+(sel('upgradeAndCall(address,address,bytes)')+encode(['address','address','bytes'],[a,im,b''])).hex() if v5 else ad(a,im,s='99a88ec4'); return PA,d,fr,who
    return f
def g_ethena():
    S='0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862'; T='0xe8dc0fab349ea169283c48ccfd09d797e6db7c94'; L=f'[Safe]({ES}{S})'; sid='gnosissafe-3b0aaf6e-admin-owner-keys'; R=lambda a:[(a,'owner()(address)',[],'the timelock owns this contract'),(T,'hasRole(bytes32,address)(bool)',[PRO,S],'the Safe orders what the timelock does'),(T,'getMinDelay()(uint256)',[],'an order waits a day, in seconds')]
    A,V,M='0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34','0x9d39a5de30e57443bff2a8307a4256c8797a3497','0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'; h=lambda d:'0x'+bytes(d).hex()
    edit('usdeoftadapter-5d3a1ff2-dvn-escrow',S,sid,5,R(A),lambda b:(A,h(cd('setPeer(uint32,bytes32)',30110,bytes(12)+bytes.fromhex(AT[2:]))),T,'the timelock can make another account the sender the adapter trusts'),f"A second route: forged owner keys of the {L} behind the adapter's timelock make it trust a false sender, after a day or more.",'ethena.txt','the owners can swap their keys.')
    edit('stakedusdev2-9d39a5de-permit-signature',S,sid,5,R(V),lambda b:(V,h(cd('grantRole(bytes32,address)',keccak(text='BLACKLIST_MANAGER_ROLE'),T)),T,'the timelock can take the role that freezes holders'),f"A second route: forged owner keys of the {L} behind the vault's timelock freeze holders and move their shares, after a day or more.",'ethena.txt','the permit cannot change, whoever holds the timelock.')
    edit('ethenaminting-e3490297-minting-order-sig',S,sid,5,R(M),lambda b:(M,h(cd('addCustodianAddress(address)',AT)),T,'the timelock can name a new custodian for the collateral'),f"A second route: forged owner keys of the {L} behind its timelock name a new custodian, after a day or more.",'ethena.txt','Ethena can still deploy a new minter, and the owners can swap their keys.',True)
def g_usdt0():
    S='0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8'; P='0x4de7096b2131e84fd6b2042ad8cd9b4e43f728fc'; A='0x6c96de32cea08842dcc4058c14d3aaad7fa41dee'
    edit('oadapterupgradeable-6c96de32-dvn-escrow',S,'safe-4dff9b5b-admin-owner-keys',3,[(P,'owner()(address)',[],"the adapter's proxy admin obeys the Safe")],pu(P,A,S,False,"the Safe can replace the adapter's code at once"),f"A second route: three forged owner keys of [the Safe]({ES}{S}) that can replace the adapter's code take the USDT at once.",'ten-largest.txt','the owners can swap their keys.')
def g_compound():
    S='0x8baccca3e83843555867b3865d7689d099406567'; TC='0xefed08b791423c7d7937507cf840e86a7ddc11c1'; T='0x6d903f6003cca6255d85cca4d3b5e5146dc33925'; P='0x6eab7c2e26333037754c5eb53230cc15f2fa6ff0'
    for a in('0xc3d688b66703497daa19211eedff47f25384cdc3','0x3afdc9bca9213a35503b077a6072f3d0d5ab0840','0xa17581a9e3356d9a858b789d68b4d866e593ae94'):
        edit(f'cometwithextendedassetlist-{a[2:10]}-oracle-committee-price',S,'safe-8baccca3-admin-owner-keys',5,[(P,'owner()(address)',[],"the market's proxy admin obeys the second timelock"),(T,'admin()(address)',[],'the second timelock obeys the first'),(TC,'hasRole(bytes32,address)(bool)',[PRO,S],'the Safe orders what the first timelock does')],pu(P,a,T,False,"the second timelock can replace the market's code"),f"A second route: five forged owner keys of [the Safe]({ES}{S}) that orders Compound's upgrades replace the market's code after three days.",'ten-largest.txt','the owners can swap their keys.')
def g_lighter():
    S='0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2'; G='0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'; z='0x'+'0'*40; A='0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
    def pw(b):
        L_=[]
        while True:
            r=rpc('eth_call',[{'to':G,'data':'0x'+bytes(cd('managedContracts(uint256)',len(L_))).hex()},b])
            if len(r.get('result') or '')<66: break
            L_.append('0x'+r['result'][-40:])
        im='0x'+rpc('eth_call',[{'to':A,'data':'0x'+bytes(sel('getTarget()')).hex()},b]).get('result','0x'+'0'*64)[-40:]; im=im if int(im,16) else IM[A]
        return G,'0x'+bytes(cd('startUpgrade(address[])',[im if x==A else z for x in L_])).hex(),S,'the Safe can start an upgrade of the escrow'
    R=[(G,'getMaster()(address)',[],"the escrow's upgrade contract obeys the Safe"),(G,'approvedUpgradeNoticePeriod()(uint256)',[],'an upgrade waits three weeks, in seconds')]
    if len(sys.argv)<4: edit('zklighter-3b4d794a-plonk-proof-release',S,'safe-97a90ec9-admin-owner-keys',3,R,pw,f"A second route: three forged owner keys of [the Safe]({ES}{S}) behind upgrades replace the code after three weeks.",'ten-largest.txt','the owners can swap their keys.',True)
    edit('contract-3b4d794a-blob-kzg-opening',S,'safe-97a90ec9-admin-owner-keys',3,R,pw,"Three forged keys of its owners replace the code after three weeks.",'ten-largest.txt','the owners can swap their keys.',True)
def g_etherfi():
    S='0xcdd57d11476c22d265722f68390b036f3da48c21'; T='0x9f26d4c958fd811a1f59b01b86be7dffc9d20761'; P='0xa9e9bbf04f95688d7fd82036f83544630e463cac'; A='0xcd2eb13d6831d4602d80e5db9230a57596cdca63'
    edit('etherfioftadapterupgradeable-cd2eb13d-dvn-escrow',S,'gnosissafe-cdd57d11-admin-owner-keys',6,[(P,'owner()(address)',[],"the adapter's proxy admin obeys the timelock"),(T,'hasRole(bytes32,address)(bool)',[PRO,S],'the Safe orders what the timelock does'),(T,'getMinDelay()(uint256)',[],'an order waits ten days, in seconds')],pu(P,A,T,True,"the timelock can replace the adapter's code"),f"A second route: six forged owner keys of [the Safe]({ES}{S}) that orders upgrades replace the adapter's code after ten days.",'ten-largest.txt','the owners can swap their keys.')
def g_mantle():
    S='0x4e59e778a0fb77fbb305637435c62faed9aed40f'; P='0xca35f8338054739d138884685e08b39ee2217794'
    for f,a in(('optimismportal-c54cb229-snark-proof-release','0xc54cb22944f2be476e02decfcd7e3e7d3e15a8fb'),('l1standardbridge-95fc37a2-snark-proof-release','0x95fc37a27a2f68e3a647cdc081f0a89bb47c3012')):
        edit(f,S,'gnosissafe-4e59e778-admin-owner-keys',6,[(P,'owner()(address)',[],'the proxy admin obeys the same Safe')],pu(P,a,S,False,"the Safe can replace this contract's code at once"),"Six forged keys can also replace this code at once.",'ten-largest.txt','the owners can swap their keys.',True)
def g_aster():
    S='0x1fe3fe2ddd19ab58b0c56054a5af217afb27ecea'; A='0x604dd02d620633ae427888d41bfd15e38483736e'; AR='0x'+bytes(keccak(text='ADMIN_ROLE')).hex()
    edit('astherusvault-604dd02d-validator-quorum-withdrawal',S,'gnosissafe-1fe3fe2d-admin-owner-keys',4,[(A,'hasRole(bytes32,address)(bool)',[AR,S],'the Safe holds the role that registers validators')],lambda b:(A,'0x'+bytes(cd('addValidator((address,uint256)[])',[(AT,100)])).hex(),S,'the Safe can register a validator of its choice at once, on the path unused today'),"It can also register validators at once, so four forged keys skip the wait.",'aster.txt',"it rests on the upgrade that fixes the signers, which stays open, not on the timelock's wait.",True)
OWN='the owners can swap their keys.'; h_=lambda d:'0x'+bytes(d).hex()
def g_aggl():
    S='0x242dae44f5d8fb54b198d03a94da45b5a4413e21'; T='0xef1462451c30ea7ad8555386226059fe837ca4ef'; P='0x0f99738b2fc14d77308337f3e2596b63ae7bcc4a'; A='0x2a3dd3eb832af982ec71669e178424b10dca2ede'
    edit('agglayerbridge-2a3dd3eb-snark-proof-release',S,'gnosissafe-242dae44-admin-owner-keys',5,[(P,'owner()(address)',[],"the bridge's proxy admin obeys the timelock"),(T,'hasRole(bytes32,address)(bool)',[PRO,S],'the Safe orders what the timelock does'),(T,'getMinDelay()(uint256)',[],'an order waits three days, in seconds')],pu(P,A,T,False,"the timelock can replace the bridge's code"),"Five forged keys of its upgrade Safe replace the code after three days.",'with-wait.txt',OWN,True)
def g_compinst():
    S='0x76a07f14b53a205000d010af6cf96d4a41638629'; P='0x362739f84ffe4e5f06395301617a90f62ee1f4cf'; A='0x207158a267cbd2598bb3d611d8cbdee2709f2f8c'
    edit('cometwithextendedassetlist-207158a2-allow-by-sig',S,'safe-76a07f14-admin-owner-keys',4,[(P,'owner()(address)',[],"the market's proxy admin obeys the Safe")],pu(P,A,S,False,"the Safe can replace the market's code at once"),f"A second route: four forged owner keys of [the Safe]({ES}{S}) that can replace the market's code take its funds at once.",'no-wait.txt',OWN)
def g_omni():
    S='0x2468603819bf09ed3fb6f3efeff24b1955f3cde1'; A='0xe00c629afaccb0510995a2b95560e446a24c85b9'
    edit('omnibridge-e00c629a-operator-key',S,'gnosissafe-24686038-admin-owner-keys',3,[(A,'hasRole(bytes32,address)(bool)',['0x'+'0'*64,S],'the Safe holds the admin role of the escrow')],lambda b:(A,h_(bytes(sel('upgradeToAndCall(address,bytes)'))+encode(['address','bytes'],[IM_(A,b),b''])),S,"the Safe can replace the escrow's code at once"),"Three forged keys of that Safe's owners replace the code at once too.",'no-wait.txt',OWN,True)
def g_gnosis():
    S='0x42f38ec5a75acec50054671233dfac9c0e7a3f6d'; S=next(k for k in json.load(open(O+'reach.json')) if k.startswith('0x42f38ec5'))
    for a in('0x4aa42145aa6ebf72e164c9bbc74fbd3788045016','0x88ad09518695c6c3712ac10a214be5109a655671'):
        def pw(b,a=a):
            v=int(rpc('eth_call',[{'to':a,'data':h_(sel('version()'))},b])['result'],16); return a,h_(cd('upgradeTo(uint256,address)',v+1,M3)),S,"the Safe can replace the bridge's code at once"
        edit(f'eternalstorageproxy-{a[2:10]}-validator-signatures',S,'gnosissafe-42f38ec5-admin-owner-keys',8,[(a,'upgradeabilityOwner()(address)',[],'the bridge obeys the Safe')],pw,("Eight forged keys of its upgrade Safe replace the code at once." if a.startswith('0x88') else f"A second route: eight forged owner keys of [the Safe]({ES}{S}) that can replace the bridge's code take its funds at once."),'no-wait.txt',OWN,a.startswith('0x88'))
def g_linea():
    S='0x892bb7eed71efb060ab90140e7825d8127991dd3'; A='0xd19d4b5d358258f05d7b411e21a1460d11b0876f'; g=h_(cd('grantRole(bytes32,address)',keccak(text='SET_YIELD_MANAGER_ROLE'),S))
    for f in('snark-proof-release','blob-kzg-opening'): edit('linearollup-d19d4b5d-'+f,S,'safe-892bb7ee-admin-owner-keys',5,[(A,'hasRole(bytes32,address)(bool)',['0x'+'0'*64,S],'the Safe holds the admin role of the rollup')],lambda b:(A,g,S,'the Safe can give itself any role of the rollup at once'),"Five forged keys of its admin Safe send out all the ETH at once.",'no-wait.txt',OWN,True)
if __name__=='__main__': globals()['g_'+sys.argv[2]]()
