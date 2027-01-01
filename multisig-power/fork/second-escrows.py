# escrows that a carded Safe controls and its card doesn't count: forged owner keys -> new code (or the owner's own power) -> the money leaves. usage: shared.py PORT row...
import sys; sys.argv_=sys.argv; from run import *
import run as R_
R_.HO={}; R_.VT={}
EXT={x[4]:x[1] for x in json.load(open('../downers/top.json')) if x[4] in {'frxUSD','sfrxETH','frxETH','IQ','sfrxUSD','FXS','WLD','WMATIC','ezETH','HEMI','sUSDf','xaut','sFRAX','weETH','SUPER'}}
R_.TOK+=[(n,a) for n,a in EXT.items() if a not in {y for _,y in R_.TOK}]
S=dict(
 frax=('0xe0d7755252873c4ef5788f7f45764e0e17610508',['0x34c0bd5877a5ee7099d0f5688d65f4bb9158bde2','0x36cb65c1967a0fb0eee11569c51c2f2aa1ca6f6d']),
 usdt0=('0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8',['0xb9c2321bb7d0db468f570d10a424d1cc8efd696c','0xaef027f94008430bf4fc27ffabb49ea6f1dd3414','0x6c96de32cea08842dcc4058c14d3aaad7fa41dee']),
 world=('0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d',['0xd5ec14a83b7d95be1e2ac12523e2dee12cbeea6c','0xeb06ffa16011b5628bab98e29776361c83741dd3','0x470458c91978d2d929704489ad730dc3e3001113']),
 opkind=('0x4a4962275df8c60a80d3a25faec5aa7de116a746',['0x735adbbe72226bd52e818e7181953f42e3b0ff21','0x386b76d9ca5f5fb150b6bfb35cf5379b22b26dd8','0x639f2aece398aa76b07e59ef6abe2cfe32bacb68','0x3e2ea9b92b7e48a52296fd261dc26fd995284631','0x4082c9647c098a6493fb499eae63b5ce3259c574']),
 usdf=('0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7',['0x8407e9864f42374cb9dacfdede0e6962d634edcb']),
 opmain=('0x5a0aae59d09fccbddb6c6cceb07b7279367c3d2a',['0x81014f44b0a345033bb2b3b21c7a1a308b35feea','0xeb9bf100225c214efc3e7c651ebbadcf85177607']),
 hemi=('0x8434dc705e4b729405dd66c94dfc62bc3825ea69',['0x5eaa10f99e7e6d177ef9f74e519e319aa49f191e','0x39a0005415256b9863afe2d55edcf75ecc3a4d7e']),
 mezo=('0x98d8899c3030741925be630c710a98b57f397c7a',['0xab13b8eecf5aa2460841d75da5d5d861fd5b8a39']),
 fx=('0x26b2ec4e02ebe2f54583af25b647b1d619e67bbf',['0x65c9a641afceb9c0e6034e558a319488fa0fa3be']))
def setup(f,m,seen=()):
    if m in I: return
    t,o=int(f.sc(m,'getThreshold()'),16),OW(f,m); I[m]=(t,o)
    for x in o:
        n=(len(f.rpc('eth_getCode',[x,'latest']))-2)//2
        if n in(0,23): KD[x]='eoa'
        else:
            try: setup(f,x)
            except Exception: KD[x]='contract'
if __name__=='__main__':
    f=Fork(int(__import__('os').environ.get('BLOCK',BLK)),int(sys.argv[1])); code=lambda n:json.load(open(f'fx/out/D.sol/{n}.json'))['deployedBytecode']['object']
    f.rpc('anvil_setCode',[DI,code('D')])
    for row in sys.argv[2:]:
        m,E=S[row]; setup(f,m); g=int(f.rpc('eth_getStorageAt',[m,'0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8','latest']),16)
        print('##',row,m,'threshold',I[m][0],'of',len(I[m][1]),'keys used',len(keys(m)),'guard',g,flush=True)
        for a in E:
            sn=f.rpc('evm_snapshot',[]); r=Run(f)
            try:
                PA='0x'+f.rpc('eth_getStorageAt',[a,'0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103','latest'])[-40:]; o='0x'+f.sc(PA,'owner()')[-40:]; h0,e0=r.held(a); u=upg(f,PA,a); extra=''
                if o==m:
                    sh=f.rpc('evm_snapshot',[]); q=r.ms(m,PA,u,short=True); extra='one key short: '+('WORKED' if q['ok'] else why(q)); f.rpc('evm_revert',[sh]); x=r.ms(m,PA,u)
                else: x=r.tl(m,o,PA,u); extra=f"through {o[:10]}, wait {int(f.sc(o,'getMinDelay()'),16)/86400} days, before the wait: {getattr(r,'early',None)}"
                y,_,_=r.drain(a); h1,e1=r.held(a); p=dec(f,{n:v for n,v in h0.items()})
                print('  ',a,'new code',x['ok'] or why(x),'|',extra,'| pays',y['ok'] or why(y),'| before',p,'ETH',round(e0/1e18,4),'| left',{n:b for n,(t,b) in h1.items()},e1,flush=True)
            except BaseException as e: print('  ',a,'ERROR',type(e).__name__,str(e)[:300],flush=True)
            f.rpc('evm_revert',[sn])
    print('END',flush=True); f.close()
