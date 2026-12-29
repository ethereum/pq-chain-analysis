"""hasRole for everyone who could hold a role without a log: deployer, factory, owner, the contract, constructor addresses, every sender and address in its logs, times every role id known."""
import sys,json,re;sys.argv=['x','/tmp/x.out'];sys.path.insert(0,'../rotate')
import scan
from node import *
import safes_lib as S
b=26438999
NM='DEFAULT_ADMIN ADMIN ADMIN_ROLE COMMISSIONS_MANAGER OPERATOR_ROLE SIGNER_ROLE MANAGER_ROLE GOVERNOR_ROLE MINTER_ROLE UPGRADER_ROLE PAUSER_ROLE GUARDIAN_ROLE NAV_REPORTER_ROLE REPORTER_ROLE KYC_OPERATOR_ROLE FEE_OPERATOR_ROLE SUBMITTER_ROLE EXTENSION_ADMIN_ROLE EMERGENCY_ROLE TREASURY_ROLE OWNER_ROLE AUTH_MASTER_ROLE AUTH_MANAGER_ROLE VAULT_TRUSTEE_ROLE TRUSTEE_ROLE VAULT_MASTER_ROLE'.split()
for a in ['0x2d5a000e4c2fb1843ffab1fe94767d0fb45f179d','0x4537c4e320fe890144a07748e035a2be8e4a3441','0xf2f8dfd9bbc1ad2a78447a0196dec84e3397737b','0x99e1195fae31f0be95d79832c59adfe2d07f81ea','0x531681815b69c1e9131b7419dbb7d91632cc8bbd']:
    c=scan.es(f'module=contract&action=getcontractcreation&contractaddresses={a}')[0];W={a:'itself',c['contractCreator'].lower():'deployer'}
    if c.get('contractFactory'): W[c['contractFactory'].lower()]='factory'
    t=rpc('eth_getTransactionByHash',[c['txHash']]);W[t['from']]='tx sender'
    if t['to']: W[t['to']]='tx to'
    for q in re.findall(r'(?=0{24}([0-9a-f]{40}))',t['input'][-4000:]):
        if int(q,16)>>120: W.setdefault('0x'+q,'constructor data')
    for q in re.findall(r'73([0-9a-f]{40})',rpc('eth_getCode',[a,hex(b)])): W.setdefault('0x'+q,'in code')
    for s in('asc','desc'):
        T=scan.es(f'module=account&action=txlist&address={a}&page=1&offset=1000&sort={s}')
        for q in T if isinstance(T,list) else []: W.setdefault(q['from'],'sender')
    L=scan.es(f'module=logs&action=getLogs&address={a}&fromBlock=0&toBlock=26732540&page=1&offset=1000');R=set()
    for l in L if isinstance(L,list) else []:
        for q in l['topics'][1:]+[l['data'][2:][i:i+64] for i in range(0,min(len(l['data']),600),64)]:
            q=q.removeprefix('0x')
            if len(q)==64:
                if int(q,16)>>120 and int(q,16)<2**160: W.setdefault('0x'+q[-40:],'log')
                elif int(q,16)>>200: R.add(q)
    D=scan.src(a)
    for x in D['abi']:
        if x.get('type')=='function' and not x['inputs'] and x.get('outputs') and x['outputs'][0]['type']=='bytes32':
            r=multi([(a,sel(x['name']+'()'))],b)[0]
            if r[0]: R.add(r[1].hex())
    R|={keccak(text=n).hex().removeprefix('0x') for n in NM}|{'0'*64}
    if a.startswith('0x4537'):
        for s in re.findall(r'63([0-9a-f]{8})14',rpc('eth_getCode',[a,hex(b)])):
            r=multi([(a,s)],b)[0]
            if r[0] and len(r[1])==32 and int.from_bytes(r[1],'big')>>200: R.add(r[1].hex())
    R=sorted(R);H=list(W);q=[(a,'91d14854'+r+'0'*24+w[2:]) for r in R for w in H];z=multi(q,b);z2=multi(q,26732540)
    hit=lambda z:[(q[i][1][8:16],'0x'+q[i][1][-40:],W['0x'+q[i][1][-40:]]) for i,x in enumerate(z) if x[0] and x[1] and int.from_bytes(x[1],'big')==1]
    print(a,'roles',len(R),'addresses',len(H),{v:k[:10] for k,v in W.items() if v in('deployer','factory','tx sender','tx to')},'HOLD at block',hit(z),'| now',hit(z2),flush=True)
