from run2 import *
D=json.load(open(O+'facts.json'))['delay']; Z=b'\0'*32; PR=keccak(text='PROPOSER_ROLE'); EX=keccak(text='EXECUTOR_ROLE'); done=set()
for m,t in R.items():
    for a,(p,k) in t.items():
        for x,l in zip(p,k[1:]):
            if l in('proposer role','timelock admin role') and x in D and (m,x) not in done and x==p[-1]:
                done.add((m,x)); d=max(D[x].values()); S=cd('schedule(address,uint256,bytes,bytes32,bytes32,uint256)',a,0,b'',Z,Z,d)
                r=multi(m,[(x,S)]); print(m[:10],x[:10],d/3600,'schedule',r if not isinstance(r,list) else r[0][0],flush=True)
                if isinstance(r,list) and not r[0][0]:
                    r=multi(m,[(x,cd('grantRole(bytes32,address)',PR,m)),(x,S)]); print('   grant proposer, schedule',[y[0] for y in r] if isinstance(r,list) else r,flush=True)
