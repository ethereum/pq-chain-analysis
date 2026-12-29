import sys;_n=sys.argv[1:];sys.argv=['cr','lib']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/cr.py').read())
w=full['ab5ff3bc'];r=rpc('eth_getTransactionReceipt',['0x46f3fa4ada77073a13a84337f5a96e7c02f1704f4c836e5e3187ae9c672bfbc3'])
L=[l for l in r['logs'] if l['address']==w and l['topics'][0].startswith('0xc5a56e40')][0]
seed,oh,ti,to_,ai,mo,fee=decode(['bytes32','bytes32','bytes32','bytes32','uint256','uint256','uint256'],a_(L['data']));dst=int(L['topics'][1],16);tr_,rc=a_(L['topics'][2]),a_(L['topics'][3])
O=(seed,tr_,rc,ti,to_,ai,mo,1,dst,fee);print('order',ai/1e6,'fee',fee/1e6,'chain',dst,'trader','0x'+tr_[12:].hex(),'status',ec(w,'0x'+cd('orderStatus(bytes32)',['bytes32'],[oh]).hex())[-1:],'available',int(get(w,'availableAssets()'),16)/1e6,'paused',get(w,'paused()')[-1:],'held',bal(U,w)/1e6)
OT='(bytes32,bytes32,bytes32,bytes32,bytes32,uint256,uint256,uint256,uint256,uint256)';T_='0x'+tr_[12:].hex()
assert ec(w,'0x'+cd(f'orderHash({OT})',[OT],[O]).hex())==('0x'+oh.hex())
ro=keccak(b'ORCHESTRATOR_ROLE');n=int(ec(w,'0x'+cd('getRoleMemberCount(bytes32)',['bytes32'],[ro]).hex()) if ec(w,'0x'+cd('getRoleMemberCount(bytes32)',['bytes32'],[ro]).hex())[:3]!='ERR' else '0x0',16);print('orchestrators',n)
slot=int.from_bytes(a_('0x02dd7bc7dec4dceedda775e58dd541e08a116c6c53815c0bd028192f7b626800'),'big')
def sd(A):
    out={}
    for base in (slot,):
        b=keccak(ro+W(base));out['0x'+keccak(pad(A[0])+b).hex()]=one
    return {w:{'stateDiff':out}}
dg=keccak(b'PREFIX_CANCEL_ORDER_HASH'+oh)
for d in (dg,ms(dg)):
    z=crun('Genius',"ab5ff3bc",U,X,lambda s:[(w,bytes.fromhex(sel(f'revertOrder({OT},bytes)'))+encode([OT,'bytes'],[O,s[0]]))],KEY[:1],sd,T_,dg=[d])
    if z['amt']:break
