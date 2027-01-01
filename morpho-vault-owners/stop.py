# Which orders of a MetaMorpho owner wait, and which of them the guardian can cancel. Mainnet fork at block 26,738,500.
import sys,re; sys.path[:0]=['.','../derive-pause']  # fk.py: a small wrapper around anvil
from fk import *
from eth_abi import decode as dec
MO='0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb'; IRM='0x870ac11d48b15db9a138cf899d20f13f79ba00bc'; A='0x00000000000000000000000000000000000a77ac'; Z='0x'+'0'*40; DAY=86400
say=lambda *x:print(*x,flush=True)
def ok(r): return bool(r.get('ok'))
def why(r):
    x=str(r.get('why') or r); m=re.search(r"0x([0-9a-f]{8})(?![0-9a-f]{60})",x); return (ERR.get(m[1]) if m else None) or x[:160]
ERR={keccak(text=e+'()')[:4].hex():e for e in ('TimelockNotElapsed','NoPendingValue','AlreadyPending','NotOwner','NotGuardianRole','NotCuratorRole','AlreadySet','AboveMaxTimelock','BelowMinTimelock')}
MP='(address,address,address,address,uint256)'
def num(f,a,s,x=()): return int(f.sc(a,s,x),16)
def adr(f,a,s,x=()): return '0x'+f.sc(a,s,x)[-40:]
def warp(f,n): f.rpc('evm_increaseTime',[n]); f.rpc('evm_mine',[])
def junk(f,n):
    """a token that pays any transfer and a price of 1e36: code that answers 1e36 to everything"""
    a='0x'+f'{0xbad00000+n:040x}'; f.rpc('anvil_setCode',[a,'0x'+'7f'+w(10**36).hex()+'60005260206000f3']); return a
def market(f,asset,n):
    j=junk(f,n); m=(asset,j,j,IRM,86*10**16); r=f.tx(A,MO,cd('createMarket('+MP+')',(m,))); assert ok(r),why(r); return m,keccak(encode(['address','address','address','address','uint256'],m))
def start(f,S,V):
    """the owners' approvals are given from the owner Safe's own address, which stands for forged signatures"""
    for s,x in (('setCurator(address)',(A,)),('setIsAllocator(address,bool)',(A,True))): r=f.tx(S,V,cd(s,x)); assert ok(r),why(r)
def orders(f,S,V):
    g=adr(f,V,'guardian()'); t=num(f,V,'timelock()'); asset=adr(f,V,'asset()'); say('vault',V,'guardian',g,'wait',t//DAY,'days')
    start(f,S,V); say('  new curator and allocator: at once')
    r=f.tx(S,V,cd('submitGuardian(address)',(A,))); say('  replace the guardian: ordered',ok(r)); r=f.tx(A,V,cd('acceptGuardian()')); say('    accepted before the wait:',ok(r) or why(r))
    r=f.tx(g,V,cd('revokePendingGuardian()')); say('    the old guardian cancels it:',ok(r) or why(r)); 
    r=f.tx(S,V,cd('submitGuardian(address)',(Z,))); r=f.tx(A,V,cd('acceptGuardian()')); say('  remove the guardian, before the wait:',ok(r) or why(r)); f.tx(g,V,cd('revokePendingGuardian()'))
    r=f.tx(S,V,cd('submitTimelock(uint256)',(DAY,))); 
    if ok(r): r=f.tx(A,V,cd('acceptTimelock()')); say('  shorten the wait, before the wait:',ok(r) or why(r)); r=f.tx(g,V,cd('revokePendingTimelock()')); say('    the guardian cancels it:',ok(r) or why(r))
    r=f.tx(S,V,cd('submitTimelock(uint256)',(14*DAY,))); say('  lengthen the wait to 14 days: at once',ok(r) or why(r)); sn=None
    r1=f.tx(S,V,cd('setFeeRecipient(address)',(A,))); r2=f.tx(S,V,cd('setFee(uint256)',(5*10**17,))); say('  half of all later interest to the attacker: at once',ok(r1) and ok(r2) or why(r2))
    r=f.tx(A,V,cd('setSupplyQueue(bytes32[])',([],))); say('  stop new deposits: at once',ok(r) or why(r))
def caps(f,S,V,n=5):
    g=adr(f,V,'guardian()'); t=num(f,V,'timelock()'); asset=adr(f,V,'asset()'); start(f,S,V); M=[market(f,asset,i) for i in range(n)]
    for m,i in M: r=f.tx(A,V,cd('submitCap('+MP+',uint256)',(m,2**184-1))); assert ok(r),why(r)
    r=f.tx(g,V,cd('revokePendingCap(bytes32)',(M[0][1],))); say(f'  {n} caps for markets of his own; the guardian cancels the first:',ok(r))
    r=f.tx(A,V,cd('submitCap('+MP+',uint256)',(M[0][0],2**184-1))); say('  he orders the cancelled one again at once:',ok(r)); warp(f,t+1)
    say('  after the wait the other',n-1,'pass:',[ok(f.tx(A,V,cd('acceptCap('+MP+')',(m,)))) for m,_ in M[1:]])
if __name__=='__main__':
    # stop.py <owner Safe> <vault> [<vault> ...]
    f=Fork(26738500,8655); S=sys.argv[1]
    try:
        say('=== owner Safe',S)
        for V in sys.argv[2:]:
            for fn in (orders,caps):
                sn=f.rpc('evm_snapshot',[]); fn(f,S,V); f.rpc('evm_revert',[sn])
    finally: print('END'); f.close()
