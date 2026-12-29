# every instruction reachable from lzReceive in 0x04e051ff's code: constants are tracked, anything else is unknown, both branches of every JUMPI are followed
import sys
c=bytes.fromhex(open('code.hex').read()); N=len(c); JD=set(); i=0
while i<N:
    o=c[i]
    if o==0x5b: JD.add(i)
    i+=1+(o-0x5f if 0x60<=o<=0x7f else 0)
IN={0x01:2,0x02:2,0x03:2,0x04:2,0x05:2,0x06:2,0x07:2,0x08:3,0x09:3,0x0a:2,0x0b:2,0x10:2,0x11:2,0x12:2,0x13:2,0x14:2,0x15:1,0x16:2,0x17:2,0x18:2,0x19:1,0x1a:2,0x1b:2,0x1c:2,0x1d:2,0x20:2,0x30:0,0x31:1,0x32:0,0x33:0,0x34:0,0x35:1,0x36:0,0x37:-3,0x38:0,0x39:-3,0x3a:0,0x3b:1,0x3c:-4,0x3d:0,0x3e:-3,0x3f:1,0x40:1,0x41:0,0x42:0,0x43:0,0x44:0,0x45:0,0x46:0,0x47:0,0x48:0,0x50:-1,0x51:1,0x52:-2,0x53:-2,0x54:1,0x55:-2,0x58:0,0x59:0,0x5a:0,0x5c:1,0x5d:-2,0x5e:-3,0xf0:3,0xf1:7,0xf2:7,0xf4:6,0xf5:4,0xfa:6}
import re
def run(entry,st0):
    seen=set(); W=[(entry,st0)]; hit={}; und=0; steps=0
    while W:
        pc,st=W.pop(); 
        while True:
            if pc in JD: st=tuple(v if v in JD else None for v in st)
            k=(pc,st)
            if pc in JD:
                if k in seen: break
                seen.add(k)
            steps+=1
            if steps>3_000_000: print('LIMIT'); return hit,und,seen
            if pc>=N: break
            o=c[pc]; st=list(st)
            if o in(0xf1,0xf2,0xf4,0xfa,0xf0,0xf5,0x55,0x5d,0xff) or 0xa0<=o<=0xa4: hit.setdefault((o,pc),set()).add(tuple(st[-2:]) if o in(0xf1,0xfa) else (st[-1],))
            if o==0x5f: st.append(0); pc+=1
            elif 0x60<=o<=0x7f: n=o-0x5f; st.append(int.from_bytes(c[pc+1:pc+1+n],'big')); pc+=1+n
            elif 0x80<=o<=0x8f: n=o-0x7f; st.append(st[-n] if len(st)>=n else None); pc+=1
            elif 0x90<=o<=0x9f:
                n=o-0x8f
                while len(st)<n+1: st.insert(0,None)
                st[-1],st[-1-n]=st[-1-n],st[-1]; pc+=1
            elif o in(0,0xf3,0xfd,0xfe,0xff): break
            elif o==0x56:
                t=st.pop() if st else None
                if t is None: und+=1; break
                if t not in JD: break
                pc=t
            elif o==0x57:
                t=st.pop(); cd=st.pop() if st else None
                if t is None: und+=1; break
                if cd!=0 and t in JD: W.append((t,tuple(st)))
                if cd not in(None,0): break
                pc+=1
            elif 0xa0<=o<=0xa4: del st[-(o-0xa0+2):]; pc+=1
            elif o==0x5b: pc+=1
            else:
                n=IN.get(o)
                if n is None: break
                a=[st.pop() if st else None for _ in range(abs(n))]
                if n>=0:
                    v=None
                    if None not in a:
                        x=a
                        if o==1: v=(x[0]+x[1])%2**256
                        elif o==3: v=(x[0]-x[1])%2**256
                        elif o==0x16: v=x[0]&x[1]
                        elif o==0x1b: v=(x[1]<<x[0])%2**256 if x[0]<256 else 0
                        elif o==0x1c: v=x[1]>>x[0] if x[0]<256 else 0
                        elif o==0x15: v=int(x[0]==0)
                        elif o==0x14: v=int(x[0]==x[1])
                        elif o==0x17: v=x[0]|x[1]
                    st.append(v)
                pc+=1
            st=tuple(st)
    return hit,und,seen
h=c.hex(); m=re.search('6313137d6514(?:61(....)|60(..))57',h); e=int(m[1] or m[2],16); print('entry',hex(e))
hit,und,seen=run(e,(None,)); NM={0xf1:'CALL',0xf2:'CALLCODE',0xf4:'DELEGATECALL',0xfa:'STATICCALL',0xf0:'CREATE',0xf5:'CREATE2',0x55:'SSTORE',0xff:'SELFDESTRUCT',0x5d:'TSTORE'}
print('unknown jumps',und,'states',len(seen)); print(sorted((NM.get(o,'LOG'),pc,[tuple(hex(z) if z is not None else '?' for z in v) for v in list(s)[:3]]) for (o,pc),s in hit.items()))
hit,und,seen=run(0,()); print('whole contract: unknown',und,'states',len(seen)); print(sorted((NM.get(o,'LOG'),pc) for (o,pc) in hit))
