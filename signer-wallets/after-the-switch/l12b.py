from cards import *
import re,yaml,sys
Z='0x00000000';z4=b'\0'*4;R='0x'+'ab'*20
fin=lambda t,a:(t,cd('balanceOf(address)',['address'],[a]))
eth=lambda a:('0xca11bde05977b3631167028862be2a173976ca11',cd('getEthBalance(address)',['address'],[a]))
src=open('./sch7.py').read();exec('def q('+src.split('def q(')[1].split('def cut')[0])
def load(f):
    import glob;p=glob.glob('/tmp/w9/l12/'+f+'*.md')[0];t=open(p).read();return p,t,{c['id']:c for c in yaml.safe_load(t.split('---')[1])['checks']}
P=lambda a:'0x'+a[-40:]
hx=lambda c:bytes.fromhex(c['data'][2:])
OUT={}
def simple(f,ids,final):
    p,t,ck=load(f);who=ck[ids[0]]['from'];v=ck[ids[0]]['call']
    ov={who:{'code':seq([(v,hx(ck[i])) for i in ids],final)}};r=ec(who,Z,ov);print(f,r[:80],ck['held']['is'],flush=True);OUT[f]=(p,who,ov,r);return r
if 1:
    U='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48';X='0x00000000000000000000000000000000000a77b0';T='0xdac17f958d2ee523a2206206994597c13d831ec7'
    simple('contract-7ed67981',['switch-off','owner-exit'],fin(T,'0xe848e0cb822f17be8b0df5d376946af81f08a87f'))
    simple('contract-b9feaf34',['switch-off','owner-exit'],fin(U,X))
    simple('crate',['switch-off','admin-exit','admin-exit-eth'],fin(T,'0x725299a972572c60e3e83d51082c3fbae1f25dd4'))
    simple('kyo',['pause','owner-exit'],eth(X))
    simple('resolver',['revoke','pause','owner-exit'],fin(U,'0x4e84774e08c979b00fe0f39edca0b1d732d03310'))
    simple('rfqv',['switch-off','owner-exit'],fin(U,X))
    simple('smartw',['revoke','direct'],fin(U,X))
    ck=load('contract-11ac')[2];c=ck['admin-exit']['override'][ck['admin-exit']['call']]['code'];a=c.index('5f594a63');b_=c.rindex('70a08231');blob=c[a:b_];L1=bytes.fromhex(blob[:136]);L2=bytes.fromhex(blob[136:])
    v='0x11ac75b61c0974f71a6e171e1e36714c4f105e35';ad=ck['admin-exit']['call'];W='0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
    ov={ad:{'code':seq([(v,hx(ck['switch-off'])),(v,L1),(v,L2)],fin(W,X))}};r=ec(ad,Z,ov);print('11ac',r);OUT['contract-11ac']=(load('contract-11ac')[0],ad,ov,r)
    v='0x10735575e14fc4ed86d68fea5bcbdc2455c7154a';op='0xb9e29984fe50602e7a619662ebed4f90d93824c7';W='0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2';m=7093113461000000000
    ov={op:{'code':seq([(v,hx(load('contract-1073')[2]['switch-off'])),(v,cd('setWithdrawer(address)',['address'],[op])),(v,cd('registerWithdrawWhitelist(address,bool)',['address','bool'],[X,True])),(v,cd('withdraw(address,address,uint256)',['address','address','uint256'],[W,X,m]))],fin(W,X))}}
    r=ec(op,Z,ov);print('1073',r,m);OUT['contract-1073']=(load('contract-1073')[0],op,ov,r)
    v='0xab5ff3bc7343cca575ae0e94b79377182364458d';a='0xa91e2c32e46f4fd87be2ba3de5594e052d22cfb6';ro=bytes.fromhex('e098e2e7d2d4d3ca0e3877ceaaf3cdfbd47483f6699688ad12b1d6732deef10b')
    L='7dd8568fd75381749566ee0a12bbfb89b79f732a aa3dc2214edb89f020d243ad259024cda3d938d8 30125a466d8e6ef30d7fb14a86adad4578727cee 8336dc8eb63e9654767c1b8903b580c8a99e351a 10eb4cfe3711d9502faef72f467622bfb697a040 8973b105a8d5a829874a59aec77b96b68193a0e8 51aa3becd8e04d7239abf3538f376df7155e09be 571fa108caf47c05377fcdacd5af0d2d487faa09 3df73ae097d4f076d01ed35a9025d2409d4fa713 32aa2725e127e3c7256e27b3bda16958c70d5885 c80ed50921e086d8323f0349bd56df2c228c62d5'.split()
    print('orch',len(L),[int(ec(v,'0x'+cd('hasRole(bytes32,address)',['bytes32','address'],[ro,'0x'+x]).hex()),16) for x in L])
    st='0xb3dff85e6d173db754ef2e617713dcab2a37e7c3';n=1000000000
    ov={a:{'code':seq([(v,cd('revokeRole(bytes32,address)',['bytes32','address'],[ro,'0x'+x])) for x in L],(v,cd('hasRole(bytes32,address)',['bytes32','address'],[ro,'0x'+L[-1]])))},st:{'code':seq([(a,z4),(v,cd('stakeWithdraw(uint256,address,address)',['uint256','address','address'],[n,X,st]))],fin(U,X))}}
    r=ec(st,Z,ov);print('genius',r,n);OUT['genius']=(load('genius')[0],st,ov,r);OUT['safe']=ec(a,'0x'+sel('getOwners()'))
    from node import rpc as _r
    v='0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c';u='0x0f045a0d77d24c326316e0315354e7df28b4ac50';ts=int(rpc('eth_getBlockByNumber',[hex(B),False])['timestamp'],16);t0=ts-172801-60;am=5*10**17
    w=lambda i:i.to_bytes(32,'big');pad=lambda a:bytes(12)+bytes.fromhex(a[2:])
    dat='0x'+cd('executePendingWithdrawal(uint256,uint256)',['uint256','uint256'],[t0,1]).hex();print('dep code',rpc('eth_getCode',[u,hex(B)])[:10],[rpc('eth_getStorageAt',[v,hex(i),hex(B)])[-40:] for i in range(12)])
    for S in range(16):
        k='0x'+keccak(w(1)+keccak(w(t0)+keccak(pad(u)+w(S)))).hex()
        r1=ec(v,dat,{v:{'stateDiff':{k:'0x'+w(am*3).hex()}}},u)
        if r1[:3]=='ERR':
            print('slot',S,ec(v,dat,{v:{'stateDiff':{k:'0x'+w(am).hex()}}},u),k);OUT['art']=(u,dat,k,am);break
    import pickle;pickle.dump(OUT,open('/tmp/w9/l12.pkl','wb'))
    v='0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d';d='0x8d7cdbecfbc01d98ca7fbfaf9a6cacb9bc82f032'
    pv='0x'+'0'*22+'01'+'8a1ff1f8a84c78d89cbc3d2fd4e6442e68af4a9b';sd={v:{'stateDiff':{'0x'+'0'*64:pv}}}
    print('paused',ec(v,'0x5c975abb',sd),ec(v,'0x'+cd('withdrawEther(uint256)',['uint256'],[27466465725000000000]).hex(),sd,d))
