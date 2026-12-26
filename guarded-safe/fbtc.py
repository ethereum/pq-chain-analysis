exec(open(__file__.replace('fbtc.py','run.py')).read().split('def go(')[0].replace('N=26588000','N=26717000'))
import re
SAFE='0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9';GU='0x612c5267ac7c728092d564eb9d91e9ca4fdb3b21';M='0x80b534d4bb3d809fbda809dcb26d3f220634aed7'
Z='0x'+'00'*20; ROLE=bytes.fromhex('335f63726f7373636861696e'.ljust(64,'0'))
evm=pyrevm.EVM(fork_url='http://127.0.0.1:8546/s4338',fork_block=hex(N)); st={'t':T0,'n':N}
def env(d=0): st['t']+=d; evm.set_block_env(pyrevm.BlockEnv(number=st['n']+d//12,timestamp=st['t'],basefee=0,gas_limit=60000000))
env()
def call(fr,to,data,static=False):
    evm.set_balance(fr,10**19)
    try: return 'ok',bytes(evm.message_call(caller=fr,to=to,calldata=data,gas=5000000,is_static=static)).hex()
    except Exception as e: return 'REVERT',re.sub(r'(?:00){8,}','..',str(e))[:300]
ow=decode(['address[]'],bytes.fromhex(call(X,SAFE,S('getOwners()'),True)[1]))[0]
ow=[a for a in ow if rpc('eth_getCode',[a,hex(N)]) in('0x',None)]; print('owners without code',len(ow))
def has(r,a): return call(X,GU,S('hasRole(bytes32,address)')+encode(['bytes32','address'],[r,a]),True)[1][-1:]
PR,EX=[keccak(text='TIMELOCK_'+x) for x in('PROPOSER_ROLE','EXECUTOR_ROLE')]
for nm in('PROPOSER_ROLE()','EXECUTOR_ROLE()'):
    r=bytes.fromhex(call(X,GU,S(nm),True)[1]); print(nm,[a for a in list(ow)+[SAFE,'0x2f44bd2a54ac3fb20cd7783cf94334069641dac9','0x120266ac9f9b2841e4815b5302f1de2be2f5c8d5','0xb578dc847e3142a366cf57b409c00fac6f38727d','0xea6321d38a501c684246ba7a2eb43b680ac34bc7','0x51655876cce20a1267c06d327af60ef4b4c0055b'] if has(r,a)=='1'])
    if nm[0]=='E': exs=[a for a in list(ow)+['0xb578dc847e3142a366cf57b409c00fac6f38727d','0x51655876cce20a1267c06d327af60ef4b4c0055b','0x2f44bd2a54ac3fb20cd7783cf94334069641dac9'] if has(r,a)=='1']; op=has(r,Z)
T='(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,'; print('open executor',op)
def safe(to,data,ex):
    n=int(call(X,SAFE,S('nonce()'),True)[1],16)
    h=call(X,SAFE,S('getTransactionHash'+T+'uint256)')+encode(['address','uint256','bytes','uint8','uint256','uint256','uint256','address','address','uint256'],[to,0,data,0,0,0,0,Z,Z,n]),True)[1]
    sg=b''
    for o in sorted(ow)[:5]:
        q=call(o,SAFE,S('approveHash(bytes32)')+bytes.fromhex(h))
        if q[0]!='ok':print('  approve',q)
        sg+=bytes(12)+bytes.fromhex(o[2:])+bytes(32)+b'\x01'
    return call(ex,SAFE,S('execTransaction'+T+'bytes)')+encode(['address','uint256','bytes','uint8','uint256','uint256','uint256','address','address','bytes'],[to,0,data,0,0,0,0,Z,Z,sg]))
NEWH='0x'+'61'*20; OLD='0x3160b5308d7d7485fb4a1385c1062cd919c2c35d'
gr=S('grantRole(bytes32,address)')+ROLE+encode(['address'],[NEWH]); rv=S('revokeRole(bytes32,address)')+ROLE+encode(['address'],[OLD])
hr=lambda a:call(X,M,S('hasRole(bytes32,address)')+ROLE+encode(['address'],[a]),True)[1][-1:]
e=exs[0] if exs else X
print('grant at once',safe(M,gr,e)); print('revoke at once',safe(M,rv,ow[0]),'old still holds',hr(OLD))
print('Safe schedules',safe(GU,S('scheduleSimple(address,uint256,bytes,uint8)')+encode(['address','uint256','bytes','uint8'],[M,0,gr,0]),ow[0]))
env(259100); print('grant early',safe(M,gr,e)); env(200); print('grant after 3 days',safe(M,gr,e),'new holds',hr(NEWH))

EPT='0x1a44076050125825900e736c501f859c50fe728c'; cfg=bytes.fromhex('6dbd9f90000000000000000000000000f6a4c0cfd578ca944bc030b9c9645674df6da406000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d8000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000')
print('OFT setConfig at once',safe(EPT,cfg,e)); print('Safe schedules it',safe(GU,S('scheduleSimple(address,uint256,bytes,uint8)')+encode(['address','uint256','bytes','uint8'],[EPT,0,cfg,0]),ow[0]))
env(259300); print('OFT setConfig after 3 days',safe(EPT,cfg,e))
