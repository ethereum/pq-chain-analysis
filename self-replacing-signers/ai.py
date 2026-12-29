# abstract run of a contract: per selector, which events its paths reach. ai.run(bytes) -> {sel:{events}}
def pre(b):
    n=len(b); jd=bytearray(n+1); i=0; im={}
    while i<n:
        x=b[i]
        if x==0x5b: jd[i]=1
        if 0x60<=x<=0x7f:
            k=x-0x5f; im[i]=int.from_bytes(b[i+1:i+1+k].ljust(k,b'\0'),'big'); i+=1+k
        else: i+=1
    return jd,im
IN={0x01:2,0x02:2,0x03:2,0x04:2,0x05:2,0x06:2,0x07:2,0x08:3,0x09:3,0x0a:2,0x0b:2,0x10:2,0x11:2,0x12:2,0x13:2,0x14:2,0x15:1,0x16:2,0x17:2,0x18:2,0x19:1,0x1a:2,0x1b:2,0x1c:2,0x1d:2,0x1e:1,0x20:2,0x31:1,0x35:1,0x37:3,0x39:3,0x3b:1,0x3c:4,0x3e:3,0x3f:1,0x40:1,0x49:1,0x50:1,0x51:1,0x52:2,0x53:2,0x54:1,0x55:2,0x5c:1,0x5d:2,0x5e:3,0xa0:2,0xa1:3,0xa2:4,0xa3:5,0xa4:6,0xf0:3,0xf1:7,0xf2:7,0xf4:6,0xf5:4,0xfa:6}
NOOUT={0x37,0x39,0x3c,0x3e,0x50,0x52,0x53,0x55,0x5d,0x5e,0xa0,0xa1,0xa2,0xa3,0xa4}
M=(1<<256)-1; A20=(1<<160)-1
def reverts(b,im,pc):
    for _ in range(70):
        if pc>=len(b): return True
        x=b[pc]
        if x in(0xfd,0xfe): return True
        if x in(0x00,0xf3,0xff,0x57,0x55,0xf1,0xa0,0xa1,0xa2,0xa3,0xa4): return False
        if x==0x56: return False
        pc+=1+(x-0x5f if 0x60<=x<=0x7f else 0)
    return False
