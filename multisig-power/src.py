import os,json,time,urllib.request,sys
K=os.environ['ETHERSCAN_API_KEY']
def src(a):
    p='s_'+a+'.json'
    if os.path.exists(p): return json.load(open(p))
    for t in range(8):
        r=json.load(urllib.request.urlopen(f'https://api.etherscan.io/v2/api?chainid=1&module=contract&action=getsourcecode&address={a}&apikey={K}',timeout=40))['result']
        if isinstance(r,list): break
        time.sleep(1.2)
    r=r[0]; s=r['SourceCode']
    try: f={k:v['content'] for k,v in (json.loads(s[1:-1]) if s.startswith('{{') else json.loads(s))['sources'].items()}
    except Exception: f={r['ContractName']+'.sol':s}
    d={'name':r['ContractName'],'f':f}; json.dump(d,open(p,'w')); time.sleep(.3); return d
if __name__=='__main__':
    for a in sys.argv[1:]:
        d=src(a); print(a,d['name'],[k for k in d['f'] if 'penz' not in k][:40])
