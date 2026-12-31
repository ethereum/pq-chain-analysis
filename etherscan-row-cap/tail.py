# every saved list must have nothing after its last row
import sys,json,glob;sys.path.insert(0,'/tmp/w14/fl')
from es import q
END=26738500;n=bad=0
for f in sorted(glob.glob('/tmp/w14/fl/es/*.json')):
    d=json.load(open(f))
    if 's' not in d: continue
    for act in('tokentx','txlist','txlistinternal'):
        L=d.get(act)
        if not L or len(L)<900: continue
        b=max(int(t['blockNumber']) for t in L);n+=1
        r=q(module='account',action=act,address=d['s'],startblock=b+1,endblock=END,page=1,offset=1000,sort='asc') if b<END else []
        if r: bad+=1;print('GAP',d['s'],act,len(L),b,len(r),flush=True)
print('lists of 900 rows or more:',n,'with rows behind them:',bad)
