# holdline.py LISTFILE POSDIR: the line on what a Safe holds, from positions/table.py, with what value.usd leaves out
import sys,json,re,glob,os
W=os.environ['SW'];T=json.load(open(sys.argv[2]+'/table.json'));P=json.load(open('sf/tool.json'));TK=json.load(open('/home/user/workspace/rhf/tools/tokens.json'));D={d.get('symbol') for d in TK['deposits']+TK['vaults']}
M=lambda v:f'${v/1e6:,.2f}M' if v>=999500 else f'${v/1e3:,.0f}k'
for a in open(sys.argv[1]).read().split():
    t=T[a];f=glob.glob(f'{W}/triage/*{a[2:10]}-owner-ecdsa-keys.md')
    if not f: print('no card',a);continue
    f=f[0];s=open(f).read();agg={}
    for u,sy in t['pos']: agg[sy]=agg.get(sy,0)+u
    L=sorted(agg.items(),key=lambda x:-x[1]);IN=[x for x in L if x[0]=='ETH' or x[0] in P or x[0] in D];OUT=[x for x in L if x not in IN and x[1]>=5000]
    l='- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block\'s prices: '+', '.join(f'{k} {M(v)}' for k,v in IN[:6] if v>=1000)+'.'
    if OUT: l+=' `value.usd` doesn\'t count '+', '.join(f'{k} {M(v)}' for k,v in OUT[:7])+'.'
    if t['debt']: l+=f" It owes {M(t['debt'])}."
    s,n=re.subn(r'- What it holds, [^\n]*',lambda m:l,s,count=1);assert n,f
    open(f,'w').write(s);v=int(re.search(r'(?m)^  usd: (\d+)',s)[1]);c=sum(x[1] for x in IN);print(f.split('/')[-1],v,c,'DIFF' if abs(v-c)>.01*v+2000 else '',OUT[:5])
