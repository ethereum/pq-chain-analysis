from hf import *
import hf
DAI='0x6b175474e89094c44da98b954eedeac495271d0f'; OW='0x73d7297753f47414a436c1b4123c5113917a496d'
S=f.rpc('evm_snapshot',[])
try:
  for cid,R in (('contract-a461d036-signer-quorum','0x250ba4e73a365cefdd170a2b1ff9fc03097d64f3'),('contract-d333998d-signer-quorum','0x8932fe7726c1ee743f662f485c3e5a5d1d595f71')):
    s1=f.rpc('evm_snapshot',[]); y=yam(cid); want=y['contract']['address']; rr=next(c for c in y['checks'] if c['id']=='remote-dai-56'); tid=bytes.fromhex(rr['args'][0].removeprefix('0x')); snd=bytes.fromhex(f.sc(R,'remoteRouters(bytes32,uint32)',(tid,56))[2:]); lim=I(f.sc(R,'getTokenDailyLimitState(bytes32)',(tid,))[:66]); sd=int(f.sc(R,'getTokenDecimalsConfig(bytes32)',(tid,))[130:194],16); u=10**(18-sd)
    body=lambda amt,to=ME:w(1)+tid+w32(to)+w(amt//u); H=B(DAI,R); mb=mbx(R); print('==',cid,'mailbox',mb,'holds',H/1e18,'limit',lim/1e18,'root',rootof(R,mb),'owner',ownr(mb),ownr(R))
    hf.PQA=None; m=build(R,56,snd,body(lim),want); print('path',[(x[0][:10],)+x[1:] for x in m[4]]); print('real validators',proc(*m[:3])); plant(m[3]); s2=f.rpc('evm_snapshot',[])
    print('BEFORE forged, one day limit:',proc(*m[:3]),B(DAI,ME)/1e18); m2=build(R,56,snd,body(H-lim),want,nonce=78); print('forged for the rest: ',proc(*m2[:3]),'claim booked',I(f.sc(R,'getPendingClaim(bytes32,address)',(tid,ME)))/1e18)
    P=dep(bc('PqIsm')+pk(0).hex()); print('owner setDefaultIsm',why(f.tx(OW,mb,cd('setDefaultIsm(address)',(P,))))); warp(86401); r=f.tx(ME,R,cd('claimPending(bytes32,address,uint256)',(tid,ME,lim))); print('a claim booked before the switch, next day:',why(r),B(DAI,ME)/1e18); f.tx(OW,R,cd('setPause(bool)',(True,))); warp(86401); print('  with the bridge paused:',why(f.tx(ME,R,cd('claimPending(bytes32,address,uint256)',(tid,ME,lim)))))
    f.rpc('evm_revert',[s2]); s2=f.rpc('evm_snapshot',[]); P=dep(bc('PqIsm')+pk(0).hex()); hf.PQA=P; print('stranger setDefaultIsm',why(f.tx(ANY,mb,cd('setDefaultIsm(address)',(P,))))); print('AFTER owner setDefaultIsm',why(f.tx(OW,mb,cd('setDefaultIsm(address)',(P,))))); print('same forged message',proc(*m[:3])); a=build(R,56,snd,body(lim),want); print('rebuilt forged message',proc(*a[:3]),[(x[0][:10],)+x[1:] for x in a[4]])
    a=build(R,56,snd,body(lim//2,'0x'+'c1'*20),want,legit=True); print('user message with a hash-based signature',proc(*a[:3]),B(DAI,'0x'+'c1'*20)/1e18); a=build(R,137,bytes.fromhex(f.sc(R,'remoteRouters(bytes32,uint32)',(tid,137))[2:]),body(lim//4,'0x'+'c2'*20),want); print('forged from Polygon',proc(*a[:3]))
    print('owner key alone, after the switch: back to the old module',why(f.tx(OW,mb,cd('setDefaultIsm(address)',(want,)))),'then forged',proc(*m[:3]),B(DAI,ME)/1e18); f.rpc('evm_revert',[s1])
finally: print('back',f.rpc('evm_revert',[S]))
