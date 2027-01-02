import re
N={w:i for i,w in enumerate('zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen'.split())}
t=open('routes-all.out').read();odd=[];low=[];unk=[];ok=0;n=0
for b in re.split(r'(?m)^== ',t)[1:]:
    h,*r=b.strip().split('\n');n+=1;w=h.split()[0];m=re.search(r"CARD: (\[.*?\]) peers (\d+)",h);k=None
    q=re.search(r'(?:recovers?|derives?|forges?) (?:any |only )?(\w+)',m[1])
    if q: k=N.get(q[1])
    R=[(int(x.split()[0]),x.split()[2]) for x in r if re.match(r'\s+\d+ 3\d{4} ',x)]
    bad=[x for x in r if 'no receive' in x or 'no uln' in x]
    if bad: odd.append((w,len(bad)))
    if not R: unk.append((w,'no route read',m[2]));continue
    mn=min(R)
    if mn[0]>=90: unk.append((w,'quorum unread',mn));continue
    if k is None: unk.append((w,m[1],mn));continue
    if mn[0]<k: low.append((w,'card',k,'weakest',mn,'routes',len(R)))
    elif mn[0]>k: odd.append((w,'card lower',k,mn))
    else: ok+=1
print(n,'ok',ok);print('LOW',*low,sep='\n ');print('UNK',*unk,sep='\n ');print('ODD',*odd,sep='\n ')
