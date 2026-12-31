import sys; exec(open('reach.py').read().split("tg=[a for a in V")[0])
def ghost(b,al):
    h=b[2:]
    for k in(2,4,6):
        if h[:k]=='0'*k and any(y!=b and y[2:].startswith(h[k:]) for y in al): return True
        if any(y!=b and y[2:].endswith(h[:-k]) and h[-k:]=='0'*k for y in al): return True
    return False
up0=up
def up(a):
    u=up0(a); al=set(u)|set(G.get(a,{}))|set(X.get(a,{})); return {b:l for b,l in u.items() if not ghost(b,al)}
NM=json.load(open(D+'src.json')); nm=lambda a:(lambda v:v if isinstance(v,str) else (v.get('name') or v.get('ContractName') or '') if isinstance(v,dict) else str(v[0]) if v else '')(NM.get(a))
def ends(a,seen=(),d=0):
    # the last accounts on every way up
    u={b:l for b,l in up(a).items() if b not in seen and b!=a}
    if not u or d>5: yield a,seen; return
    for b in u:
        if is_ms(b): yield b,seen+(a,)
        elif len(code(b))<=4: yield b,seen+(a,)
        else: yield from ends(b,seen+(a,),d+1)
if __name__=='__main__':
    C=collections.defaultdict(list)
    for a in V:
        if V[a]<1e7: continue
        if is_ms(a): C['multisig itself'].append(a); continue
        if list(paths(a)): C['multisig'].append(a); continue
        u=up(a)
        if not u: C['none'].append(a); continue
        E_=[(e,p) for e,p in ends(a)]
        C['key' if any(len(code(e))<=4 for e,_ in E_) else 'other'].append(a)
    for k,v in C.items(): print(k,len(v),round(sum(V[a] for a in v)/1e6))
    json.dump(C,open('cats.json','w'))
    for k in('key','other'):
        print('#',k)
        for a in sorted(C[k],key=lambda a:-V[a]): print(round(V[a]/1e6),a,nm(a),[(e,nm(e),up(p[-1]).get(e) if p else '',[x[:10] for x in p[1:]]) for e,p in ends(a)][:3])
