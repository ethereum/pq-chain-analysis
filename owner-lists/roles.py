from pqr import *
MS=lambda h:keccak(b'\x19Ethereum Signed Message:\n32'+h)
def ks(x): return Account.from_key(w(x))
X={'ca0f':('0xca0f3f9200e14c07ff848ef42e2a678c2189eb24',6,10,lambda a,act,H:MS(keccak(b'\x19'+bytes([act])+w(1)+bx(a)+H))),'a892':('0x00000000a892451ab99290edbf4179f0c90f078f',5,9,lambda a,act,H:keccak(b'\x19'+bytes([act])+w(1)+bx(a)+H))}
SEL={'ca0f':'0384e440 0a183fad 15c76382 2f985ad5 3162fa96 356fbfe1 3e1a6218 4c6248ff 4c9e20e3 510d1a22 519211c3 54c7429f 5c73151e 6377f6bb 6501f823 6f3b253b 729c7e4f 737b8f1d 7e471aa0 84a9f7d4 886bdcb6 94dbc08e 95a5e114 99a2e190 9ef590bb b0cb8d1e b397e4f7 c0472613 c4f76cf3 ca2e7a52 caf48923 cfca157c d1091847 d1ad0ccf da3cecd9 e1dbb18f e42f6085 f305bfa4 fa428fba'.split(),
'a892':'ecfdae1a fa428fba fc6594ef ca00a642 d355c8ea d5b81564 c0abcd2c c36e7faf c4f76cf3 ae9779c6 a77007d0 a884d9dc acf73fa3 9267d787 9516600c a6dd0c50 89c542e5 8c128778 91c4e764 864419c3 886bdcb6 6c1c37ca 729df14c 7643dd76 4a1aa883 5bb91810 5f1c16c6 434e056a 436ff8cd 449595ba 2f985ad5 35b385bf 28227767 29411510 2c5abef6 178979ae 18e7e5b8 139339a0 0384e440'.split()}
mp=lambda a,s:'0x'+keccak(w(int(a,16))+w(s)).hex()
KA,KB=ks(0xA11),ks(0xB22)
def sv(h,k): z=Account.unsafe_sign_hash(h,k.key); return bytes([z.v])+w(z.r)+w(z.s)
def chg(n,sel,act,addrs,keys=(KA,KB)):
    a,ms_,off,hf=X[n]; c=I(f.rpc('eth_getStorageAt',[a,hex(act+off),'latest'])); h=hf(a,act,keccak(w(c)+b''.join(w(int(x,16)) for x in addrs)))
    return '0x'+sel+encode(['address[]','bytes','bytes'],[addrs]+[sv(h,k) for k in keys]).hex()
def member(n,k,v=1): f.store(X[n][0],mp(k.address,X[n][1]),v)
if __name__=='__main__':
    for n in X:
        a=X[n][0]; S=f.rpc('evm_snapshot',[]); member(n,KA);member(n,KB); T='0x'+'7e'*20
        print(n,'count',[ (hex(s),I(f.rpc('eth_getStorageAt',[a,hex(s),'latest']))) for s in range(0,30)])
        for s in SEL[n]:
            hit=[]
            for act in range(0,21):
                r=f.call(a,chg(n,s,act,[T]))
                if isinstance(r,str):
                    hit.append((act,r[:10]))
                    if len(r)>4: break
                elif act==1: e=str(r['err'].get('message',''))[:60]+str(r['err'].get('data',''))[-70:-60]
            print(' ',s,hit or e)
        f.rpc('evm_revert',[S])
