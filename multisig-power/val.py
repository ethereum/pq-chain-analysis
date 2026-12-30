import sys,os,json; os.environ['ETH_RPC_URL']='http://127.0.0.1:8611/'
sys.path.insert(0,'/home/user/workspace/rpol/tools'); sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/dpow')
import new_finding as nf
from facts import batch
import facts
T=['0x5d3a1ff2b6bab83b63cd9ad0787074081a52ef34','0x9d39a5de30e57443bff2a8307a4256c8797a3497','0xe3490297a08d6fc8da46edb7b6142e4f461b62d3','0x6c96de32cea08842dcc4058c14d3aaad7fa41dee','0x40ec5b33f54e0e8a33a975908c5ba1c14e5bbbdf','0x8484ef722627bf18ca5ae6bcf031c23e6e922b30','0x49048044d57e1c92a77f79988d21fa8faf74e97e','0x3154cf16ccdb4c6d922629664174b904d80f2c35','0xc3d688b66703497daa19211eedff47f25384cdc3','0x3afdc9bca9213a35503b077a6072f3d0d5ab0840','0xa17581a9e3356d9a858b789d68b4d866e593ae94','0x4ddc2d193948926d02f9b1fe9e1daa0718270ed5','0xccf4429db6322d5c611ee964527d42e5d685dd6a','0x99c9fc46f92e8a1c0dec1b1747d010903e884be1','0x28cac9a54b762422239bac2698ce7afc72280624','0xbd4abb321138e8eddc399ce64e66451294325a14','0xcca852bc40e560adc3b1cc58ca5b55638ce826c9','0xd138fcb0e8c52fdbb2ac4573fa4d8925cf11e9c2','0x943827dca022d0f354a8a8c332da1e5eb9f9f931','0x06002e9c4412cb7814a791ea3666d905871e536a','0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7','0xcd2eb13d6831d4602d80e5db9230a57596cdca63','0xc54cb22944f2be476e02decfcd7e3e7d3e15a8fb','0x95fc37a27a2f68e3a647cdc081f0a89bb47c3012']
bn=26740000; n,ts=nf.block_time(bn); v=nf.Value(hex(bn),ts); P=v.priced(); eth=v.feed_price('ETH / USD'); print(len(P),eth,flush=True)
out={'eth':eth,'price':P}
for a in T:
    b=batch([(t['address'],'0x70a08231'+a[2:].rjust(64,'0')) for t in P.values()]); e=int(nf.rpc('eth_getBalance',[a,hex(bn)]),16)
    d={s:int(x,16) for s,x in zip(P,b) if x and int(x,16)}; u=e/1e18*eth+sum(q/10**P[s]['decimals']*P[s]['usd'] for s,q in d.items()); assert all(x is not None for x in b)
    out[a]={'eth':e,'t':d,'usd':u}; print(a[:10],round(u),round(e/1e18,2),{s:round(q/10**P[s]['decimals']) for s,q in sorted(d.items(),key=lambda z:-z[1]/10**P[z[0]]['decimals']*P[z[0]]['usd'])[:4]},flush=True)
json.dump(out,open('val.json','w')); print('END')
