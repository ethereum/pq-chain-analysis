# finish.py LIST: after safegen2 (and post.py for shared keys): wording, what it holds from the position scan, front amounts, debt
import json,re,glob,sys,os
W=os.environ['SW'];H=json.load(open('pos/hold.json'));T=json.load(open('pos/table.json'));DD=json.load(open('pos/ded.json'))
PX={k.lower():v for k,v in json.load(open('sf/prices.json')).items()}
def fmt(v,d): x=v/10**d;return f'{x:,.0f}' if x>=100 else f'{x:,.2f}' if x>=1 else f'{x:,.4f}'
US=lambda u:f'${u/1e6:,.1f}M' if u>=999500 else f'${u/1e3:,.0f}k'
MK={'aave3':('Aave','0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2'),'spark':('Spark','0xc13e21b648a5ee794902342038ff3adab66be987'),'aave3prime':('Aave Prime','0x4e033931ad43597d96d6bcc25c280717730b58b1'),'aave2':('Aave v2','0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9')}
import urllib.request
def rpc(m,p): return json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/v4',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'Content-Type':'application/json'}),timeout=120)).get('result')
for a in open(sys.argv[1]).read().split():
    fs=glob.glob(f'{W}/triage/*{a[2:10]}-owner-ecdsa-keys.md')
    if not fs: print(a,'NO CARD');continue
    f=fs[0];s=open(f).read();add=''
    s=re.sub(r'(?m)^- (eth_getCode at block|not a proxy: a DELEGATECALL|owner\(\) and admin\(\) at block)[^\n]*\n','',s)
    s=s.replace('that two of its two owners sign. All two owners are ECDSA keys. A quantum attacker who derives two of them','that both its owners sign. Both are ECDSA keys. A quantum attacker who derives both').replace('needs two of its two owners','needs both its owners')
    s=s.replace('that its one owner signs. Its one owner is an ECDSA key.','that its one owner signs, and that owner is an ECDSA key.')
    h=[x for x in H[a]['h'] if x[0]>=1000 and not re.search('[dD]ebt',x[1])];P=T[a]['pos'];tot=T[a]['tot'];debts=T[a]['debts']
    w=re.search(r'## What happens\n\n(.*?)\n\n## Ev',s,re.S)[1];m=re.search(r'above all ([\d,.]+) (\S+?)([.,]) ?',w+' ')
    if 'id: holds-2' not in s:
        main=m[2];ex=[]
        for u,sy,t,v,d in h:
            if sy.lower()==main.lower() or u<tot*.1 or len(ex)==2: continue
            ex.append((u,sy,t,v,d))
        for i,(u,sy,t,v,d) in enumerate(ex):
            r=rpc('eth_getBalance',[a,hex(26740000)]) if t=='ETH' else rpc('eth_call',[{'to':t,'data':'0x70a08231'+a[2:].rjust(64,'0')},hex(26740000)]);v=int(r,16)
            add+=f'- id: holds-{i+2}\n  call: "{"0xca11bde05977b3631167028862be2a173976ca11" if t=="ETH" else t}"\n  fn: "{"getEthBalance" if t=="ETH" else "balanceOf"}(address)(uint256)"\n  args: ["{a}"]\n  is: {v}\n  says: "and {fmt(v,d)} {sy}"\n  for: [what, notes]\n';ex[i]=(u,sy,t,v,d)
        if ex:
            L=[f'{m[1]} {m[2]}']+[f'{fmt(v,d)} {sy}' for u,sy,t,v,d in ex];new=', '.join(L[:-1])+' and '+L[-1]
            w2=w.replace(f'{m[1]} {m[2]}',new,1)
            if len(w2)>300: w2=w2.replace(' runs any transaction that',' obeys').replace(' sign.','.')
            if len(w2)>300: w2=w2.replace('A quantum attacker who derives','Whoever derives')
            if len(w2)>300: print(a,'FRONT LONG',len(w2));w2=w;add=''
            s=s.replace(w,w2,1)
        ln='- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: '+', '.join(f'{sy} {US(u)}' for u,sy in P[:7])+f'; {US(tot)} in all.'
        if debts: ln+=' It owes '+', '.join(f'{US(u)} ({sy})' for u,sy in debts)+'.'
        ln+=' `value.usd` counts only ETH and the tokens our tool prices.'
        s,c=re.subn(r'- What it holds, by our price list:[^\n]*',lambda _:ln,s);assert c==1
    for x in DD.get(a,[]):
        if x['k']=='account' and x['debt']>1e10 and f'id: debt-{x["m"]}' not in s: print('   DEBT',a[:10],x['m'],x['coll']/1e8,x['debt']/1e8)
    s=s.replace('\nsources:\n','\n'+add+'sources:\n',1) if add else s
    open(f,'w').write(s);u=int(re.search(r'(?m)^  usd: (\d+)',s)[1]);n=len(s.split('## Reviewer notes')[1].strip())
    print(f.split('/')[-1][:28],'usd',f'{u:,}','scan',f'{tot:,}','debt',sum(x[0] for x in debts),'note',T[a]['note'],[x for x in P[:4]],'notes',n,'TOO LONG' if n>3000 else '')
