import sys,re,json
import lib7; lib7.B=hex(26740000)
from lib7 import *
from home10 import cd as CD
C=lambda s,*v:bytes.fromhex(CD(s,*v)[2:])
M=json.load(open('lzm.json'));V1={}
for k,v in M.items():
    for d in v.get('deployments',[]) or []:
        if str(d.get('version'))=='1' and d.get('eid'): V1[int(d['eid'])]=k
ids=sorted(set(V1)|set(range(101,420)))
V='0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
def many(L):
    o=[]
    for i in range(0,len(L),150): o+=mc(L[i:i+150])
    return o
Q={}
def q(a):
    if a not in Q:
        r=many([(a,C('quorum()')),(a,C('owner()'))]);Q[a]=nu(r[0])
    return Q[a]
for n,a in {'RJV':'0xd8ba3a437ae3e95a9be47dc2bf46a05723deed89','DUEL':'0x943af2ece93118b973c95c2f698ee9d15002e604','EDU':'0xf8173a39c56a554837c4c7f104153a005d284d11'}.items():
    r=many([(a,C('trustedRemoteLookup(uint16)',e)) for e in ids]);L=mc([(V,C('getReceiveLibraryAddress(address)',a))])[0];lib='0x'+L[1][-20:].hex();print('==',n,a,'lib',lib)
    for e,x in zip(ids,r):
        b=decode(['bytes'],x[1])[0] if x[0] and len(x[1])>=64 else b''
        if not b: continue
        u=mc([(lib,C('getUlnConfig(address,uint32)',a,e))])[0];z=decode(['(uint64,uint8,uint8,uint8,address[],address[])'],u[1])[0] if u[0] else None
        if z:
            k=sum(q(y) or 99 for y in z[4])+sum(sorted((q(y) or 99) for y in z[5])[:z[3]]);d=[(y[:10],q(y)) for y in z[4]]
        else: k,d='?',u[1].hex()[:80]
        print('  ',k,e,V1.get(e),'remote 0x'+b[:len(b)-20].hex(),'req',d,'opt',z and z[3],[(y[:10],q(y)) for y in z[5]] if z else '',flush=True)
for n,a,t in (('WCT','0x164be303480f542336be0bbe0432a13b85e6fd1b','0x3cb1d3a449a868dd8bf8f8928408836543fe2a68'),('CTC','0xe334fe70a1049a9759d72676ce745ff7da7a04cb','0x6a6d32d59badba090a8796d211f515bccaac027c')):
    print('==',n)
    R=range(1,90)
    for w,x,y,z in zip(R,many([(a,C('getPeer(uint16)',w)) for w in R]),many([(t,C('getWormholePeer(uint16)',w)) for w in R]),many([(a,C('getCurrentInboundCapacity(uint16)',w)) for w in R])):
        if x[0] and int.from_bytes(x[1][:32],'big') or y[0] and int.from_bytes(y[1][:32],'big'): print('   wormhole chain',w,'manager 0x'+x[1][:32].hex()[24:],'transceiver',y[1].hex()[:64],'capacity',int.from_bytes(z[1],'big')/1e18 if z[0] else None)
    r=mc([(a,C('owner()')),(a,C('pauser()')),(t,C('owner()')),(t,C('pauser()')),(a,C('rateLimitDuration()')),(t,C('getNttManagerToken()'))]);print('   owner,pauser,t-owner,t-pauser,window',[ad(x) if i<4 else nu(x) for i,x in enumerate(r)])
c='0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e';r=mc([(c,C('domains()')),('0xf9fc8804062c3b0ab37fb99646c6bed1c19fa0c8',C('owner()')),('0xf9fc8804062c3b0ab37fb99646c6bed1c19fa0c8',C('paused()')),('0xf9fc8804062c3b0ab37fb99646c6bed1c19fa0c8',C('trustedRelayer()')),(c,C('hook()')),('0x0d90a9ede570349adcd359653e547a8eec340630',C('owner()')),('0xc005dc82818d67af737725bd4bf75435d065d239',C('owner()'))])
D=decode(['uint32[]'],r[0][1])[0];print('== CENT domains',D,'module2 owner/paused/trusted',[x[1].hex()[-40:] for x in r[1:4]],'hook',ad(r[4]),'proxyadmin owner',ad(r[5]),'mailbox owner',ad(r[6]))
for d in D: print('   ',d,mc([(c,C('routers(uint32)',d))])[0][1].hex())
p='0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f';x='0x764a726d9ced0433a8d7643335919deb03a9a935';R=range(1,70)
print('== POKT trusted twins',[w for w,z in zip(R,many([(p,C('isTrustedSender(uint16,bytes32)',w,bytes.fromhex(p[2:].rjust(64,'0')))) for w in R])) if z[0] and nu(z)],'targets',[(w,z[1].hex()[-40:]) for w,z in zip(R,many([(p,C('targetAddress(uint16)',w)) for w in R])) if z[0] and nu(z)])
print([ (s,(mc([(x,C(s))])[0][1].hex()[-64:])) for s in ('owner()','lockbox()','paused()','pauseGuardian()','pauseStartTime()')], 'token owner etc')
for o in ('0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2','0x398a2749487b2a91f2f543c01f7afd19aee4b6b0','0x4a8bd45a33883d2d157d8d0ac07aac7cf18bfb16','0xaa21dcd5a008d126161d2546f13aee344c3e413b','0x8bdd97b503fba0a5d71f389192c6c15590f89b45','0xa6830f8f02903b66900b61b887e31d5f9b691f55'):
    r=mc([(o,C('getThreshold()')),(o,C('getOwners()')),(o,C('nonce()')),(o,C('getModulesPaginated(address,uint256)','0x0000000000000000000000000000000000000001',20))]);ow=decode(['address[]'],r[1][1])[0];print('safe',o[:10],nu(r[0]),'of',len(ow),'nonce',nu(r[2]),'modules',decode(['address[]','address'],r[3][1])[0] if r[3][0] else '?','owner codes',[len(rpc('eth_getCode',[w,lib7.B]))//2-1 for w in ow])
