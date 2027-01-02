src=open('read.py').read();exec(src[:src.index("R={r['f']")])
D={d['a']:d for d in json.load(open('/tmp/m79r2.json')).values()}
K=['229a1956','9797e886','3300f27e','d8f734c9','df4cd862','779a9dc9','ba0e1c1f','4109f7e5','057152db','ce8342b8','7b6e9ea7','d4304d2d','fd34e186']
O={}
for k in K:
    a=[x for x in D if x.startswith('0x'+k)][0];b=D[a]['b']
    m=multi([(a,s('getSupportedChains()')),(a,s('getOnRamps()')),(a,s('getOffRamps()')),(a,s('getPreviousPool()'))],b)
    try: C=decode(['uint64[]'],m[0][1])[0]
    except Exception: C=None
    r=[]
    for c in C or []:
        q=multi([(a,s('getRemotePool(uint64)')+encode(['uint64'],[c])),(a,s('getRemotePools(uint64)')+encode(['uint64'],[c])),(a,s('getRemoteToken(uint64)')+encode(['uint64'],[c]))],b)
        P=[]
        try: P=[decode(['bytes'],q[0][1])[0].hex()]
        except Exception:
            try: P=[x.hex() for x in decode(['bytes[]'],q[1][1])[0]]
            except Exception: pass
        try: T=decode(['bytes'],q[2][1])[0].hex()
        except Exception: T=None
        r.append((c,[p[-40:] if p.startswith('0'*24) or len(p)==40 else p for p in P],T and (T[-40:] if T.startswith('0'*24) or len(T)==40 else T)))
    O[k]=r;print(k,len(r) if C is not None else None,[x[0] for x in r])
json.dump(O,open('/tmp/rem.json','w'))
