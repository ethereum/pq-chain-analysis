import sys;_c=sys.argv[1:];sys.argv=['y3','lib']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/y2.py').read())
NAME='y3';sto=lambda w,s:rpc('eth_getStorageAt',[w,hex(s),hex(B)]);sa=lambda w,s:'0x'+sto(w,s)[-40:]
Z65=b'\0'*64+b'\x1b';one1=lambda ss:ss[0] if ss else Z65
def c7ed(w):
    t=top(w);amt=bal(t,w);return runr('vault',w,t,sa(w,3),lambda s:[(w,a_('0x9003afee')+encode(['address','uint256','address','bytes'],[X,amt,t,one1(s)]))],[sa(w,2)],1,amt,X)
def b9fe(w):
    amt=bal(U,w);sg=gA(w,'signer()');mk=lambda s:[(w,a_('0x1ecc0164')+encode(['uint256','uint256','uint256','bytes'],[amt,TS+3600,987654321,one1(s)]))]
    fin=(w,a_('0x0964c95b')+pad(X))
    for nm,ss,m in(('take',[mark(0)],[sg]),('none',[],[sg]),('unlisted',[mark(0)],[])):
        z=ecp(X,{X:{'code':seq([(QM,b'')]+mk(ss),fin)},**aliasr(m)});print('pool',nm,'pending' if z[:3]!='ERR' else '',int(z,16) if z[:3]!='ERR' else z,'held',amt)
    print('delay',get(w,'withdrawalDelay()')[-6:]);return {'w':w}
def ceswap(w):
    t=WBTC;amt=bal(t,w);sg=sa(w,254)
    def mk(s):
        v=vrs(one1(s));return [(w,a_('0xff7268e9')+encode(['uint256','uint256','address','uint256','uint256','address','address','uint8','bytes32','bytes32'],[A1,A2,X,0,TS+3600,I,O,*v]))]
    for I,O,A1,A2 in((t,UT,amt,0),(UT,t,0,amt),(UT,t,1,amt)):R=runr('CEXISWAP',w,t,X,mk,[sg],1,amt)
    return R
def w4(w):
    t=top(w);amt=bal(t,w);sg=gA(w,'SIGNER()');c='0x0000000021526b5c055653a55df60b21b73da999'
    def mk(s): v=vrs(one1(s));return [(w,a_('0x09ded174')+encode(['address','address','uint256','uint256','uint256','uint256','uint8','bytes32','bytes32'],[t,X,amt,amt,987654321,TS+3600,*v]))]
    return runr('Treasury',w,t,c,mk,[sg],1,amt,X)
def voucher(w):
    t=top(w);amt=bal(t,w)
    def mk(s): v=vrs(one1(s));return [(w,a_('0x7f60e776')+pad(t)+W(amt)+W(987654321)+v[1]+v[2]+W(v[0]))]
    return runr('voucher',w,t,X,mk,[sa(w,1)],1,amt)
def three(w):
    t=top(w);amt=bal(t,w);n=int(sto(w,4),16);e=int.from_bytes(keccak(W(4)),'big');sg=[sa(w,e+i) for i in range(n)];print('signers',sg)
    rid=b'forged'
    def mk(s):
        q=[vrs(x) for x in s];return [(w,a_('0x37f92532')+encode(['address','address','uint256','bytes','uint8[]','bytes32[]','bytes32[]'],[t,X,amt,rid,[x[0] for x in q],[x[1] for x in q],[x[2] for x in q]]))]
    return runr('three signers',w,t,X,mk,sg,n,amt)
if not _c or _c[0]!='lib':
    for x,f in(('5c29376a',crate),('7ed67981',c7ed),('b9feaf34',b9fe),('11ac75b6',ceswap),('e9c814cc',w4),('d5e22e22',voucher),('aea5fa28',three)):
        if not _c or x in _c: go(x,f)
