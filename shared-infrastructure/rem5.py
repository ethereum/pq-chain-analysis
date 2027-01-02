src=open('read.py').read();exec(src[:src.index("R={r['f']")])
D={d['a']:d for d in json.load(open('/tmp/m79r2.json')).values()}
K=['06f9817a','44622f46','d4c6184d']
O={}
for k in K:
    a=[x for x in D if x.startswith('0x'+k)][0];b=D[a]['b'];a={'06f9817a':ad(multi([(a,s('getRouter()'))],b)[0]),'44622f46':ad(multi([(a,s('getRouter()'))],b)[0])}.get(k,a)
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
