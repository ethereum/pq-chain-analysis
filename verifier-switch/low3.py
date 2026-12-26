from pqr import *
E='0x1a44076050125825900e736c501f859c50fe728c'; A='0x4f24535e67ebbdb274a1a7aa3e33339e05f0e46d'; SF='0x849738999ba1f3d995d28bdb35efa2e47b4c8203'; T='0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa'; EID=30181
S=f.rpc('evm_snapshot',[])
try:
    lib='0x'+f.sc(E,'getReceiveLibrary(address,uint32)',(A,EID))[26:66]; peer=bytes.fromhex(f.sc(A,'peers(uint32)',(EID,))[2:]); cfg=lambda:decode(['(uint64,uint8,uint8,uint8,address[],address[])'],bytes.fromhex(f.sc(lib,'getUlnConfig(address,uint32)',(A,EID))[2:]))[0]; u=cfg(); nn_=int(f.sc(E,'inboundNonce(address,uint32,bytes32)',(A,EID,peer)),16)+1; H=B(T,A); print('lib',lib,'config',u,'nonce',nn_,'held',H/1e18,'peer',peer.hex()); GD=b'\7'*32
    def pkt(n,amt,to): 
        hdr=b'\1'+n.to_bytes(8,'big')+EID.to_bytes(4,'big')+peer+(30101).to_bytes(4,'big')+bytes(12)+bx(A); m=bytes(12)+bx(to)+(amt//10**12).to_bytes(8,'big'); return hdr,m,keccak(GD+m)
    VF='verify(bytes,bytes32,uint64)'
    def deliver(n,amt,to,by): 
        h,m,ph=pkt(n,amt,to); v=[why(by(h,ph)) if callable(by) else why(f.tx(d,lib,cd(VF,(h,ph,2**63)))) for d in ([0] if callable(by) else by)]; c=why(f.tx(ANY,lib,cd('commitVerification(bytes,bytes32)',(h,ph)))); b=B(T,to); r=why(f.tx(ANY,E,cd('lzReceive((uint32,bytes32,uint64),address,bytes32,bytes,bytes)',((EID,peer,n),A,GD,m,b'')))); return v,'commit',c[:90],'receive',r[:90],'paid',(B(T,to)-b)/1e18
    st=lambda dv,frm=SF:why(f.tx(frm,E,cd('setConfig(address,address,(uint32,uint32,bytes)[])',(A,lib,[(EID,2,encode(['(uint64,uint8,uint8,uint8,address[],address[])'],[(u[0],len(dv),255,0,sorted(dv,key=lambda x:int(x,16)),[])]))]))))
    BB='0xbb9a16db6fba266960fa95840af6801fe9db82fc'; r=[x for x in u[4]]; s1=f.rpc('evm_snapshot',[])
    print('BEFORE, all three forged',deliver(nn_,H,ME,r)); f.rpc('evm_revert',[s1]); s1=f.rpc('evm_snapshot',[]); print('two of three',deliver(nn_,H,ME,[x for x in r if x!=BB])); f.rpc('evm_revert',[s1]); s1=f.rpc('evm_snapshot',[])
    print('stranger',st([x for x in r if x!=BB],ANY)[:80]); print('SETTING drop bb9a',st([x for x in r if x!=BB]),cfg()[4]); print('forged by the other two',deliver(nn_,H,ME,[x for x in r if x!=BB])); f.rpc('evm_revert',[s1])
    O=Own(); print('SETTING a hash-based verifier instead',st([O.a]),cfg()[4]); print('all three forged',deliver(nn_,H,ME,r))
    def pq(h,ph): z=O.go([(lib,cd(VF,(h,ph,2**63)))]); return {'ok':z=='ok','why':z}
    print('hash-signed, user paid',deliver(nn_,10**18,ME,pq))
finally: print('back',f.rpc('evm_revert',[S]))
