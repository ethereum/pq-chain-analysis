import json,base64,sys
S=json.load(open('searchT.json'));pre={}
for a in S: pre.setdefault(a[2:8],[]).append(a)
H={}
for f in sys.argv[2:]:
    for x in open(f).read().strip().split('|'):
        b=base64.b64decode(x).hex();a='0x'+b[:40]
        for i in range(40,len(b),6):
            for t in pre[b[i:i+6]]: H.setdefault(a,set()).add(t)
json.dump({a:sorted(t) for a,t in H.items()},open(sys.argv[1],'w'))
print(len(H),sum(map(len,H.values())))
for a in ('0x7c5aaa2a','0xdd82875f','0x7ee29373'):
    for h in H:
        if h.startswith(a): print(h,[S[t]['sym'] for t in H[h]])
