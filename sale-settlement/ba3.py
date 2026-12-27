import subprocess,json,sys
src=open('ba2.py').read().split("print('RESULT'")[0]
exec(src)
E='0x1a44076050125825900e736c501f859c50fe728c'
S1=Account.from_key(k(text='pq-standin-sale')); S2=Account.from_key(k(text='pq-standin-other'))
v.insert_account_storage(A,B+0x14,int(S1.address,16))
# digest: the 0x72746372 helper, same words the entry sends (read from its own call)
import io,contextlib
def traced(fn):
    fd=os.dup(1); t=open('/tmp/ba3.txt','w+'); sys.stdout.flush(); os.dup2(t.fileno(),1)
    try:r=fn()
    finally: sys.stdout.flush(); os.dup2(fd,1)
    return r,[json.loads(l) for l in open('/tmp/ba3.txt') if l.startswith('{"pc"')]
def run(sig):
    cp=v.snapshot(); r=traced(lambda:call(SIGNER,sig,False)); v.revert(cp); return r
r,L=run(bytes(64)+b'\x1b')
for i,j in enumerate(L):
    if j['opName']=='STATICCALL' and int(j['stack'][-2],16)==1: 
        off=int(j['stack'][-3],16); n=i
# digest = return word of 0x72746372 : first MLOAD after that call; take the MSTORE at off
dig=None
for j in L[:n]:
    if j['opName']=='MSTORE' and int(j['stack'][-1],16)==off and j['depth']==2: dig=int(j['stack'][-2],16).to_bytes(32,'big')
for a in range(n-40,n):
    if L[a]['opName']=='MSTORE' and int(L[a]['stack'][-1],16)==off: dig=int(L[a]['stack'][-2],16).to_bytes(32,'big')
print('digest',dig.hex())
def sg(a): g=a.unsafe_sign_hash(dig); return g.r.to_bytes(32,'big')+g.s.to_bytes(32,'big')+bytes([g.v])
def tail(L,m=14):
    for j in [j for j in L if j['opName'] in('SLOAD','CALL','STATICCALL','DELEGATECALL','REVERT','SSTORE')][-m:]:
        s=j['stack']; print('   ',j['depth'],hex(j['pc']),j['opName'],s[-1] if j['opName'] in('SLOAD','SSTORE') else s[-2][:44] if 'CALL' in j['opName'] else '')
r,L=run(sg(S2)); print('other key',r)
r,L=run(sg(S1)); print('sale key, no message sent',r); tail(L)
h_=lambda t,v_:k(encode([t,'uint256'],v_))
# EndpointV2.inboundPayloadHash: find slot from the trace (depth-3 SLOADs in the endpoint)
sl=[j['stack'][-1] for j in L if j['opName']=='SLOAD' and j['depth']>=3]; print('deep sloads',sl[-6:])
def nest(base):
    x=k(encode(['address','uint256'],['0x'+OFT.hex(),base])); x=k(encode(['uint32'],[30184])+x); x=k(PEER.rjust(32,b'\0')+x); return k(encode(['uint64'],[int(os.environ.get('NONCE','999'))])+x).hex()
all_={j['stack'][-1][2:].rjust(64,'0') for j in L if j['opName']=='SLOAD'}
x=[nest(b) for b in range(0,20) if nest(b) in all_]; print('slot',x)
v.insert_account_storage(E,int(x[0],16),int(W[2],16))
for j in ('0x'+OFT.hex(),): pass
r,L=run(sg(S1)); print('sale key, message verified',r); tail(L,22)
r2,_=run(sg(S2)); print('other key, message verified',r2)
