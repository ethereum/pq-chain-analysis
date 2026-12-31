import sys; exec(open('clean.py').read().split("if __name__=='__main__':")[0])
C=json.load(open('cats.json'))['none']; C.sort(key=lambda a:-V[a])
def ops(c):
    # opcode walk without the metadata tail
    b=bytes.fromhex(c[2:]) if c.startswith('0x') else bytes.fromhex(c); n=len(b)
    if n>4:
        m=int.from_bytes(b[-2:],'big')
        if m<n and b[n-2-m:n-2-m+1] in(b'\xa1',b'\xa2',b'\xa3',b'\xa4',b'\x81',b'\x82',b'\x83',b'\x84'): n=n-2-m
    i=0; o=collections.Counter()
    while i<n: x=b[i]; o[x]+=1; i+=1+(x-0x5f if 0x60<=x<=0x7f else 0)
    return o
k=collections.defaultdict(list)
for a in C:
    c=code(a); im=IM.get(a)
    if len(c)<=4: t='code not read'
    else:
        o=ops(c); t='proxy, implementation known' if im else 'delegatecall in the code' if o[0xf4] or o[0xf2] else 'no delegatecall'
        if not im and len(c)<130 and '363d3d373d3d3d363d' in c: t='minimal clone'
    k[t].append(a)
for t,v in k.items(): print(t,len(v),round(sum(V[a] for a in v)/1e6))
for t,v in k.items():
    print('##',t)
    for a in v[:45]: print(round(V[a]/1e6),a,nm(a) or T.get(a,['',''])[0] if isinstance(T,dict) else nm(a),len(code(a))//2-1,IM.get(a),list({**G.get(a,{})}.items())[:3])
