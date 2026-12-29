import sys,json,time; sys.path.insert(0,'ENGINE_DIR')
from eng import *
H=lambda s:'0x'+keccak.new(digest_bits=256,data=s.encode()).hexdigest()
U='(uint64,uint8,uint8,uint8,address[],address[])'; RL='(address,uint8,uint8,uint8,address[],address[])'
EV={'UlnConfigSet':H(f'UlnConfigSet(address,uint32,{U})'),'DefaultUlnConfigsSet':H(f'DefaultUlnConfigsSet((uint32,{U})[])'),'ReadLibConfigSet':H(f'ReadLibConfigSet(address,uint32,{RL})'),'DefaultReadLibConfigsSet':H(f'DefaultReadLibConfigsSet((uint32,{RL})[])')}
LIB={'ReceiveUln302':'0xc02ab410f0734efa3f14628780e6e695156024c2','ReceiveUln301':'0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc','SendUln302':'0xbb2ea70c9e858123480642cf96acbcce1372dce1','SendUln301':'0xd231084bfb234c107d3ee2b22f97f3346fdaf705','ReadLib1002':'0x74f55bc2a79a27a0bf1d1a35db5d0fc36b9fdb9d'}
D={'dvn-3d68029e':None,'dvn-7cae7e3e':None,'dvn-a1c89b61':None,'dvn-1e129c36':None}
import glob,re
for d in D:
    f=glob.glob(f'CARDS_DIR/*/{d}-*')[0]; D[d]=re.search(r"address: '?\"?0x([0-9a-f]{40})",open(f).read())[1]
END=26700000; res={}
for ln,la in LIB.items():
    for en,t in EV.items():
        b=0; n=0; seen=set(); hit=[]
        while b<=END:
            for i in range(8):
                x=es(module='logs',action='getLogs',address=la,fromBlock=b,toBlock=END,topic0=t,page=1,offset=1000)
                if isinstance(x,list): break
                if 'No records' in str(x): x=[]; break
                time.sleep(2)
            else: print('GAP',ln,en,b,str(x)[:100],flush=True); break
            new=[l for l in x if (l['transactionHash'],l['logIndex']) not in seen]
            for l in new:
                seen.add((l['transactionHash'],l['logIndex']))
                for d,a in D.items():
                    if a in l['data'].lower(): hit.append((d,int(l['blockNumber'],16),l['transactionHash'],l['data'][26:66] if en.endswith('ConfigSet') else 'default',int(l['data'][66:130],16) if en.endswith('ConfigSet') else 0))
            if len(x)<1000: break
            nb=int(x[-1]['blockNumber'],16)
            if nb==b and not new: b=nb+1; print('FULLBLOCK',ln,b,flush=True)
            else: b=nb
        res[f'{ln}/{en}']=dict(logs=len(seen),hits=hit); print(ln,en,len(seen),hit[:12],flush=True)
json.dump(dict(end=END,topics=EV,libs=LIB,dvns=D,res=res),open('OUT_DIR/uln.json','w'),indent=1); print('UDONE',flush=True)
