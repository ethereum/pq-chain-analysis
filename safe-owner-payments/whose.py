# whose.py: write `whose: operator` with checks of the owners' own payments. SW=worktree python3 whose.py  (all owner-key cards of ownerpay.txt found in triage/ that still have whose open)
import sys,glob
sys.argv=sys.argv[:1]
from safegen import *
import datetime
PR={'a0b8':('0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48','USDC',6,1),'dac1':('0xdac17f958d2ee523a2206206994597c13d831ec7','USDT',6,1),'ae7a':('0xae7ab96520de3a18e5e111b5eaab095312d7fe84','stETH',18,1530),'7f39':('0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0','wstETH',18,1900),'2260':('0x2260fac5e5542a773aa44fbcfedf7c193bc2c599','WBTC',8,48000),'cbb7':('0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf','cbBTC',8,48000),'6b17':('0x6b175474e89094c44da98b954eedeac495271d0f','DAI',18,1),'83f2':('0x83f20f44975d03b1b09e64809b757c47f942beea','sDAI',18,1.2),'cd5f':('0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee','weETH',18,1650),'9d39':('0x9d39a5de30e57443bff2a8307a4256c8797a3497','sUSDe',18,1.2),'4c9e':('0x4c9edd5852cd905f086c759e8383e09bff1e68b3','USDe',18,1),'dc03':('0xdc035d45d973e3ec169d2276ddab16f1e407384f','USDS',18,1),'98c2':('0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c','aEthUSDC',6,1),'4d5f':('0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8','aEthWETH',18,1530),'0b92':('0x0b925ed163218f6662a35e0f0371ac234f9e9371','aEthwstETH',18,1900),'2387':('0x23878914efe38d27c4d67ab83ed1b93a74d4086a','aEthUSDT',6,1),'a129':('0xa1290d69c65a6fe4df752f95823fae25cb99e5a7','rsETH',18,1650)}
TR='0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef';SR='0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d'
P={l.split()[0]:[y.split(',') for y in l.split()[1:]] for l in open(os.path.dirname(os.path.abspath(__file__))+'/ownerpay.txt')}
L2={l.split()[0]:l.split()[1].split(',') for l in open(os.path.dirname(os.path.abspath(__file__))+'/ownerpay2.txt')}
P.update({l.split()[0]:[y.split(',') for y in l.split()[2:]] for l in open(os.path.dirname(os.path.abspath(__file__))+'/ownerpay2.txt')})
N=json.load(open('/tmp/w12/net.json'));pad=lambda a:'0x'+'0'*24+a[2:]
def held(a,vu):
    d=sum(v[1]/1e8 for v in N.get(a,{}).values() if v!='ERR' and v[1]>v[0]//100);return max(S[a]['usd']-d,0)+vu,d>0
def num(v,d): x=v/10**d;return f'{x:,.0f}' if x>=100 else f'{x:,.2f}'
def pay(a,o,k,b,role='owner'):
    if k!='ETH':
        t,sy,d,pr=PR[k];L=rpc('eth_getLogs',[{'address':t,'fromBlock':hex(b),'toBlock':hex(b),'topics':[TR,pad(o),pad(a)]}])['result'];assert L,(a,k,b)
        v=max(int(l['data'],16) for l in L);assert len(L)<=3
        return sy,d,pr,v,lambda i:q(i,[f'logs: "{t}"',f'topic: "{TR}"',f'topics: ["{pad(o)}", "{pad(a)}"]',f'from: {b}',f'to: {b}','min: 1',f'has: "{v:064x}"'],f'{role}{" " if role else ""}{o[:10]} paid {num(v,d)} {sy} into the Safe','whose, notes')
    L=rpc('eth_getLogs',[{'address':a,'fromBlock':hex(b),'toBlock':hex(b),'topics':[SR,pad(o)]}])['result']
    if L:
        v=max(int(l['data'],16) for l in L);return 'ETH',18,1530,v,lambda i:q(i,[f'logs: "{a}"',f'topic: "{SR}"',f'topics: ["{pad(o)}"]',f'from: {b}',f'to: {b}','min: 1',f'has: "{v:064x}"'],f'{role}{" " if role else ""}{o[:10]} paid {num(v,18)} ETH into the Safe (its SafeReceived event)','whose, notes')
    X=[t for t in rpc('eth_getBlockByNumber',[hex(b),True])['result']['transactions'] if t['from']==o and t['to']==a and int(t['value'],16)>0];assert X,(a,'eth',b);X=max(X,key=lambda t:int(t['value'],16));v=int(X['value'],16)
    return 'ETH',18,1530,v,lambda i:q(i,[f'tx: "{X["hash"]}"',f'to: "{a}"','ok: true'],f'{role}{" " if role else ""}{o[:10]} paid {num(v,18)} ETH into the Safe with this transaction','whose, notes')
def do(f):
    s=open(f).read();a=re.search(r'  address: "?(0x[0-9a-f]{40})',s)[1];pp=P.get(a[2:9])
    if not pp or not re.search(r'(?m)^  whose:\s*$',s): return
    ow=[y.lower() for y in S[a]['o']];rows=[];ck=''
    l2=L2.get(a[2:9]);fund=None
    if l2:
        pr6,own6=l2[0].split('>');tx=rpc('eth_getTransactionByHash',[l2[1]])['result'];rx=rpc('eth_getTransactionByHash',[l2[2]])['result']
        assert tx['from'][2:8]==pr6 and tx['to'] in ow and tx['to'][2:8]==own6 and int(tx['value'],16)>0,'fund';assert rx['from']==tx['to'] and rx['to']==a and rx['input'].startswith('0x6a761202'),'run'
        assert int(rx['blockNumber'],16)>int(tx['blockNumber'],16),'the owner ran the Safe before it was funded'
        assert rpc('eth_getCode',[tx['from'],B])['result'] in('0x',) or rpc('eth_getCode',[tx['from'],B])['result'].startswith('0xef0100')
        fund=(tx['from'],tx['to'],num(int(tx['value'],16),18))
        ck+=q('payer-funded-owner',[f'tx: "{l2[1]}"',f'to: "{tx["to"]}"','ok: true'],f'{fund[0][:10]} sent {fund[2]} ETH to owner {fund[1][:10]} with this transaction','whose, notes')+q('owner-ran-safe',[f'tx: "{l2[2]}"',f'to: "{a}"','ok: true'],f'owner {fund[1][:10]} ran a transaction of the Safe after that','whose, notes')
    for i,(o6,k,b) in enumerate(pp):
        o=[y for y in ow+([fund[0]] if fund else []) if y[2:].startswith(o6)];o=o[:1] if len(set(o))==1 else o
        if len(o)!=1: return print(a,'NOT AN OWNER NOW',o6)
        o=o[0]
        if rpc('eth_getCode',[o,B])['result'] not in('0x',) and not rpc('eth_getCode',[o,B])['result'].startswith('0xef0100'): return print(a,'owner has code',o)
        sy,d,pr,v,mk=pay(a,o,k,int(b),'owner' if o in ow else '');rows.append((o,sy,v,d,pr));ck+=mk(('paid-by-owner' if o in ow else 'paid-by-funder')+(f'-{i+1}' if len(pp)>1 else ''))
    vu=int(re.search(r'(?m)^  usd: (\d+)',s)[1]);H,debt=held(a,vu);T=sum(v/10**d*pr for _,_,v,d,pr in rows);r=T/H
    if r<0.9: return print(a,'COVER',round(r,2))
    by={}
    for o,sy,v,d,pr in rows: by.setdefault(o,{}).setdefault((sy,d),0);by[o][(sy,d)]+=v
    J=lambda L:L[0] if len(L)==1 else ', '.join(L[:-1])+' and '+L[-1]
    who=J([f'{"owner " if o in ow else ""}{o[:10]} paid in '+J([f'{num(v,d)} {sy}' for (sy,d),v in x.items()]) for o,x in by.items()])
    M=lambda x:f'${x/1e6:,.1f}M' if x>=1e6 else f'${x/1e3:,.0f}k'
    cov='more than' if r>=1.05 else 'about as much as' if r>=0.97 else f'about {round(r*100)}% of'
    note=f"- Whose money: {who} (check{'s' if len(rows)>1 else ''} {'paid-by-owner' if all(o in ow for o in by) else 'paid-by-funder' if not any(o in ow for o in by) else 'paid-by-owner and paid-by-funder'}).{f' {fund[0][:10]} also sent owner {fund[1][:10]} ETH, and that owner runs the Safe.' if fund else ''} At the block's prices that is worth about {M(T)}, {cov} the {M(H)} the Safe holds{', net of its debt' if debt else ''}. So the balance is read as the owners' own.\n"
    s,c=re.subn(r'(?m)^  whose:\s*$','  whose: operator',s,count=1);assert c
    i=s.index('\nsources:\n');s=s[:i+1]+ck+s[i+1:]
    j=s.index('### Questions');h=s.index('### History');Q=s[j:h];assert Q.count('\n- ')==1 and 'Whose money' in Q,(f,Q)
    s=s[:j].rstrip('\n')+'\n'+note+'\n'+s[h:]
    hw='payments by an account that funded an owner' if fund else "the owners' own payments"
    s=s.rstrip('\n')+f"\n- 2026-12-30: `whose` settled from {hw}, by the census's test on #6632.\n"
    n=s.index('## Reviewer notes');assert len(s[n:])<=3000,(f,len(s[n:]))
    open(f,'w').write(s);print(a,'ok',round(r,2),note[14:170],flush=True)
if __name__=='__main__':
    W=os.environ['SW']
    M=set(subprocess.run(['git','-C',W,'ls-tree','-r','--name-only','origin/main','triage/'],capture_output=True,text=True).stdout.split()) if not os.environ.get('OLD') else set()
    for f in sorted(glob.glob(W+'/triage/*-owner-ecdsa-keys.md')):
        if f[len(W)+1:] in M: continue
        m=re.search(r'-([0-9a-f]{8})-owner',f)
        if m and any(m[1].startswith(k) for k in P):
            try: do(f)
            except Exception as e: print(f.split('/')[-1],'ERR',type(e).__name__,str(e)[:200],flush=True)
