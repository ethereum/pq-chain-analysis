import sys,json,collections,os,re,urllib.request,time;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/trust')
from cards import *
B=26738500;W=json.load(open('/tmp/w10/hold.json'));C=json.load(open('/tmp/w10/codes.json'));un=json.load(open('/tmp/w10/un.json'));K=json.load(open('/tmp/w10/known.json'));rows=set(K['rows'])
v={a:sum(W[a].values()) for a in un};F=collections.defaultdict(list)
for a in un:F[C[a][1]].append(a)
SL='0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
for h,L in sorted(F.items(),key=lambda x:-sum(v[a] for a in x[1])):
    L.sort(key=lambda a:-v[a]);a=L[0];c=rpc('eth_getCode',[a,hex(B)]);n=len(c)//2-1
    im=c[22:62] if n==45 else rpc('eth_getStorageAt',[a,SL,hex(B)])[-40:]
    if int(im,16)==0:
        s0=rpc('eth_getStorageAt',[a,'0x0',hex(B)])[-40:];im=s0 if n<400 and len(rpc('eth_getCode',['0x'+s0,hex(B)]))>10 else ''
    ic=rpc('eth_getCode',['0x'+im,hex(B)]) if im else c
    sg=','.join(k for k,p in (('S','7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0'),('1271','1626ba7e'),('191','19457468657265756d205369676e6564'),('712','1901')) if p in ic)
    ec='EC' if re.search('60015[0-9a-f]{1,60}5afa|6001600160a01b03[0-9a-f]{0,1}5afa|602060(40|80|5)[0-9a-f]{0,30}60015afa|6020[0-9a-f]{0,60}60015afa|60015afa|806001(5a|81)|60808060405[0-9a-f]{0,80}60015',ic) else ''
    nm=''
    try:
        k=os.environ['ETHERSCAN_API_KEY'];x=json.load(urllib.request.urlopen(urllib.request.Request('https://api.etherscan.io/v2/api?chainid=1&module=contract&action=getsourcecode&address=0x%s&apikey=%s'%(im or a[2:],k),headers={'User-Agent':'curl/8'}),timeout=20))['result'][0];nm=x['ContractName'];
        if 'ecrecover' in x['SourceCode'] or 'ECDSA' in x['SourceCode']:sg+=',src'
    except Exception as e:nm='?'
    time.sleep(.25)
    print(h[:8],n,len(L),'$%.1fM'%(sum(v[x] for x in L)/1e6),a,'top $%.1fM'%(v[a]/1e6),im[:12],nm,sg,ec,'ROW' if a in rows else '',flush=True)
