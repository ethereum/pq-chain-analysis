# Derive's withdrawal outbox: what a false proof does while payouts are paused. Mainnet fork at block 26,738,500.
import sys; sys.path.insert(0, '.')  # fk.py: a small wrapper around anvil
from fk import *
OB='0x7c743d79c9c595ce332314503d84cbbb4e85fa63'; APP='0xd330145c17fb6ef2a21acf1275ce683a305f58bb'; A='0x00000000000000000000000000000000000a77ac'; Z='0x'+'0'*40; VA='0x2e7df4faf35a1599979c7e764444e112d936ec42'
say=lambda *x:print(*x,flush=True); ok=lambda r:bool(r.get('ok')); why=lambda r:str(r.get('why') or r)[:170]
f=Fork(26738500,8656)
try:
    ASSET=sys.argv[1]; n=lambda a,s,x=():int(f.sc(a,s,x),16); ad=lambda a,s:'0x'+f.sc(a,s)[-40:]
    c=f.sc(OB,'assetConfig(address)',(ASSET,)); tok='0x'+c[2+64*2:2+64*3][-40:]; own=ad(OB,'owner()'); gu=ad(OB,'guardian()'); say('asset token',tok,'outbox owner',own,'guardian',gu,'paused',n(OB,'paused()'))
    b=lambda:n(tok,'balanceOf(address)',(A,))/1e6; say('vault holds',n(tok,'balanceOf(address)',(VA,))/1e6)
    W='executeWithdrawals((uint8,uint64,uint64,address,address,uint128)[])'; order=lambda k,amt:cd(W,([(0,2**60+k,1,ASSET,A,amt*10**6)],))
    q=lambda:n(OB,'queueLength(address,address)',(Z,Z)); PQ=lambda:f.tx(A,OB,cd('processQueue(address,address,uint256)',(Z,Z,50)))
    say('waiting before:',q()); r=f.tx(A,OB,order(0,5)); say('a stranger orders a payout:',ok(r) or why(r))
    r=f.tx(gu,OB,cd('pause()')); say('the guardian pauses:',ok(r) or why(r)); r=f.tx(A,OB,cd('unpause()')); say('a stranger unpauses:',ok(r) or why(r)); r=f.tx(APP,OB,cd('unpause()')); say('the app, which a false proof speaks through, unpauses:',ok(r) or why(r)); r=f.tx(gu,OB,cd('unpause()')); say('the guardian unpauses:',ok(r) or why(r))
    amt=60_000_000; r=f.tx(APP,OB,order(1,amt)); say(f'false proof while paused: the outbox accepts a withdrawal of {amt:,} USDC:',ok(r),'paid',b(),'waiting',q())
    r=PQ(); say('  paying the queue while paused:',ok(r) or why(r),'paid',b()); 
    f.rpc('evm_increaseTime',[30*86400]); f.rpc('evm_mine',[]); r=PQ(); say('  30 days later, still paused:',ok(r) or why(r),'paid',b())
    r=f.tx(own,OB,cd('unpause()')); say('the owner ends the pause:',ok(r) or why(r)); r=PQ(); say('  anyone pays the queue:',ok(r) or why(r),'the attacker has',b())
    for h in (1,24): f.rpc('evm_increaseTime',[3600*h]); f.rpc('evm_mine',[]); r=PQ(); say(f'  {h} hour(s) later:',ok(r) or why(r),'the attacker has',b(),'waiting',q())
finally: print('END'); f.close()
