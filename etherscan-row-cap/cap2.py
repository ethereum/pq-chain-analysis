# first page (1,000 rows) of each list for every card that cites an Etherscan list; full pages are flagged
import sys,re,subprocess,json,os; sys.path.insert(0,'/tmp/w14/fl')
from es import q
W=int(sys.argv[1]);O=f'/tmp/w14/cap2-{W}.jsonl'; D={json.loads(l)['f'] for p in __import__('glob').glob('/tmp/w14/cap2*.jsonl') for l in open(p)}
for f in open('/tmp/w14/cap_files.txt').read().split()[W::3]:
    if f in D: continue
    s=subprocess.run(['git','-C','/home/user/workspace/repo','show','origin/main:'+f],capture_output=True,text=True).stdout
    m=re.search(r'address: ["\']?(0x[0-9a-f]{40})',s); b=re.search(r'^block: (\d+)',s,re.M); st=re.search(r'^status: (\w+)',s,re.M)[1]
    if not m: continue
    a=m[1]; e=int(b[1]) if b else 26738500; n={}
    for act in('tokentx','txlist','txlistinternal','tokennfttx','token1155tx'):
        try: n[act]=len(q(module='account',action=act,address=a,startblock=0,endblock=e,page=1,offset=1000,sort='asc'))
        except Exception as x: n[act]=type(x).__name__
    open(O,'a').write(json.dumps(dict(f=f,a=a,b=e,st=st,n=n))+'\n')