def run(b,cap=3000000,per=40):
    jd,im=pre(b); n=len(b); seen={}; ev={}; todo=[(0,(),0)]; steps=0
    def E(sel,e): ev.setdefault(sel,set()).add(e)
    while todo and steps<cap:
        pc,st,sel=todo.pop(); st=list(st)
        while pc<n:
            steps+=1; x=b[pc]
            if 0x5f<=x<=0x7f:
                v=im.get(pc,0)
                if x==0x63:
                    if v==0xa9059cbb: E(sel,'xfer')
                    elif v==0x23b872dd: E(sel,'xferFrom')
                    elif v==0x1626ba7e: E(sel,'1271')
                elif v==0x8fc: E(sel,'t2300')
                elif x==0x7f and v>>224==0xa9059cbb: E(sel,'xfer')
                elif x==0x7f and v>>224==0x1626ba7e: E(sel,'1271')
                st.append(v); pc+=1+x-0x5f; continue
            if 0x80<=x<=0x8f:
                k=x-0x7f; st.append(st[-k] if len(st)>=k else None); pc+=1; continue
            if 0x90<=x<=0x9f:
                k=x-0x8f
                if len(st)<k+1: st=[None]*(k+1-len(st))+st
                st[-1],st[-1-k]=st[-1-k],st[-1]; pc+=1; continue
            if x==0x5b: pc+=1; continue
            if x in(0x00,0xf3,0xfd,0xfe): break
            if x==0xff: E(sel,'selfdestruct'); break
            if x==0x56:
                t=st.pop() if st else None
                if not isinstance(t,int) or t>=n or not jd[t]:
                    E(sel,'lost') ; break
                sig=(t,sel,tuple(v if isinstance(v,int) and v<n and jd[v] else (v if isinstance(v,str) else None) for v in st[-14:]))
                c=seen.get((t,sel))
                if c is None: seen[(t,sel)]={sig}
                elif sig in c or len(c)>=per: break
                else: c.add(sig)
                pc=t; continue
            if x==0x57:
                t=st.pop() if st else None; c=st.pop() if st else None
                if isinstance(c,str) and c[0] in 'SN' and c!='SEL':
                    fr=reverts(b,im,pc+1); tr=isinstance(t,int) and t<n and reverts(b,im,t+1)
                    # c true jumps. S = has code
                    if fr and not tr: E(sel,'nocode' if c[0]=='N' else 'codeonly')
                    elif tr and not fr: E(sel,'nocode' if c[0]=='S' else 'codeonly')
                    else: E(sel,'gate?')
                if isinstance(c,str) and c=='OS': E(sel,'originsender')
                ns=sel
                if isinstance(c,tuple): ns=c[1]
                if isinstance(t,int) and t<n and jd[t] and c!=0:
                    sig=(t,ns,tuple(v if isinstance(v,int) and v<n and jd[v] else (v if isinstance(v,str) else None) for v in st[-14:])); q=seen.setdefault((t,ns),set())
                    if sig not in q and len(q)<per: q.add(sig); todo.append((t,tuple(st),ns))
                if isinstance(c,int) and c!=0: break
                pc+=1; continue
            if x==0x33: st.append('C'); pc+=1; continue
            if x==0x32: st.append('O'); pc+=1; continue
            k=IN.get(x)
            if k is None: st.append(None); pc+=1; continue
            if len(st)<k: st=[None]*(k-len(st))+st
            a=st[-1]; r=None
            c=st[-2] if k>1 else None
            if x==0x3b: r='S' if a=='C' else None
            elif x==0x3f: r='H' if a=='C' else None
            elif x==0x15:
                if isinstance(a,int): r=int(a==0)
                elif a=='S': r='N'
                elif a=='N': r='S'
                elif isinstance(a,tuple): r=None
            elif x==0x14:
                if isinstance(a,int) and isinstance(c,int): r=int(a==c)
                elif isinstance(a,int) and c=='SEL': r=('eq',a)
                elif isinstance(c,int) and a=='SEL': r=('eq',c)
                elif {str(a),str(c)}=={'C','O'}: r='OS'
                elif 'H' in(a,c): r='S?' 
                elif 'S' in(a,c) and 0 in(a,c): r='N'
            elif x in(0x10,0x11):
                if isinstance(a,int) and isinstance(c,int): r=int(a<c if x==0x10 else a>c)
                elif (x==0x10 and a==0 and c=='S') or (x==0x11 and a=='S' and c==0): r='S'
                elif 'S' in(a,c): r='N' if (x==0x10 and a=='S' and c==1) else None
            elif x==0x1c:
                if a==0xe0: r='SEL'
                elif isinstance(a,int) and isinstance(c,int): r=c>>a if a<256 else 0
            elif x==0x04 and c==1<<224: r='SEL'
            elif x==0x16:
                if isinstance(a,int) and isinstance(c,int): r=a&c
                elif a==A20 or c==A20: r=c if a==A20 else a
                elif 'SEL' in(a,c) and 0xffffffff in(a,c): r='SEL'
                elif 'S' in(a,c) and 1 in (a,c): r='S'
                elif 'N' in(a,c) and 1 in (a,c): r='N'
            elif isinstance(a,int) and isinstance(c,int):
                if x==0x01: r=(a+c)&M
                elif x==0x03: r=(a-c)&M
                elif x==0x02: r=(a*c)&M
                elif x==0x1b: r=(c<<a)&M if a<256 else 0
                elif x==0x17: r=a|c
            if x in(0xf1,0xf2):
                to,val=st[-2],st[-3]
                E(sel,'call')
                if to==1: E(sel,'ec')
                elif val!=0: E(sel,'pay:'+('caller' if to=='C' else 'other'))
            elif x==0xfa and c==1: E(sel,'ec')
            elif x==0xf4: E(sel,'dc')
            elif x==0x55: E(sel,'sstore')
            del st[-k:]
            if x not in NOOUT: st.append(r)
            pc+=1
    if steps>=cap: E(0,'CAP')
    return ev
if __name__=='__main__':
    import sys; b=bytes.fromhex(open(sys.argv[1]).read().strip().replace('0x',''))
    for s,e in run(b).items(): print(hex(s),sorted(e))
