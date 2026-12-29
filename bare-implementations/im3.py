import json,time
from node import *
b=26732540
C=json.load(open('/tmp/w9/cards.json'));L=sorted({c['address'] for c in C if not c.get('proxy_of')});print(len(L),flush=True)
# scanner: calldata = address; returns size, flags for three 4-byte words found anywhere in the code
W=['52d1902d','7f26b83f','c7f505b2']
class Asm:
    def __init__(s): s.o=[];s.l={}
    def __call__(s,*x): s.o+=x;return s
def asm(src):
    OP=dict(STOP=0,ADD=1,SUB=3,LT=0x10,GT=0x11,EQ=0x14,ISZERO=0x15,OR=0x17,SHL=0x1b,SHR=0x1c,CDLOAD=0x35,EXTCODESIZE=0x3b,EXTCODECOPY=0x3c,POP=0x50,MLOAD=0x51,MSTORE=0x52,SLOAD=0x54,JUMP=0x56,JUMPI=0x57,JUMPDEST=0x5b,RETURN=0xf3,DUP1=0x80,DUP2=0x81,DUP3=0x82,DUP4=0x83,SWAP1=0x90,SWAP2=0x91)
    out=b'';lab={};fix=[]
    for t in src.split():
        if t.endswith(':'): lab[t[:-1]]=len(out);out+=b'\x5b'
        elif t[0]=='@': fix.append((len(out)+1,t[1:]));out+=b'\x61\0\0'
        elif t[0]=='#': v=bytes.fromhex(t[1:]);out+=bytes([0x5f+len(v)])+v
        else: out+=bytes([OP[t]])
    for p,n in fix: out=out[:p]+lab[n].to_bytes(2,'big')+out[p+2:]
    return out.hex()
# memory: 0x00 size,0x20,0x40,0x60 flags ; code copied at 0x100
body='#00 CDLOAD EXTCODESIZE DUP1 #00 MSTORE DUP1 #00 #0100 #00 CDLOAD EXTCODECOPY #00 loop: DUP2 DUP2 LT ISZERO @end JUMPI DUP1 #0100 ADD MLOAD #e0 SHR '
for i,w in enumerate(W): body+=f'DUP1 #{w} EQ ISZERO @s{i} JUMPI #01 #{0x20*(i+1):02x} MSTORE s{i}: '
body+='POP #01 ADD @loop JUMP end: #80 #00 RETURN'
code='0x'+asm(body)
SL=[0,1,2,3,4,5,6,7,8,9,10]
S2=['f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00','360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc','7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3']
rd='0x'+''.join(f'60{s:02x}5461{32*i:04x}52' for i,s in enumerate(SL))+''.join(f'7f{s}5461{32*(i+len(SL)):04x}52' for i,s in enumerate(S2))+f'61{32*(len(SL)+3):04x}5ff3'
def agg(calls,ov): 
    d='0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(a,True,x) for a,x in calls]]).hex()
    return decode(['(bool,bytes)[]'],bytes.fromhex(rpc('eth_call',[{'to':M,'data':d,'gas':'0x3b9aca00'},hex(b),ov])[2:]))[0]
R={};t=time.time()
try: R=json.load(open('/tmp/w9/im3.json'))
except Exception: pass
T=[a for a in L if a not in R];N=60;i=0
while i<len(T):
    c=T[i:i+N]
    try:
        x=agg([(QA,bytes.fromhex(a[2:].zfill(64))) for a in c],{QA:{'code':code}});y=agg([(a,b'') for a in c],{a:{'code':rd} for a in c})
        assert all(p[0] and len(p[1])==128 for p in x)
    except (RuntimeError,AssertionError) as e:
        if N==1: print('skip',c,e);i+=1;continue
        N=max(1,N//2);print('N',N,str(e)[:80],flush=True);continue
    for a,p,q in zip(c,x,y):
        w=lambda r,k:int.from_bytes(r[32*k:32*k+32],'big')
        R[a]=[w(p[1],0)]+[w(p[1],k) for k in(1,2,3)]+[[f'{w(q[1],k):x}' for k in range(len(SL)+3)]]
    i+=N
    if (i//N)%20==0: print(i,round(time.time()-t),flush=True);json.dump(R,open('/tmp/w9/im3.json','w'))
json.dump(R,open('/tmp/w9/im3.json','w'));print('DONE',len(R))
