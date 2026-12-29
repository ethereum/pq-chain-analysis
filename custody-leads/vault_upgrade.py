import sys,json,urllib.request; sys.path.insert(0,'.')  # q.py: keccak, encode and a node reader
from q import k,encode,decode,keccak
from eth_keys import keys
def L(m,*p):
    r=json.loads(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8599',json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=list(p))).encode(),{'content-type':'application/json'}),timeout=60).read()); return r['result'] if 'result' in r else r['error']
H=lambda b:keccak.new(digest_bits=256,data=b).digest(); m=lambda a,s:'0x'+H(bytes.fromhex(a[2:].rjust(64,'0'))+s.to_bytes(32,'big')).hex()
W=lambda x:f'{x:064x}'; ad=lambda a:a[2:].rjust(64,'0'); one='0x'+W(1)
K=[keys.PrivateKey(bytes([i])*32) for i in(7,8)]; TA=[x.public_key.to_address() for x in K]
ST='0x'+'99'*20; TO='0x'+'ba'*20; PR='0x4c2f150fc90fed3d8281114c2349f1906cde5346'
for a in(ST,PR): L('anvil_impersonateAccount',a)
L('anvil_setBalance',ST,hex(10*10**18))
def tx(f,to,d,v=0):
    h=L('eth_sendTransaction',{'from':f,'to':to,'data':d,'value':hex(v),'gas':hex(1000000)})
    if not isinstance(h,str): return h
    import time
    for i in range(40):
        r=L('eth_getTransactionReceipt',h)
        if r: return r
        time.sleep(.5)
    raise SystemExit('no receipt '+h)
bal=lambda a:int(L('eth_getBalance',a,'latest'),16)/1e18

V='0xbba3c74a006f199193645e35a936b75b605cb2bc'; S='0x230731528a32a11122426e7688e8d9050a484a77'; Z='0x'+'0'*40
UC='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'; UT='0xdac17f958d2ee523a2206206994597c13d831ec7'; WB='0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
cl=lambda to,d,f=ST:L('eth_call',{'from':f,'to':to,'data':d},'latest'); tb=lambda t,a:int(cl(t,'0x70a08231'+ad(a)),16)
A5=int(H((5).to_bytes(32,'big')).hex(),16); A6=int(H((6).to_bytes(32,'big')).hex(),16)
hot=[keys.PrivateKey(bytes([i])*32) for i in(7,8)]; cold=[keys.PrivateKey(bytes([i])*32) for i in(9,10)]; ad_=lambda x:x.public_key.to_address()
def digest(to,d,f):
    t=L('debug_traceCall',{'from':f,'to':to,'data':d},'latest',{'tracer':'callTracer'}); o=[]
    def w(x):
        if x.get('to') and int(x['to'],16)==1: o.append(x['input'][2:66])
        for q in x.get('calls',[]): w(q)
    w(t); return o[0] if o else (t.get('error'),t.get('revertReason'),str(t)[-300:])
def sg(ks,h): return [ (lambda g:g.r.to_bytes(32,'big')+g.s.to_bytes(32,'big')+bytes([g.v+27]))(x.sign_msg_hash(bytes.fromhex(h))) for x in ks]
dum=[bytes(31)+b'\1'+bytes(31)+b'\1'+b'\x1b']*2
cold_=lambda t,amt,n,ss:'0x26f589ff'+encode(['address','uint256','uint256','bytes[]'],[t,amt,n,ss]).hex()
rel_=lambda t,to,fee,amt,tx_,ss:'0x11eaf601'+encode(['address','address','uint256','uint256','string','bytes[]'],[t,to,fee,amt,tx_,ss]).hex()
nz=lambda:int(L('eth_getStorageAt',V,'0x9','latest'),16)

MS='0xbd41b709c917a0761d36f40f4f5cbbcb139e8f02'; NEW='0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4'
P=[MS,'0x2b8b7e490b5316be27cc3326546d2487dc0d668c','0xbfda208020f44091c5a45892088994079c2ae89b','0x0964b0ad7f28773d3c55dc8bef023148d92da6c0','0xaed159dbd34f054d923beb57c936e1e62831542b','0xa9a98a59c0e2693e889aed4790a250ade65eab28','0x019e507097fa56ec2e32a30805053f1fa295025e','0x7808501d56feb39533c151939e69ef1b89d30026']
for a in P: print(a,'pauser',cl(V,'0x'+k('isPauser(address)')[:8]+ad(a))[-1:],'wladmin',cl(V,'0x'+k('isWhitelistAdmin(address)')[:8]+ad(a))[-1:],'code',len(L('eth_getCode',a,'latest')),'nonce',int(L('eth_getTransactionCount',a,'latest'),16))
PA=[a for a in P if cl(V,'0x'+k('isPauser(address)')[:8]+ad(a))[-1:]=='1'][0]
for a in (MS,PA): L('anvil_impersonateAccount',a); L('anvil_setBalance',a,hex(10**19))
for i,x in enumerate(cold): L('anvil_setStorageAt',V,'0x'+W(A6+i),'0x'+ad(ad_(x)))
f=lambda n,*a:'0x'+k(n)[:8]+''.join(a)
print('pause',tx(PA,V,f('pause()')).get('status'),'proposal',tx(MS,V,f('setImplProposal(address)',ad(NEW))).get('status'))
u=lambda ss:f('upgradeImpl(bytes[])')+encode(['bytes[]'],[ss]).hex(); h=digest(V,u(dum),MS); print('digest',h)
sl='0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
print('upgrade, hot keys',str(cl(V,u(sg(hot,h)),MS))[:140]); print('upgrade by stranger',str(cl(V,u(sg(cold,h))))[:160])
snap=L('evm_snapshot'); r=tx(MS,V,u(sg(cold,h))); print('upgrade by the multisig',r.get('status'),L('eth_getStorageAt',V,sl,'latest')); L('evm_revert',snap)
r=tx(MS,V,f('updateColdWallet(address)',ad(NEW))); print('store handed to another contract by the multisig',r.get('status') if 'status' in r else r,L('eth_getStorageAt',S,'0x0','latest'))
