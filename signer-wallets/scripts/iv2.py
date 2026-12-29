import sys;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/t6053b')
from graph import *
import collections,time,os
while not os.path.exists('/tmp/w9/ivv.json'):time.sleep(5)
V=json.load(open('/tmp/w9/ivv.json'));C=collections.defaultdict(list)
for o in json.load(open('/tmp/w9/tc.json')):C[o['a']].append(o)
W=lambda a:sum(V[a].values());L=[a for a in V if W(a)>=1000];print('holders of 1,000 or more',len(L),flush=True)
code={}
for i in range(0,len(L),400):code.update(getcodes(L[i:i+400]))
IMP=0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;BCN=0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50;Z=0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3;P7=0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7
st=slots({a:[0,IMP,BCN,Z,P7] for a in L});tg={}
for a in L:
    c=code[a];s=st.get(a,{});m=re.search(r'(?:3d73|6f73|73)([0-9a-f]{40})5af4',c.hex())
    if c[:3]==b'\xef\x01\x00':tg[a]='0x'+c[3:23].hex()
    elif len(c)<100 and m:tg[a]='0x'+m.group(1)
    else:
        for k in(IMP,Z,P7):
            if s.get(k):tg[a]=f'0x{s[k]&(2**160-1):040x}'
        if a not in tg and s.get(BCN):
            b=f'0x{s[BCN]&(2**160-1):040x}'
            try:tg[a]='0x'+rpc('eth_call',[{'to':b,'data':'0x'+sel('implementation()')},hex(26733100)])[-40:]
            except Exception:pass
        if a not in tg and len(c)<900 and s.get(0) and b'\xf4' in c:tg[a]=f'0x{s[0]&(2**160-1):040x}'
tc=getcodes(sorted(set(tg.values())))
S=[bytes.fromhex(sel(x)) for x in('isValidSignature(bytes32,bytes)','isValidSignature(bytes,bytes)')]
EXP={'PQ-1','PQ-2','PQ-3','PQ-4','PQ-5','PQ-6','PQ-7','PQ-8','PQ-9','PQ-10','PQ-11','PQ-12','PQ-13','PQ-24','PQ-25','PQ-22'}
R=[]
for a in L:
    c=tc.get(tg.get(a),b'') or b'';full=c+code[a]
    R.append(dict(a=a,v=W(a),t=V[a],own=S[0] in full or S[1] in full,tgt=tg.get(a),dg=code[a][:3]==b'\xef\x01\x00',cards=[(o['f'],o['pt'],o['sev'],o['imp']) for o in C[a]],exp=sorted({o['pt'] for o in C[a]}&EXP)))
json.dump(R,open('/tmp/w9/ivr.json','w'));A=[r for r in R if r['own']]
print('answer isValidSignature',len(A),'without exposure card',sum(not r['exp'] for r in A))
for n,lo,hi in(('>=100k',1e5,9e99),('10k-100k',1e4,1e5),('1k-10k',1e3,1e4)):
    B_=[r for r in A if lo<=r['v']<hi];print(n,len(B_),round(sum(r['v'] for r in B_)),'no exposure',sum(not r['exp'] for r in B_),'delegated',sum(r['dg'] for r in B_))
for r in sorted(A,key=lambda r:-r['v']):
    if r['v']>=1e5 :print(r['a'],round(r['v']),{k:round(v) for k,v in r['t'].items()},'7702' if r['dg'] else '',r['exp'],[x[0].split('/')[0][:2]+'/'+x[0].split('/')[-1][:52] for x in r['cards']])
