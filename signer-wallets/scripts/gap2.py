import sys;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/t6053b')
from graph import *
import hashlib,collections,os,time
while not os.path.exists('/tmp/w9/gapv.json'):time.sleep(5)
L=list(json.load(open('/tmp/w9/gapv.json')))
code={}
for i in range(0,len(L),800): code.update(getcodes(L[i:i+800]));print(i,flush=True)
def norm(c):
    if len(c)>60:
        n=int.from_bytes(c[-2:],'big')
        if n<200 and c[-n-2:-n-1] in(b'\xa1',b'\xa2',b'\xa3',b'\xa4'):c=c[:-n-2]
    o=bytearray();i=0
    while i<len(c):
        b=c[i];o.append(b)
        if 0x60<=b<=0x7f:
            w=b-0x5f;o+=b'\0'*w if w in(20,32) else c[i+1:i+1+w];i+=w
        i+=1
    return hashlib.sha256(bytes(o)).hexdigest()[:16]
IMP=0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;BCN=0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50
st=slots({a:[0,IMP,BCN] for a in L if 0<len(code[a])<2500})
tgt={}
for a in L:
    c=code[a];s=st.get(a,{})
    if c[:10]==bytes.fromhex('363d3d373d3d3d363d73'):tgt[a]='0x'+c[10:30].hex()
    elif IMP in s:tgt[a]=f'0x{s[IMP]&(2**160-1):040x}'
    elif 0 in s and len(c)<700 and b'\xf4' in c:tgt[a]=f'0x{s[0]&(2**160-1):040x}'
tc=getcodes(sorted(set(tgt.values())))
F={a:norm(tc[tgt[a]]) if a in tgt and tc.get(tgt[a]) else norm(code[a]) if code[a] else 'empty' for a in L}
json.dump(dict(F=F,tgt=tgt),open('/tmp/w9/gapf.json','w'));print('families',len(set(F.values())),'proxies',len(tgt))
