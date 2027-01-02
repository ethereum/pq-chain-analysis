import json,sys,os,subprocess,urllib.request,time
sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/hold2'];os.chdir('/home/user/workspace/repo/.amp/in/orb-backup/hold2')
from price import mc,sel,u
from Crypto.Hash import keccak
kk=lambda s:'0x'+keccak.new(digest_bits=256,data=s.encode()).hexdigest()
def es(q):
    for _ in range(8):
        r=json.load(urllib.request.urlopen(urllib.request.Request('https://api.etherscan.io/v2/api?chainid=1&apikey='+os.environ['ETHERSCAN_API_KEY']+'&'+q,headers={'User-Agent':'x'})))
        if isinstance(r['result'],list): return r['result']
        time.sleep(1.2)
out=open('../frax/bor2.txt','w')
for p in ('0x78bb3aec3d855431bd9289fd98da13f9ebb7ef15','0x1c0c222989a37247d974937782cebc8bf4f25733'):
    A=set();n=0
    for sig,i in(('BorrowAsset(address,address,uint256,uint256)',1),('AddCollateral(address,address,uint256)',2)):
        st=0
        while 1:
            r=es(f'module=logs&action=getLogs&address={p}&topic0={kk(sig)}&fromBlock={st}&toBlock=26740000&page=1&offset=999');n+=len(r)
            A|={'0x'+x['topics'][i][26:] for x in r}
            if len(r)<999: break
            st=int(r[-1]['blockNumber'],16);time.sleep(.3)
    A=sorted(A);R=mc([(p,sel(f)+bytes(12)+bytes.fromhex(a[2:])) for a in A for f in('userCollateralBalance(address)','userBorrowShares(address)')],400);V=[(a,u(R[2*i]) or 0,u(R[2*i+1]) or 0) for i,a in enumerate(A)]
    print(p,n,len(A),'collateral',sum(v[1] for v in V)/1e18,'with debt over 1 unit',sum(1 for v in V if v[2]>1e18))
    for a,c,s in V:
        if c>1e15 and s>1e18: out.write(f'{p} {a} {c} {s}\n')
