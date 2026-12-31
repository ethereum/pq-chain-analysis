# Lido: four forged guardian keys and the validator key of the next operator key in line send new ETH to a validator an attacker registered first
exec(open('dep_lib.py').read().replace('8678','8679').replace('Fork(BLK,','Fork(26737860,'))
L='0xae7ab96520de3a18e5e111b5eaab095312d7fe84'; Q='0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'; SR='0xfddf38947afb03c621c71b06c9c70bce73f12999'; NOR='0xda7de2ecddfccc6c3af10108db212acbbf9ea83f'; NM=b32('0x059e9c54cf92ba46cc39c6b4acd51d5116e9d49fabee6193530ea918b54be94a')
gi=lambda a,s,*x:int(f.sc(a,s,x),16); T3=k_('DepositedSigningKeysCountChanged(uint256,uint256)').hex(); K=[]
try:
    own='0x'+f.sc(Q,'getOwner()')[-40:]; print('block 26,737,860; guardian quorum',gi(Q,'getGuardianQuorum()'),'of',int(f.sc(Q,'getGuardians()')[66:130],16),'owner',own,'depositable',gi(L,'getDepositableEther()')/1e18,'keys that module 3 (community operators) takes now:',gi(SR,'getStakingModuleMaxDepositsCount(uint256,uint256)',3,256*10**18),flush=True)
    al=['0x'+f.sc(Q,'getGuardians()')[2+128+64*i:][24:64] for i in range(6)]; gd=sorted([a for a in al if a[2:6]!='e387'],key=lambda x:int(x,16))[:4]; ks=[EK.PrivateKey(k_(b'guardian%d'%i)) for i in range(4)]
    print('   the six guardians are contracts; each accepts the signature of its delegate:',[(g[:10],'0x'+f.sc(g,'getDelegate()')[-40:],'a plain account' if len(f.rpc('eth_getCode',['0x'+f.sc(g,'getDelegate()')[-40:],'latest']))<4 else 'a contract') for g in al])
    for g,k in zip(gd,ks): f.rpc('anvil_setStorageAt',[g,hex(0),'0x'+bytes(12).hex()+k.public_key.to_address()[2:]]); assert f.sc(g,'getDelegate()')[-40:]==k.public_key.to_address()[2:].lower()
    print('   the delegates of four guardians are swapped for test keys, in place of four forged ones')
    PX=b32(f.sc(Q,'ATTEST_MESSAGE_PREFIX()'))
    def dep(n=4,rt=None,who=ST):
        b=f.rpc('eth_getBlockByNumber',['latest',False]); bn=int(b['number'],16); bh=b32(b['hash']); rt=rt or root(); nc=gi(SR,'getStakingModuleNonce(uint256)',3); sg=[]
        for a,k in list(zip(gd,ks))[:n]:
            z=k.sign_msg_hash(k_(PX+bytes.fromhex(a[2:])+bn.to_bytes(32,'big')+bh+rt+(3).to_bytes(32,'big')+nc.to_bytes(32,'big'))); sg.append((a,z.r.to_bytes(32,'big')+z.s.to_bytes(32,'big')+bytes([z.v+27])))
        return f.tx(who,Q,cd('depositBufferedEther(uint256,bytes32,bytes32,uint256,uint256,(address,bytes)[])',(bn,bh,rt,3,nc,sg)),gas=28000000)
    sn=f.rpc('evm_snapshot',[]); x=dep(); assert x['ok'],why(x); n0=len(EV); note(x); first=EV[n0:]; del EV[n0:]; op=[(int(l['topics'][1],16),int(l['data'],16)) for l in x['logs'] if l['topics'][0][2:]==T3]; f.rpc('evm_revert',[sn]); print('   a trial run stakes on',len(first),'operator keys, by operators',[o for o,_ in op],flush=True)
    # which slot holds the first key
    pk0=first[0]['pubkey']; hit=None
    for o,c in op:
        for ix in range(c+2,max(c-40,-1),-1):
            of=int(k_(NM+o.to_bytes(32,'big')+ix.to_bytes(32,'big')).hex(),16)
            if b32(f.rpc('eth_getStorageAt',[NOR,hex(of),'latest']))==pk0[:32]: hit=(o,ix,of); break
        if hit: break
    print('   the first is key',hit[1],'of operator',hit[0]); r0=root(); pk=pre(21); pb=bytes(pk)
    f.rpc('anvil_setStorageAt',[NOR,hex(hit[2]),'0x'+pb[:32].hex()]); f.rpc('anvil_setStorageAt',[NOR,hex(hit[2]+1),'0x'+(pb[32:]+bytes(16)).hex()]); print('   that key is swapped for a test key, whose secret stands for the forged one; the attacker puts 1 ETH on it with his own withdrawal address')
    x=dep(3); print('   three guardians:',x['ok'] or why(x)); x=dep(4,r0); print('   four, signed before the attacker\'s deposit:',x['ok'] or why(x))
    n0=len(EV); x=dep(); note(x); print('   four guardians, sent by a stranger:',x['ok'] or why(x),'deposits',len(EV)-n0,'one of them 32 ETH to the attacker\'s key:',any(e['pubkey']==pb and e['amount']==32*G for e in EV[n0:]),flush=True); K.append(('Lido',pk))
    x=dep(); print('   again in the next block:',x['ok'] or why(x))
    beacon(K)
finally: print('END'); f.close()
