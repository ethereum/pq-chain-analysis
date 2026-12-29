from w21 import *
import w21
ts=int(rpc('eth_getBlockByNumber',[hex(B),False])['timestamp'],16)
a=lambda x:bytes.fromhex(x[2:])
def rl(x):
    if isinstance(x,list): return pre(b''.join(rl(y) for y in x),0xc0)
    return x if len(x)==1 and x[0]<128 else pre(x,0x80)
def pre(b,o):
    if len(b)<56: return bytes([o+len(b)])+b
    l=len(b).to_bytes((len(b).bit_length()+7)//8,'big'); return bytes([o+55+len(l)])+l+b
I=lambda n:n.to_bytes((n.bit_length()+7)//8,'big')
def exe(w,n):
    fn=int(ec(w,'0x'+cd('fullNonce(address)',['address'],[X]).hex()),16);amt=bal(None,w);print('threshold',int(get(w,'threshold()'),16),'fullNonce',fn)
    raw=rl([I(fn),I(500*10**9),I(500000),a(Y),I(amt),b'',I(1),b'',b'']);h=keccak(raw)
    def mk(ks):
        g=[rsv(k,h) for k in ks];return cd('execute(uint8[],bytes32[],bytes32[],bytes)',['uint8[]','bytes32[]','bytes32[]','bytes'],[[x[0] for x in g],[x[1] for x in g],[x[2] for x in g],raw])
    return run('execute-multisig',w,None,mk,K,lambda A:{mp(x,0):one for x in A},n)
def bitgo(w,kind):
    # signer array at slot 0; the caller itself counts as one signer in kind 'call'
    e=int.from_bytes(keccak(W(0)),'big');amt=bal(None,w)
    seqid=int(get(w,'getNextSequenceId()'),16);exp=ts+3600;h=keccak(b'ETHER'+a(Y)+W(amt)+W(exp)+W(seqid));print('len',rpc('eth_getStorageAt',[w,'0x0',hex(B)])[-2:],'seq',seqid)
    if kind=='call':
        C=addr(K[0])
        def mk(ks):  # K[0] is the caller; needs the other's signature
            sg=sign(ks[1],h) if len(ks)>1 else sign(ks[0],h)
            return bytes.fromhex('97f6c448')+encode(['uint256','uint256','bytes','uint256','address','bytes'],[amt,exp,b'',seqid,Y,sg])
        w21.X=C
        import cards
        globals()['X']=C
        r=run('two-of-three, one calls',w,None,mk,K,lambda A:{f'0x{e+i:064x}':'0x'+pad(x).hex() for i,x in enumerate(A)},2);w21.X='0x00000000000000000000000000000000000a77ac';globals()['X']=w21.X;r['X']=C;return r
    def mk(ks):
        s=[sign(k,h) for k in ks];s=s if len(s)==2 else [s[0],b'']
        return cd('sendMultiSig(address,uint256,bytes,uint256,uint256,bytes,bytes)',['address','uint256','bytes','uint256','uint256','bytes','bytes'],[Y,amt,b'',exp,seqid,s[0],s[1]])
    return run('sendMultiSig, two signatures',w,None,mk,K,lambda A:{f'0x{e+i:064x}':'0x'+pad(x).hex() for i,x in enumerate(A)},2)
def spend14(w,t):
    q=int(rpc('eth_getStorageAt',[w,'0x4',hex(B)]),16);nn=int(rpc('eth_getStorageAt',[w,'0x3',hex(B)]),16);amt=bal(t,w)
    m=a(rpc('eth_call',[{'to':w,'data':'0xc1278cc5'+(pad(X)+W(amt)+pad(t)+W(nn)).hex()},hex(B)]));h=ms(m);print('signerNum',q,'nonce',nn)
    def mk(ks):
        g=[rsv(k,h) for k in ks];return bytes.fromhex('0adcf464')+encode(['address','uint256','address','uint8[]','bytes32[]','bytes32[]'],[X,amt,t,[x[0] for x in g],[x[1] for x in g],[x[2] for x in g]])
    return run('spend',w,t,mk,K,lambda A:{mp(x,1):one for x in A},q)
JJ=((exe,('0x8c33d309157553d69413d98ea853424689c0c2b1',3)),(bitgo,('0x8e3a4a7208aa489cc0a1c7290070811b07e60c87','call')),(bitgo,('0xb61695537801cdb6ada7390d44e887c9db7dd87d','sig')),(spend14,('0x14a635549fc5d087d39a0cd1339345b8b8c6fdba',U)))
for f,x in [JJ[int(i)] for i in sys.argv[1].split(',')]:
    try:RES[x[0]]=f(*x)
    except Exception as e:print('FAIL',x[0],type(e).__name__,str(e)[:300])
yaml.safe_dump(RES,open('/tmp/w9/w21-c'+sys.argv[1]+'.yaml','w'))
w='0x139cfd93dbaf2682b2ceae7aef2465470cfb9ee3';ow=decode(['address[]'],bytes.fromhex(get(w,'getOwners()')[2:]))[0]
d='0x'+cd('replaceOwner(address,address)',['address','address'],[ow[0],M]).hex()
print('139c owners',ow,[codes([o],B)[o][0] for o in ow]);print('replace owner by a contract, from the wallet:',ec(w,d,None,w),'from an owner:',ec(w,d,None,ow[0]))
