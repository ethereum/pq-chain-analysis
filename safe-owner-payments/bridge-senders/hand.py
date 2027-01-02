import ast,json,subprocess,re,urllib.request,os,time
NC='raw/names.json';NM=json.load(open(NC)) if os.path.exists(NC) else {}
def name(a):
    if a.startswith('0x0000000000000000000000000000000000000000'): return 'mint'
    if a not in NM:
        try:
            r=json.load(urllib.request.urlopen(f"https://api.etherscan.io/v2/api?chainid=1&apikey={os.environ['ETHERSCAN_API_KEY']}&module=contract&action=getsourcecode&address={a}",timeout=30))['result'][0];n=r['ContractName'];i=r.get('Implementation')
            if i:
                r2=json.load(urllib.request.urlopen(f"https://api.etherscan.io/v2/api?chainid=1&apikey={os.environ['ETHERSCAN_API_KEY']}&module=contract&action=getsourcecode&address={i}",timeout=30))['result'][0];n+='>'+r2['ContractName']
            NM[a]=n or '-'
        except Exception as e: NM[a]='?'
        time.sleep(.3);json.dump(NM,open(NC,'w'))
    return NM[a]
SK='8b4334d4 797b010e d6d4bcde 57981b1e 075a40ed 86c024da'.split()
BE={l.split('\t')[3].strip()[:-3] for l in open('bridge2.txt')}
for l in open('share2.out'):
    f=l.rstrip('\n').split('\t')
    if len(f)<8 or any(k in f[0] for k in SK): continue
    b=ast.literal_eval(f[4])
    if None in b: continue
    lo=min(b);now='operator' if lo>=.99 else 'mixed' if lo>.01 else 'open'
    if now==f[1]: continue
    s=subprocess.run('git -C /home/user/w7059 show origin/main:$(git -C /home/user/w7059 ls-tree -r origin/main --name-only triage findings | grep '+f[0]+')',shell=True,capture_output=True,text=True).stdout
    w=re.search(r'(?m)^- Whose money:? ?(?!is it)[^\n]*',s)
    print('##',f[0],'BEEA' if f[0] in BE else '',re.search(r'(?m)^status: (\w+)',s)[1],f[1],'->',now,f'{int(f[2])/1e6:.2f}M',f[3],f[4],f'paid {int(f[5])/1e6:.2f} passed {int(f[6])/1e6:.2f}')
    print('   from',[(k[:10],name(k),round(v/1e3)) for k,v in ast.literal_eval(f[7])]);print('   rest',f[8]);print('   card:',(w[0] if w else 'NO LINE')[:420])
