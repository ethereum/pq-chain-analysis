# the inputs of the replay for a few wallets, fetched again page by page -> held-today/inputs/
import sys,os,json,re,gzip;sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/trust/pay','/tmp/w14/pay','/tmp/w14/fl','/tmp/w14/apos']
import es,rheld as Q,held as H,hashlib
D='/home/user/wmat/safe-owner-payments/held-today/inputs/';os.makedirs(D,exist_ok=True)
KEEP=('blockNumber','transactionIndex','hash','from','to','value','contractAddress','tokenSymbol','tokenDecimal','isError','traceId')
man=open(D+'pages.tsv','w');man.write('wallet\tlist\tpage\tstart_block\trows\tfirst_block\tlast_block\tnew_rows\n')
out={};o=H.replay
for x in ('gnosissafe-1859c2ad-owner','gnosissafe-fefa1c66-owner','safe-2ec96c9a-owner','safe-a9e38689-owner'):
    n=[k for k in Q.CS if x in k][0];a=Q.CS[n]['a'];G={};d={}
    for k,act in(('tok','tokentx'),('int','txlistinternal'),('tx','txlist')):
        rows=[];seen=set();sb=0;pg=0
        while 1:
            r=es.q(module='account',action=act,address=a,startblock=sb,endblock=26738500,page=1,offset=1000,sort='asc');pg+=1;new=0
            for t in r:
                key=json.dumps({i:j for i,j in t.items() if i!='confirmations'},sort_keys=True)
                if int(t['blockNumber'])==sb and key in seen: continue
                rows.append(t);new+=1
            man.write('\t'.join(map(str,[a,act,pg,sb,len(r),r[0]['blockNumber'] if r else '',r[-1]['blockNumber'] if r else '',new]))+'\n')
            if len(r)<900: break
            assert r[0]['blockNumber']!=r[-1]['blockNumber'];sb=int(r[-1]['blockNumber']);seen={json.dumps({i:j for i,j in t.items() if i!='confirmations'},sort_keys=True) for t in rows if int(t['blockNumber'])==sb}
        d[k]=rows
        with open(D+f'{a[:10]}-{act}.tsv','w') as f:
            c=[q for q in KEEP if any(q in t for t in rows)] or ['blockNumber'];f.write('\t'.join(c)+'\n')
            for t in rows: f.write('\t'.join(re.sub(r'[\t\r\n]',' ',str(t.get(q,''))) for q in c)+'\n')
    old=json.load(open(f'/tmp/w14/pay/{a}.json'));print(n[:28],{k:(len(d[k]),len(old[k])) for k in d},flush=True)
    json.dump(d,open(f'/tmp/w14/pay/{a}.json','w'))
    def rp(a_,d_,t,m,B=26738500,upto=None): G.update(t=set(t),d=d_);return o(a_,d_,t,m,B,upto)
    H.replay=rp;r=Q.run(n);H.replay=o
    al={z[w] for k in d for z in d[k] for w in('from','to')};tk={z['contractAddress'] for z in d['tok']}
    cur=set(Q.OW.get(a,[]));fm=set(Q.FM.get(a,{}))
    out[a]=dict(card=n,owners_now=sorted(cur),owners_before={k:v for k,v in Q.FM.get(a,{}).items()},
      funders={p:[dict(owner=q[0],runs=q[1],example_run=dict(block=q[2],tx=q[3],owner_eth=q[4],share_in_proportion=q[5],share_newest_first=q[6])) for q in v] for p,v in Q.FUND.get(a,{}).items()},
      tied_accounts_used=sorted(G['t']),
      prices_usd={t:H.PX[t] for t in sorted(tk) if H.PX.get(t)},eth_usd=H.E,
      code_bytes={p:H.CODE[p] for p in sorted(al) if p in H.CODE},usdc_mints_burned_by={h:H.CCTP[h] for h in {z['hash'] for z in d['tok']} if h in H.CCTP},
      result={m:dict(owners_share=r[m]['sh'],held_usd=round(r[m]['held']),largest_untied=r[m]['ot'],holdings=[dict(usd=q[0],owners_share=q[1],token=q[2]) for q in r[m]['top']]) for m in('prop','lifo','own')})
    print('  ',[round(r[m]['sh'],4) for m in('prop','lifo','own')],flush=True)
json.dump(out,open(D+'inputs.json','w'),indent=1)
json.dump(dict(pays_out_from_another_address=H.LATE,circle_minters=H.MINT,small_contracts_that_are_protocols=['0xce110a8c','0x06738e4e','0x51ffd980'],plain_account_rule='no code or 23 bytes, and under 50,000 transactions; or a Safe',contract_rule='over 400 bytes of code'),open(D+'protocols.json','w'),indent=1)
man.close();print('END')
