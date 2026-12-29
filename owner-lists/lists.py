from roles import *
import sys
def run(n,ADDM,REMM,ADDT,ADDR,ADDS,REMS,out,tok,chairs):
    a=X[n][0]; SN=f.rpc('evm_snapshot',[]); act=lambda s,ac,L,ks_=(KA,KB):(ANY,a,chg(n,s,ac,L,ks_))
    try:
        print('==',n); member(n,KA); member(n,KB); cs={'ca0f':7,'a892':6}[n]; c0=I(f.rpc('eth_getStorageAt',[a,hex(cs),'latest'])); f.store(a,cs,c0+2)
        nonce=I(f.rpc('eth_getTransactionCount',[ANY,'latest']))
        SG=ks(0x5161); print('a signer listed today',why(f.tx(*act(*ADDS,[SG.address]))))
        # the votes: the coming owner contract as mover of money, keyless members in, all real ones out, signers out
        nonce=I(f.rpc('eth_getTransactionCount',[ANY,'latest'])); votes=3+len(REMS and [1])+1
        D1,D2='0x'+'00'*18+'dead','0x'+'00'*18+'beef'; 
        # C's address is known before it exists: it is deployed after the votes, at the nonce that follows them
        import rlp
        def at(k): return '0x'+keccak(rlp.encode([bx(ANY),k]))[12:].hex()
        nv=4+(1 if ADDR else 0); C=at(nonce+nv)
        print('C can move money',why(f.tx(*act(*ADDT,[C]))))
        if ADDR: print('receiver allowed',why(f.tx(*act(*ADDR,[ME]))))
        print('signer out',why(f.tx(*act(*REMS,[SG.address]))))
        print('keyless members in',why(f.tx(*act(*ADDM,[D1,D2]))))
        r=f.tx(*act(*REMM,chairs+[KA.address,KB.address])); print('all real members out',why(r))
        O=Own(); print('C at the planned address',O.a.lower()==C.lower(),'members left',I(f.rpc('eth_getStorageAt',[a,hex(cs),'latest'])))
        print('old members add a signer',why(f.tx(*act(*ADDS,[SG.address]))))
        bal=B(tok,a); L=lambda to,amt:[(a,out([tok],[amt],[to]))]
        print('stranger moves money',why(f.tx(ANY,*L(ME,1)[0]))); print('receiver changed',O.go(L(ME,bal//2),forge=L(ANY,bal//2)))
        print('payout by C',O.go(L(ME,bal//2)),'paid',B(tok,ME)/1e6,'of',bal/1e6); print('second payout',O.go(L(ME,B(tok,a))),'left',B(tok,a))
    finally: print('back',f.rpc('evm_revert',[SN]))
if __name__=='__main__':
    o=lambda s:(lambda t,m,to:'0x'+s+encode(['address[]','uint256[]','address[]'],[t,m,to]).hex())
    run('ca0f',('519211c3',11),('3162fa96',12),('737b8f1d',5),('9ef590bb',7),('fa428fba',9),('2f985ad5',10),o('99a2e190'),USDC,['0x511c8033d3d97b82d0fd70f28f8f996cb8330bb8','0x0c79c0ee45851f922adf9abb3082ee1bda3cd557','0x2af882e890ecc3f2c40feef190baf3b36ec21b12'])
    try: run('a892',('2c5abef6',11),("35b385bf",12),('acf73fa3',5),('ca00a642',7),('fa428fba',9),('2f985ad5',10),o('394b1de1'),USDC,['0xd4be0fb6cd35c67d29ac9921c00025684b338586','0x6e56d27ab6485104fed136c11e4300534e79f444'])
    except NameError as e: print('a892 waits',e)
