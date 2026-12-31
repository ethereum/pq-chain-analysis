# every Safe and old multisig with validators and no card: its owners' approvals order an exit, then a merge
from run import *
import re,csv
WR='0x00000961ef480eb55e80d19ad83579a64c007002'; CR='0x0000bbddc7ce488642fb579f8b00f3a590007251'; TG=re.search(r'TG = hex"([0-9a-f]{96})"',open('../dval/Move.t.sol').read())[1]
SX=json.load(open('../dval/safes.json')); PK=dict(l.split() for l in open('../dval/pk.txt')); T46='2bf916f8 51b4096d c0614578 d19d8ee0 8306300f 749141f0 220866b1 ab4c505e 0621728d 488fb837 27f0e8be 9e475717'.split()
L=[a for a,x in sorted(SX.items(),key=lambda z:-z[1]['eth']) if a[2:10] not in T46 and x['h'] in('0xb89c1b3b','0xd7d408eb','0xaea7d425','0x4e381985','0xac9a2990','0x54d40893') and a in PK]
done=set(re.findall(r'^OK (0x\w+)',open('/tmp/saferun.txt').read(),re.M)) if __import__('os').path.exists('/tmp/saferun.txt') else set(); L=[a for a in L if a not in done]; print(len(L),'to run',flush=True)
f=None
def ms(r,m,to,data,v,short=False):
    ow=pick(m,short)
    if isinstance(f.sc(m,'VERSION()'),dict) or f.sc(m,'nonce()')=='0x' or isinstance(f.sc(m,'nonce()'),dict):
        n=int(f.sc(m,'transactionCount()'),16); x=f.tx(ow[0],m,cd('submitTransaction(address,uint256,bytes)',(to,v,hb(data))))
        if not x['ok']: return x
        for o in ow[1:]: y=f.tx(o,m,cd('confirmTransaction(uint256)',(n,))); x=y
        x['logs2']=x['logs']; return x
    n=int(f.sc(m,'nonce()'),16); h=hb(f.sc(m,'getTransactionHash(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,uint256)',(to,v,hb(data),0,0,0,0,Z,Z,n)))
    for o in ow:
        ap=cd('approveHash(bytes32)',(h,)); x=f.tx(o,m,ap) if o not in I else r.ms(o,m,ap)
        if not x['ok']: return x
    sg=b''.join(p32(o)+bytes(32)+b'\1' for o in sorted(ow,key=lambda x:int(x,16)))
    return f.tx([o for o in ow if o not in I][0] if any(o not in I for o in ow) else '0x'+'22'*20,m,cd('execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)',(to,v,hb(data),0,0,0,0,Z,Z,sg)))
def load(m):
    o=f.sc(m,'getOwners()')[2:]; ow=['0x'+o[128+64*i+24:192+64*i] for i in range(int(o[64:128],16))]; t=f.sc(m,'getThreshold()'); t=t if isinstance(t,str) and len(t)>2 else f.sc(m,'required()'); I[m]=(int(t,16),ow)
    for o in ow:
        KD.setdefault(o,'eoa' if len(f.rpc('eth_getCode',[o,'latest'])) in(2,48) else 'contract')
        if KD[o]=='contract' and o not in I and isinstance(f.sc(o,'getOwners()'),str) and f.sc(o,'getOwners()')!='0x': load(o)
try:
    for i,a in enumerate(L):
        if i%25==0:
            if f: f.close()
            f=Fork(BLK,8676+i//25); r=Run(f)
        try:
            load(a); b=int(f.rpc('eth_getBalance',[a,'latest']),16); topped=b<10**6
            if topped: f.rpc('anvil_setBalance',[a,hex(b+10**6)])
            fe=lambda c:int(f.rpc('eth_call',[{'to':c,'data':'0x'},'latest']),16); log=lambda x,c,d: any(l['address'].lower()==c and l['data'][2:]==a[2:]+d for l in x.get('logs',[]))
            d1=PK[a]+'0'*16; d2=PK[a]+TG; x=ms(r,a,WR,'0x'+d1,fe(WR),True); s=log(x,WR,d1); x=ms(r,a,WR,'0x'+d1,fe(WR)); e=log(x,WR,d1); w1='' if x['ok'] else why(x); x=ms(r,a,CR,'0x'+d2,fe(CR)); m=log(x,CR,d2); w2='' if x['ok'] else why(x)
            print('OK' if e and m and not s else 'NO',a,SX[a]['eth'],'ETH |',I[a][0],'of',len(I[a][1]),'| keys',len(keys(a)),'| one short',s,'| exit',e,w1,'| merge',m,w2,'| fee added' if topped else '',flush=True)
        except Exception as ex: print('ERR',a,repr(ex)[:160],flush=True)
finally:
    print('END'); f and f.close()
