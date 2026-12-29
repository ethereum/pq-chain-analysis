import sys;_d=sys.argv[1:];sys.argv=['y4','lib']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/y3.py').read())
import re,glob
NAME='y4';EE='0x'+'ee'*20
def owners(w):
    f=[p for p in glob.glob('/home/user/w6115/f*/*%s*'%w[2:10])][0];c=set(re.findall(r'0x[0-9a-f]{40}(?![0-9a-f])',open(f).read()))-{w,M}
    for s in range(8):
        o=[a for a in c if int(rpc('eth_getStorageAt',[w,mp(a,s),hex(B)]),16)==1]
        if o:print('owners',len(o),'slot',s);return sorted(o,key=lambda x:int(x,16))
    return []
sp3=lambda s:[[vrs(x)[i] for x in s] for i in range(3)]
def relayed(n):
    def f(w):
        t=top(w);amt=bal(t,w);return runr('wallet',w,t,X,lambda s:[(w,a_('0x0adcf464')+encode(['address','uint256','address','uint8[]','bytes32[]','bytes32[]'],[X if t else Y,amt,t or EE,*sp3(s)]))],owners(w),n,amt)
    return f
def two(w):
    t=top(w);amt=bal(t,w);print('token',t)
    def mk(s):a,b=s;return [(w,(a_('0x0924990c')+pad(X)+W(amt)+pad(t) if t else a_('0x'+sel('spend(address,uint256,uint8,bytes32,bytes32,uint8,bytes32,bytes32)'))+pad(Y)+W(amt))+b''.join(W(vrs(x)[0])+vrs(x)[1]+vrs(x)[2] for x in(a,b)))]
    def mk2(s):
        try:return mk(s)
        except ValueError:raise IndexError
    return runr('wallet',w,t,X,mk2,owners(w),2,amt)
def five(w):
    t=top(w);amt=bal(t,w);to,v,d=(t,0,tr(t,amt)) if t else (Y,amt,b'')
    return runr('wallet',w,t,X,lambda s:[(w,a_('0xf12d394f')+encode(['uint8[]','bytes32[]','bytes32[]','address','uint256','bytes'],[*sp3(s),to,v,d]))],owners(w),3,amt)
def bitgo(w):
    t=top(w);amt=bal(t,w);sg=['0x'+ec(w,'0x'+cd('signers(uint256)',['uint256'],[i]).hex())[-40:] for i in range(3)];print('signers',sg);sq=int(get(w,'getNextSequenceId()'),16)
    c=lambda s:[(w,a_('0x0dcd7a6c')+encode(['address','uint256','address','uint256','uint256','bytes'],[X,amt,t,TS+3600,sq,one1(s)]))]
    runr('wallet, caller signs too',w,t,sg[0],c,[sg[0]],1,amt,X)
    return runr('wallet',w,t,sg[0],c,[sg[1]],1,amt,X)
def four(w):
    amt=bal(None,w);a='0x82b8320626dae4f3b7c8b19e25887cc4ed05650c';b='0xc670aabbcb0758d6419490ed92e54961dfe2e320'
    def c(who): return lambda s:[(w,a_('0x42d28a22')+encode(['(bytes32,bytes32,uint8,address)[]','uint256','uint256','uint256','address'],[[(vrs(x)[1],vrs(x)[2],vrs(x)[0],who) for x in s],TS+3600,int(ec(w,'0xaffed0e0'),16) if ec(w,'0xaffed0e0')[:3]!='ERR' else 0,amt,Y]))]
    runr('multisig, caller signs too',w,None,a,c(a),[a],1,amt,Y);return runr('multisig',w,None,a,c(b),[b],1,amt,Y)
if not _d or _d[0]!='lib':
    for x,f in(('e978d95b',relayed(1)),('06a4ef39',relayed(2)),('8a996346',two),('d9b20cfe',five),('78b3b8ae',bitgo),('1f2788f8',four)):
        if not _d or x in _d: go(x,f)
def fourb(w):
    amt=bal(None,w);a='0x82b8320626dae4f3b7c8b19e25887cc4ed05650c';b='0xc670aabbcb0758d6419490ed92e54961dfe2e320'
    s0=[s for s in range(8) if int(rpc('eth_getStorageAt',[w,mp(b,s),hex(B)]),16)==1];print('slot',s0)
    f=['0x'+'0'*34+'0a7801','0x'+'0'*34+'0a7802'];L=sorted([b]+f,key=lambda x:int(x,16))
    for n in (1,2,3):
        c=lambda ss:[(w,a_('0x42d28a22')+encode(['(bytes32,bytes32,uint8,address)[]','uint256','uint256','uint256','address'],[[(vrs(x)[1],vrs(x)[2],vrs(x)[0],L[int.from_bytes(x[:32],'big')-RB-1]) if int.from_bytes(x[:32],'big')-RB-1<3 else (vrs(x)[1],vrs(x)[2],vrs(x)[0],L[0]) for x in ss],TS+3600,0,amt,Y]))]
        z=runr('multisig+%d'%n,w,None,a,c,L,n,amt,Y,{w:{'stateDiff':{mp(x,s0[0]):one for x in f}}})
        if z['ok']:return z
if _d==['f27']:go('1f2788f8',fourb)
