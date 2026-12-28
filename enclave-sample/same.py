"""Which of the 91 enclave-wallet cards are the same card. Run from a clone, after
git fetch origin pull/6202/head:refs/tmp/p6202 pull/6203/head:refs/tmp/p6203 pull/6204/head:refs/tmp/p6204"""
import subprocess,re,collections,hashlib,difflib
g=lambda *a:subprocess.run(['git',*a],capture_output=True,text=True,cwd='.').stdout
C={}
for p in ('6202','6203','6204'):
    r=f'refs/tmp/p{p}'; b=g('merge-base','origin/main',r).strip()
    for f in g('diff','--name-only',b,r).split():
        if f.startswith(('triage/','findings/')): C[f.split('/')[-1]]=g('show',f'{r}:{f}')
n='contract-d056f1d4-wallets-fixed-signers.md'; C[n]=g('show','origin/main:findings/'+n) or g('show','origin/main:triage/'+n)
def N(t):
    t=re.sub(r'0x[0-9a-fA-F]{40}\b','<A>',t); t=re.sub(r'0x[0-9a-f]{64}\b','<W>',t); t=re.sub(r'0x[0-9a-f]{4,8}(…|\.\.\.)[0-9a-f]{4}','<A>',t); t=re.sub(r'contract-[0-9a-f]{8}','contract-<A>',t); t=re.sub(r'\b0x[0-9a-f]{8}\b','<A>',t)
    t=re.sub(r'(data: \'0x[0-9a-f]{8})[0-9a-f]+',r'\1<D>',t)
    return re.sub(r'\d[\d,.]*','<n>',t)
if __name__=='__main__':
    G=collections.defaultdict(list)
    for k,t in C.items():
        h=t[t.index('checks:'):t.index('\nsources:')]+t[t.index('## What'):t.index('### History')]+'\n'.join(re.findall(r'(?m)^(?:title|severity|justification|action|impact|unfixed|pattern|status):.*',t)); G[hashlib.sha1(N(h).encode()).hexdigest()[:8]].append(k)
    big=max(G.values(),key=len)
    print(len(C),'cards;',len(big),'the same after blanking')
    for k in sorted(C): print(k[:-3],'same' if k in big else 'different',sep='\t')
