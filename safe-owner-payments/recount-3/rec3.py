# rebuild the whose readings: W=worktree DRY=1 python3 rec2.py
import os,re,glob,json
from fin3 import *
W=os.environ['W'];DRY=os.environ.get('DRY')
MM=lambda v:f'${v/1e6:,.1f}M' if v>=999500 else f'${v/1e3:,.0f}k'
JJ=lambda L:L[0] if len(L)==1 else ', '.join(L[:-1])+' and '+L[-1]
Q0="- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers."
HD="- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. "
def text(s,e,v,w=''):
    t=HD;big=lambda d:sorted(((x,a) for a,x in d.items() if x>=max(1000,.002*e['T'])),reverse=True)
    if e["i"]<500 and e["o"]>=500: t+=f"The owners' accounts paid in nothing and took out {MM(e["o"])}. "
    elif e["i"]>=500: t+=f"The owners' accounts{', with their own smart accounts,' if e['acc'] else ''} paid in {MM(e['i'])} and took out {MM(e['o']) if e['o']>=500 else 'nothing'}. "
    fo=big(e['form'])
    if fo: t+=JJ([f'{a[:10]} left {MM(x)}' for x,a in fo[:3]])+(', and each was an owner before. ' if len(fo)>1 else ', and it was an owner before. ')
    fu=big(e['fund'])
    if fu: t+=JJ([f'{a[:10]} left {MM(x)}' for x,a in fu[:3]])+(', and each' if len(fu)>1 else ', and it')+' had sent ETH to an owner who then ran the Safe. '
    lab=lambda a:a[:10] if a[0]=='0' else f'tokens supplied for it by {a[5:15]}'
    pas=sum(x for x,_ in e['ps'])
    if pas>.01*e['T']:
        P_=[x for x in e['ps'] if x[0]>.002*e['T']];t+=f"Of that, {MM(sum(x for x,_ in P_))} had reached an owner within the week before from {JJ([a[:10] for _,a in P_])}, which had sent no owner ETH before the owner ran the Safe. "
    else: pas=0
    if e['ot']>=1000 and v=='mixed' and e['ot']<.01*e['T']: t+=f"Other accounts left {MM(e['ot'])}. "
    elif v=='open' and w.startswith('covers') and e['ot']<1000: pass
    elif e['ot']>=1000: t+=f"Other accounts left {MM(e['ot'])}"+(', less than 1% of what came in. ' if v=='operator' else f", the largest {lab(e['top'][0][1])} with {MM(e['top'][0][0])}, and nothing shows whose that is. ")
    elif v=='operator' or (v=='mixed' and not e['ot']>=1000): t+='No other account paid in. '
    if v=='operator': t+="So the money is read as the owners' own."
    elif v=='mixed': t+=("What others left is less than the Safe holds, so part" if e['i']-e['o']+sum(e['fund'].values())+sum(e['form'].values())<=1000 else 'So part')+" is the owners' own and part isn't shown to be."
    elif w=='no owner part': t+="No owner, and no account shown to have funded one, is among the payers."
    elif w.startswith('covers'): t+=f"All that is less than half of what the Safe holds, {MM(e['H'])}, and where the rest came from isn't shown."
    else: t+="The owners have taken out more than they paid in, so nothing the Safe holds is shown to be theirs."
    return t
if __name__=='__main__':
    n=collections.Counter()
    for s in sorted(R):
        p=s[2:10]
        if p in HELP: continue
        e=ev(s);v,w,sh=verdict(e);f=(glob.glob(f'{W}/triage/*-{p}-owner-ecdsa-keys.md')+glob.glob(f'{W}/findings/*-{p}-owner-ecdsa-keys.md'))
        if not f: print(p,'NO FILE');continue
        f=f[0];c=open(f).read();w0=re.search(r'(?m)^  whose: *(\S*)',c)[1];st=re.search(r'(?m)^status: (.*)$',c)[1]
        m=re.search(r'(?m)^- Whose money: .*$',c);has=bool(m)
        if v=='open' and not w0: continue
        t=text(s,e,v,w)
        kindc=('confirmed' if st!='candidate' else 'value' if (w0 or 'open')!=v else 'figures' if not has or m[0]!=t else 'same')
        n[kindc]+=1
        if kindc=='confirmed':
            print('CONF',p,w0,'->',v,'|',(m[0][-330:] if has else '-'),'\n      NEW',t[len(HD):]);continue
        if has and 'paid-by' in m[0] and w0==v: n['kept: rests on checks']+=1;print('KEPT',p,w0,m[0][13:150]);continue
        print(kindc,p,w0 or 'open','->',v,'|',t[len(HD):][:420])
        if DRY: continue
        c=c.replace(m[0],t) if has else c
        c=re.sub(r'(?m)^  whose: *\S*$','  whose:'+('' if v=='open' else ' '+v),c,count=1)
        if not has:
            j=c.index('### Questions');c=c[:j].rstrip('\n')+'\n'+t+'\n\n'+c[j:]
        if v!='open' and '### Questions' in c:
            j=c.index('### Questions');h=c.index('### History');qs=[l for l in c[j:h].split('\n') if l.startswith('- ')];keep=[l for l in qs if 'Whose money is it' not in l]
            c=c[:j]+('### Questions\n\n'+'\n'.join(keep)+'\n\n' if keep else '')+c[h:]
        if v=='open' and 'Whose money is it' not in c:
            h=c.index('### History');c=c[:h]+'### Questions\n\n'+Q0+'\n\n'+c[h:]
        c=c.rstrip('\n')+("\n- 2026-12-31: `whose` " +(f"changed from {w0 or 'open'} to {v}" if (w0 or 'open')!=v else 'kept, amounts recounted')+": payers read again by full address, equal payments each counted (#6709).\n")
        L=len(c[c.index('## Reviewer notes'):])
        if L>3000: print('  TOO LONG',p,L)
        open(f,'w').write(c)
    print(n)
