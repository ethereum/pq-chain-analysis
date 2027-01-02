import sys,json,urllib.request,os,re
def get(a):
    p=f'/tmp/s5187/{a}.json'
    if not os.path.exists(p):
        try:
            r=urllib.request.Request(f'https://sourcify.dev/server/v2/contract/1/{a}?fields=sources,compilation',headers={'User-Agent':'curl/8'}); d=json.load(urllib.request.urlopen(r,timeout=40))
        except Exception as e:
            k=os.environ.get('ETHERSCAN_API_KEY',''); r=urllib.request.Request(f'https://api.etherscan.io/v2/api?chainid=1&module=contract&action=getsourcecode&address={a}&apikey={k}',headers={'User-Agent':'curl/8'})
            x=json.load(urllib.request.urlopen(r,timeout=40))['result'][0]; s=x['SourceCode']
            if s.startswith('{{'): s=s[1:-1]
            try: S=json.loads(s); S=S.get('sources',S)
            except Exception: S={x['ContractName']+'.sol':{'content':s}} if s else {}
            d={'sources':S,'compilation':{'name':x['ContractName']}}
        json.dump(d,open(p,'w'))
    return json.load(open(p))
if __name__=='__main__':
    d=get(sys.argv[1]); 
    if len(sys.argv)<3: print(d['compilation'].get('name')); [print(k,v['content'].count('\n')) for k,v in d['sources'].items()]
    elif re.match(r'^\d+-\d+$',sys.argv[3] if len(sys.argv)>3 else ''):
        lo,hi=map(int,sys.argv[3].split('-'))
        for k,v in d['sources'].items():
            if k.endswith(sys.argv[2]): print(*[f'{i} {l}' for i,l in enumerate(v['content'].split('\n'),1) if lo<=i<=hi],sep='\n')
    else:
        P=re.compile(sys.argv[2])
        for k,v in d['sources'].items():
            if re.search('openzeppelin|solady|solmate',k): continue
            for i,l in enumerate(v['content'].split('\n'),1):
                if P.search(l): print(k.split('/')[-1],i,l.strip()[:170])
