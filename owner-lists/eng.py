from pqr import *
import re,yaml,subprocess
E='0x00f2b67b5a5ec2ff88b2be7d5a8d1a39d5929237'; SN=f.rpc('evm_snapshot',[])
s=subprocess.run(['git','-C','REPO','show','refs/tmp/p6473:triage/contract-00f2b67b-engine-key.md'],capture_output=True,text=True).stdout
h=yaml.safe_load(s.split('---\n')[1]); keys=['0x'+c['data'][34:74] for c in h['checks'] if c['id'].startswith('wl')]; drop=[c for c in h['checks'] if c['id']=='drop-key'][0]; print('keys',len(set(keys)),'drop calldata',drop['data'][:10],drop['data'][10:],drop['from'])
keys=sorted(set(keys)); add=lambda k:(E,'0x79a9ce36'+w(int(k,16)).hex()+w(0).hex()); rem=lambda k:(E,'0xc23c033c'+w(int(k,16)).hex()+w(0).hex()); wl=lambda k:I(f.call(E,'0x1d8794e0'+w(int(k,16)).hex()+w(0).hex()))
U=Account.from_key(w(0xA77AC)); ADV=Account.from_key(w(0xBAD0))
def batch(user,units,k,nonce=1):
    v=lambda h,kk:(lambda z:w(z.r)+w(z.s)+bytes([z.v-27]))(Account.unsafe_sign_hash(pre(h),kk.key))
    rec=(0).to_bytes(2,'big')+units.to_bytes(8,'big')+nonce.to_bytes(4,'big')+bx(user.address); d=rec+v(keccak(b'\0'+rec),user)
    return (E,'0x2091d079'+encode(['bytes','address','bytes'],[d,k.address,v(keccak(b'\0'+d+bx(k.address)),k)]).hex())
try:
    O=Own(); ow=ownr(E); print('owner',ow,'transfer',own(E,ow,O.a)); print('stranger lists a key',why(f.tx(ANY,*add(K1.address))))
    print('old keys off',O.go([rem(k) for k in keys]),[wl(k) for k in keys])
    f.rpc('anvil_setBalance',[U.address,hex(10**18)]); u=10**9; L=lambda who:[add(K1.address),batch(who,u,K1),rem(K1.address)]
    print('receiver changed',O.go(L(U),forge=L(ADV))); print('key before its use',why(f.tx(ANY,*batch(ADV,u,K1))))
    print('pool credits the user',O.go(L(U)),O.gas); print('key after it',why(f.tx(ANY,*batch(ADV,u,K1))),'listed',wl(K1.address))
    a=U.address; print('exit started',why(f.tx(a,E,'0x5b3a48bb'+w(int(a,16)).hex()))); print('too early',why(f.tx(a,E,'0x929a0be6'+w(int(a,16)).hex()+w(0).hex())))
    d='0x929a0be6'+w(int(a,16)).hex()+w(0).hex(); bn=I(f.rpc('eth_blockNumber',[]))
    probe='0x'+(b'\x36\x60\x05\x57\x00\x5b').hex()  # an account that takes money when called without data
    for dn in(100,34400,34500): 
        r=f.rpc('eth_call',[{'from':a,'to':E,'data':d},'latest',{},{'number':hex(bn+dn)}]); print('exit',dn,'blocks later, no signature:',str(r)[:120])
    from eth_utils import keccak as kk
    tr=f.rpc('debug_traceCall',[{'from':a,'to':E,'data':d,'gas':'0x7a120'},'latest',{'tracer':'callTracer','blockOverrides':{'number':hex(bn+34500)}}]); print('pays',[(c['to'],int(c['value'],16)/1e18) for c in tr.get('calls',[]) if int(c.get('value','0x0'),16)] if isinstance(tr,dict) and 'type' in tr else str(tr)[:200])
finally: print('back',f.rpc('evm_revert',[SN]))
