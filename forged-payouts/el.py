import json,os,sys,time,urllib.request,urllib.parse
K=os.environ['ETHERSCAN_API_KEY']
def es(**q):
    for i in range(6):
        try:
            r=json.load(urllib.request.urlopen('https://api.etherscan.io/v2/api?'+urllib.parse.urlencode({**q,'chainid':1,'apikey':K}),timeout=30))
            if r['status']=='1' or 'No ' in str(r.get('message')): return r['result']
        except Exception: pass
        time.sleep(1.5)
    return r['result']
def logs(a,lo=26400000,hi=26724380): return es(module='logs',action='getLogs',address=a,fromBlock=lo,toBlock=hi,page=1,offset=1000)
def txs(a): return es(module='account',action='txlist',address=a,startblock=26400000,endblock=26724380,sort='asc')
if __name__=='__main__':
    for a in sys.argv[1:]:
        L=logs(a); T=txs(a); print('==',a[:10],'logs',len(L),'txs',len(T))
        for t in T[:14]: print('  tx',t['blockNumber'],t['from'][:10],t['input'][:10],t.get('functionName','')[:40],t['isError'],t['hash'] if len(T)<6 else t['hash'][:12])
        for l in L[:12]: print('  ',int(l['blockNumber'],16),[t[:10]+'..'+t[-40:] for t in l['topics']],l['data'][:200])
