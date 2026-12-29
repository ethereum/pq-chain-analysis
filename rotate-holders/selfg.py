"""Cards counted as holding whose setter only the contract itself may call: who gets it to call itself?"""
import sys,json,re;sys.argv=['x','/tmp/x.out'];sys.path.insert(0,'../rotate')
import scan
V=json.load(open('/tmp/w8/verdict.json'))
G=re.compile(r'(msg\.sender|_msgSender\(\)|caller)\s*[!=]=\s*(address\(this\)|this\b|address\(self\))|address\(this\)\s*[!=]=\s*(msg\.sender|_msgSender)|\bonly(Self|Wallet|This|ByWallet|MultiSig|Multisig|Contract|SelfCall|ByThis|Factory|Verifier|EntryPointOrSelf|OwnerOrSelf|SelfOrOwner)\b|\bauthorized\b',re.I)
out=[]
for n,c in V.items():
    if not n.endswith('rotate-signer-before-migrating') or c['result']!='holds': continue
    if c['how']=='ok' : continue
    act=str(c['action']);t=open(f'/home/user/wmain/fixed/{n}.md').read()
    names=[w for w in re.findall(r'\b([a-zA-Z_]\w+)\b',act) if re.search('[a-z][A-Z]',w)]+([c['fn'].split('(')[0]] if c['fn'] else [])
    m=re.search(r"proxy_of: '(0x\w+)",t);A=[m[1]] if m else []
    A+=[c['a']]+re.findall(r"source: '(0x[0-9a-fA-F]{40})",t)
    for a in list(dict.fromkeys(x.lower() for x in A))[:4]:
        try: D=scan.src(a)
        except Exception: print("nosrc",a,n[:-31],flush=True);continue
        if not D['s']: continue
        T=scan.strip('\n'.join(D['s'].values()));F=scan.funcs(T);M=scan.funcs(T,'modifier');hit=[]
        for w in dict.fromkeys(names):
            for h,b in F.get(w,[]):
                x=h+b+''.join(''.join(p+q for p,q in M.get(k,[])) for k in M if re.search(rf'\b{k}\b',h))
                if G.search(x): hit.append((w,G.search(x)[0]))
        if hit: print(n[:-31],c['how'][:26],c['usd'],hit[:2],flush=True);break
print('done')
