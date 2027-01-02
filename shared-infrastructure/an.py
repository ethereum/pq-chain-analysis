import json,re,collections
R={r['f']:r for r in json.load(open('/tmp/m79.json'))};D=json.load(open('/tmp/m79r2.json'));S=json.load(open('/tmp/sel.json'))
Z=lambda a:not a or int(a,16)<2**20 or a.endswith('dead')
MESS=re.compile(r'-(dvn-ecdsa|dvn-signer|signer-quorum|dvn-ccip|zkbridge|snark|proof-verifier|sp1|plonk|groth|guardian-sig|oracle|bridge-comm|layerzero-dvns|ccip-comm|validator)')
app=[f for f in S['lz'] if not MESS.search(f)]
print('lz apps',len(app))
c=collections.Counter();w=[]
for f in app:
    d=D.get(f)
    if not d: c[('nod',)]+=1;continue
    sz=d.get('sz',{})
    o,dl=d['owner'],d['delegate'];v2=bool(d['endpoint'] and d['endpoint'].startswith('0x1a44'))
    def k(a,n): return 'none' if Z(a) else ('key' if not sz.get(n) else '7702' if sz[n]==23 else 'code')
    t=(('v2' if v2 else 'v1' if d['lzEndpoint'] else '?'),k(o,'owner'),k(dl,'delegate'));c[t]+=1
    if t[0]=='?' or (t[1]=='none' and t[2]=='none') or t[1]=='none' or (t[0]=='v2' and t[2]=='none'): w.append((t,f,o,dl))
for x in c.most_common():print(x)
for x in sorted(w):print(*x)
