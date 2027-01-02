src=open('/tmp/syn.py').read().split("C={'avax'")[0];exec(src)
T0='0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef';w='0x'+'0'*24+'d7d870220a28d01f2fe914f06f0418c8bbe7b261'
for n,u,h in(('arb','https://arb1.arbitrum.io/rpc','0x15066134fb7713518daac35d3736398b21c68c0ea05c9e852d12e9eb84337d5d'),('arb','https://arb1.arbitrum.io/rpc','0x0ff4de0dc0de6d401bc03262e0f9e183cd4947cf83d22a13e81c2a9a0969d25e'),('ftm','https://rpcapi.fantom.network','0xa7df40b9518b9c543419eb47ddded734593b4fc07a21c98bdd5bdc209e9d1ab2'),('ftm','https://rpcapi.fantom.network','0x1446ed1d588ae6fad9b23f6e79dfed213baffcfdf423a72096c1983dcbd01a8a')):
    t=r(u,'eth_getTransactionByHash',[h]);b=int(t['blockNumber'],16);ts=lambda x:int(r(u,'eth_getBlockByNumber',[hex(x),False])['timestamp'],16);sp=(ts(b)-ts(b-5000))/5000;N=int(7*86400/sp);st=9000;print('==',n,h[:12],'from',t['from'],'block',b,'blocks a week',N,flush=True);S={}
    for s in range(b,b-N,-st):
        try: R=r(u,'eth_getLogs',[{'fromBlock':hex(s-st+1),'toBlock':hex(s),'topics':[T0,None,w]}])
        except Exception as e: print('err',s,str(e)[:100],flush=True);continue
        for l in R:
            if len(l['topics'])!=3: continue
            k=(l['topics'][1][26:],l['address']);S.setdefault(k,[0,0,l['transactionHash']]);S[k][0]+=1;S[k][1]+=int(l['data'],16)
    for (f,tk),v in S.items():
        c=(len(r(u,'eth_getCode',['0x'+f,'latest']))-2)//2;
        if c==0: 
            d=int(r(u,'eth_call',[{'to':tk,'data':'0x313ce567'},'latest']) or '0x12',16);sy=bytes.fromhex(r(u,'eth_call',[{'to':tk,'data':'0x95d89b41'},'latest'])[2:]).decode('latin1').strip('\0 \x01\x02\x03\x04\x05\x06\x07\x08')[-14:];print('  plain',f,sy,v[0],v[1]/10**d,v[2],flush=True)
    print('  payers',len(S),'contracts',sum(1 for _ in S),flush=True)
