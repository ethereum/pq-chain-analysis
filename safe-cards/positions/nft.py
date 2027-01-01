import sys,json,os;sys.path.insert(0,'/tmp/w14/fl')
from es import q
S=json.load(open('/tmp/w14/apos/S.json'));F='/tmp/w14/apos/nft.json';R=json.load(open(F)) if os.path.exists(F) else {}
first=json.load(open('/tmp/w14/apos/first.json'))
for a in sorted(S,key=lambda a:(a not in first)):
    if a in R: continue
    o={}
    r=q(module='account',action='tokennfttx',address=a,startblock=0,endblock=26738500,page=1,offset=1000,sort='desc')
    for t in r: o.setdefault(t['contractAddress'].lower(),[t['tokenName'][:40],[]])[1].append(t['tokenID'])
    R[a]={c:[n,sorted(set(i))] for c,(n,i) in o.items()};json.dump(R,open(F,'w'));print(a[:10],len(r),flush=True)
print('DONE',flush=True)
