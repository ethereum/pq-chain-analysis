import run,subprocess,re,sys,json
from run import *
from eth_abi import encode
T='0x59c6995e998f97a5a0044966f0945389dc9e86dae88c7a8412f4603b6b78690d';TA='0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
def patch():
    for im in IM.values():
        c=rpc('eth_getCode',[im,'latest']);rpc('anvil_setCode',[im,c.replace(K[2:],TA[2:])])
def unpatch(o):
    for im,c in o.items(): rpc('anvil_setCode',[im,c])
def signed(a,frm,build):
    """build(sig) -> calldata; finds the digest the code recovers, signs it with the test key"""
    g=b'\x11'*64+b'\x1b'
    t=subprocess.run(['cast','call','--trace','--rpc-url',A,'--from',frm,a,'0x'+build(g)],capture_output=True,text=True);t=t.stdout+t.stderr
    m=re.search(r'recover\((0x[0-9a-f]{64})',t,re.I)
    if not m: return None,t[-900:]
    s=subprocess.run(['cast','wallet','sign','--no-hash','--private-key',T,m[1]],capture_output=True,text=True).stdout.strip()
    return build(bytes.fromhex(s[2:])),m[1]
xfer='a9059cbb'+D[2:].zfill(64)+f'{400*10**18:064x}'
ac=lambda n:(lambda s:'1fb75dbf'+encode(['address','uint256','bytes','uint256','uint256','bytes'],[UNI,0,bytes.fromhex(xfer),n,10**9,s]).hex())
if __name__=='__main__':
    o={im:rpc('eth_getCode',[im,'latest']) for im in IM.values()}
    for a,(adm,inv) in P.items():
        s0=rpc('evm_snapshot');b=ac(777);patch()
        d,h=signed(a,adm,b)
        if not d: print(a,'no digest',h);continue
        r=[]
        for w,f in(('admin',adm),('investor',inv),('stranger',S)):
            x=rpc('evm_snapshot');r.append((w,send(f,a,d),'UNI',bal(a),'to D',bal(D)));rpc('evm_revert',[x])
        unpatch(o);x=rpc('evm_snapshot');r.append(('real key, same call (another key signed)',send(adm,a,d),bal(a)))
        print(a,'state',st(a),r,flush=True);rpc('evm_revert',[s0]);unpatch(o)
